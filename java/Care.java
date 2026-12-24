package app.personal.habits;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.EditText;
import android.widget.ScrollView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Small guards around the things that must not go wrong quietly. The smali classes call in here. */
final class Care {
    private static Context app;
    private static long told;

    private Care() {}

    static SharedPreferences prefs(Context c) {
        app = c.getApplicationContext();
        return app.getSharedPreferences("habit_store", 0);
    }

    // ---- taps from outside the app ----

    /** Which occurrence of a repeating task is on show. A tap that carries an older one came too late to count. */
    static String seen(Todo t) { return t.due + "/" + t.doneCount; }

    private static boolean stale(Context c, String id, Intent from) {
        String seen = from == null ? null : from.getStringExtra("seen");
        Todo t = Store.view(c).todo(id);
        return t == null || (seen != null && !seen.equals(seen(t)));
    }

    /**
     * Done, from a widget or a notification. Both can lag behind the app: a second tap on a row that hasn't gone yet,
     * or a reminder left over from yesterday, would finish the next occurrence too.
     */
    static LocalDate done(Context c, String id, LocalDate day, Intent from) {
        synchronized (Store.class) {
            return stale(c, id, from) ? null : Actions.completeTodo(c, id, day);
        }
    }

    static void snooze(Context c, String id, long until, Intent from) {
        synchronized (Store.class) {
            if (!stale(c, id, from)) Actions.snoozeTodo(c, id, until);
        }
    }

    static void move(Context c, String id, LocalDate day, Intent from) {
        synchronized (Store.class) {
            if (!stale(c, id, from)) Actions.moveTodo(c, id, day);
        }
    }

    /** What the app was opened for, or nothing when Android is only bringing it back: that was handled the first time. */
    static Intent fresh(Bundle saved, Intent i) {
        boolean again = saved != null || i == null || (i.getFlags() & Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY) != 0;
        return again ? null : i;
    }

    // ---- the weekly review ----

    /** Not asked for on that day, or today and there is still time. */
    static boolean excused(Habit h, LocalDate day, Habit.Env env) {
        return h.excused(day, env) || (day.equals(Clock.today()) && !h.complete(day));
    }

    /** How many times a weekly habit was asked for by that day: a week that isn't over and isn't met yet doesn't count. */
    static int weeks(Habit h, LocalDate day, Habit.Env env) {
        if (h.weekProgress(day, env) >= 0.9999) return 1;
        return Habit.weekOf(day, env).plusDays(7).isAfter(Clock.today()) ? 0 : 1;
    }

    static String many(int n, String one) { return n + " " + one + (n == 1 ? "" : "s"); }

    /** "3 habits · 1 task · 2 lists". */
    static String sizes(Store.Data d) {
        return many(d.habits.size(), "habit") + " · " + many(d.todos.size(), "task") + " · " + many(d.lists.size(), "list");
    }

    // ---- saved data ----

    /** Reads what was saved. If part of it can't be read, the rest is kept, the original is put aside, and the app says so. */
    static Store.Data read(SharedPreferences prefs, String raw) {
        try {
            return Store.fromJson(raw);
        } catch (Exception e) {
            putAside(prefs, raw);
        }
        try {
            JSONObject all = new JSONObject(raw);
            clean(all);
            try {
                return Store.fromJson(all.toString());
            } catch (Exception e) {
                return pieces(all);
            }
        } catch (Exception e) {
            return null;
        }
    }

    /** One habit, one task and one section at a time, so a bad one only loses itself. */
    private static Store.Data pieces(JSONObject all) throws JSONException {
        JSONObject good = new JSONObject().put("v", all.optInt("v", 2)).put("habits", new JSONArray()).put("todos", new JSONArray());
        for (String key : new String[]{"habits", "todos"}) {
            JSONArray from = all.optJSONArray(key);
            for (int i = 0; from != null && i < from.length(); i++) {
                JSONArray to = good.getJSONArray(key);
                to.put(from.get(i));
                if (!reads(good)) to.remove(to.length() - 1);
            }
        }
        JSONArray names = all.names();
        for (int i = 0; names != null && i < names.length(); i++) {
            String key = names.getString(i);
            if (good.has(key)) continue;
            good.put(key, all.get(key));
            if (!reads(good)) good.remove(key);
        }
        return Store.fromJson(good.toString());
    }

    private static boolean reads(JSONObject o) {
        try {
            Store.fromJson(o.toString());
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    /** Takes out days that aren't days, wherever the app keeps something by day. */
    private static void clean(JSONObject o) {
        JSONArray names = o.names();
        for (int i = 0; names != null && i < names.length(); i++) {
            String key = names.optString(i);
            JSONObject in = o.optJSONObject(key);
            JSONArray list = o.optJSONArray(key);
            if (in != null) {
                if (key.equals("values") || key.equals("counts") || key.equals("entries") || key.equals("moods") || key.equals("journal")) {
                    JSONArray days = in.names();
                    for (int j = 0; days != null && j < days.length(); j++) if (!day(days.optString(j))) in.remove(days.optString(j));
                }
                clean(in);
            } else if (list != null) {
                for (int j = list.length() - 1; j >= 0; j--) {
                    if (list.optJSONObject(j) != null) clean(list.optJSONObject(j));
                    else if ((key.equals("skips") || key.equals("lowDays")) && !day(list.optString(j))) list.remove(j);
                }
            } else if (key.equals("due") || key.equals("lastDone") || key.equals("created")) {
                String v = o.optString(key);
                if (!v.isEmpty() && !v.equals("null") && !day(v)) o.remove(key);
            }
        }
    }

    private static boolean day(String s) {
        try {
            LocalDate.parse(s);
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    static File aside(Context c) { return new File(c.getFilesDir(), "unread-data.json"); }

    private static void putAside(SharedPreferences prefs, String raw) {
        if (app == null) return;
        File f = aside(app);
        try {
            if (!f.exists()) {      // the first copy is the one with everything in it
                FileOutputStream out = new FileOutputStream(f);
                out.write(raw.getBytes("UTF-8"));
                out.close();
            }
        } catch (Exception ignored) {}
        prefs.edit().putBoolean("unread", true).apply();
    }

    /** Once, when the app opens after saved data couldn't be read. */
    static void tellUnread(final MainActivity a) {
        final SharedPreferences p = prefs(a);
        if (!p.getBoolean("unread", false)) return;
        p.edit().remove("unread").apply();
        U.dialog(a).setTitle("Some of your data couldn't be read")
                .setMessage("Everything that could be read is here. The original was put aside on this phone, so nothing is lost. Save a copy of it, or restore a backup from Settings.")
                .setPositiveButton("Save a copy", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) { Picks.saveUnread(a); }
                }).setNegativeButton("Not now", null).create().show();
    }

    static void write(SharedPreferences prefs, Store.Data data) {
        String why = null;
        try {
            if (!prefs.edit().putString("data", Store.toJson(data).toString()).commit()) why = "Is the phone's storage full?";
        } catch (JSONException e) {
            why = "Restart the app and try again.";
        }
        if (why == null || app == null || System.currentTimeMillis() - told < 20000) return;
        told = System.currentTimeMillis();
        final String say = "Habits couldn't save your last change. " + why;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override public void run() { Toast.makeText(app, say, Toast.LENGTH_LONG).show(); }
        });
    }

    // ---- changes that would clear something ----

    private static String agreed;

    /** Asks before a change that clears history, then presses the same button again. True when it may go ahead. */
    private static boolean ask(MainActivity a, final String what, String title, String text, String yes, final View button) {
        if (what.equals(agreed)) {
            agreed = null;
            return true;
        }
        a.confirm(title, text, yes, new Runnable() {
            @Override public void run() {
                agreed = what;
                button.performClick();
                agreed = null;
            }
        });
        return false;
    }

    /** Turning a habit you build into one you avoid (or back) can't keep its history: the numbers mean the opposite. */
    static boolean mayTurn(MainActivity a, Habit was, boolean avoid, View button) {
        Habit h = was == null ? null : Store.view(a).habit(was.id);
        if (h == null || h.avoid == avoid || h.values.isEmpty()) return true;
        return ask(a, "turn" + h.id, "Clear " + h.name + "'s history?",
                "Switching between building and avoiding starts this habit over. " + many(h.values.size(), "day") + " of history would be cleared.",
                "Clear and switch", button);
    }

    /** A checklist has no dates, so turning a list into one would take them off its tasks. */
    static boolean mayTurn(MainActivity a, TodoList was, int type, View button) {
        TodoList l = was == null ? null : Store.view(a).list(was.id);
        if (l == null || l.type == type) return true;
        TodoList then = new TodoList(l.id, l.name, l.color);
        then.type = type;
        if (!then.checklist()) return true;
        int n = 0;
        for (Todo t : Store.view(a).todos) if (l.id.equals(t.listId) && (t.due != null || t.repeat != Repeat.NONE || t.time >= 0)) n++;
        if (n == 0) return true;
        return ask(a, "list" + l.id, "Take the dates off " + many(n, "task") + "?",
                "A checklist doesn't use dates, times or repeats. Switching " + l.name + " removes them.", "Switch", button);
    }

    // ---- typing that must survive a trip to another app ----

    private static final List<Runnable> open = new ArrayList<>();

    /** Runs done when the sheet closes, and keep each time the app is left while the sheet is open. */
    static void keep(Dialog d, final Runnable keep, final DialogInterface.OnDismissListener done) {
        open.add(keep);
        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface di) {
                open.remove(keep);
                done.onDismiss(di);
            }
        });
    }

    static void keep(final Dialog d, final DialogInterface.OnDismissListener done) {
        keep(d, new Runnable() {
            @Override public void run() { done.onDismiss(d); }
        }, done);
    }

    static void leaving() {
        for (Runnable r : new ArrayList<>(open)) r.run();
    }

    private static final Map<String, String> drafts = new HashMap<>();

    /** The page is drawn again whenever the app comes back. What was typed in a box on it stays. */
    static void draft(EditText t, final String key) {
        t.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            @Override public void onTextChanged(CharSequence s, int a, int b, int c) {}
            @Override public void afterTextChanged(Editable s) {
                if (s.length() == 0) drafts.remove(key);
                else drafts.put(key, s.toString());
            }
        });
        String was = drafts.get(key);
        if (was == null || t.length() > 0) return;
        t.setText(was);
        t.setSelection(t.length());
    }

    // ---- where a page was left ----

    private static final Map<String, Integer> places = new HashMap<>();
    private static boolean back;

    static void goingBack() { back = true; }

    /** Where to scroll to: the same page stays put, going back returns to where it was left, anything else opens at the top. */
    static int place(String was, String now, int y) {
        boolean b = back;
        back = false;
        if (now.equals(was)) return y;
        if (was != null) places.put(was, y);
        Integer p = places.get(now);
        return b && p != null ? p : 0;
    }

    private static View.OnLayoutChangeListener settling;

    /** Scrolls once the new page has its size. Before that it can't go further than the page it replaces. */
    static void settle(final ScrollView s, final int y) {
        if (settling != null) s.removeOnLayoutChangeListener(settling);
        settling = new View.OnLayoutChangeListener() {
            @Override public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
                s.removeOnLayoutChangeListener(this);
                s.scrollTo(0, y);
            }
        };
        s.addOnLayoutChangeListener(settling);
    }
}
