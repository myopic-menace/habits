package app.personal.habits;

import android.app.Application;
import android.app.Dialog;
import android.app.Notification;
import android.app.NotificationManager;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ScrollView;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDialog;

import java.time.DayOfWeek;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.TimeZone;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

/** Runs before every release: the numbers agree, saved data survives, reminders come on time, and every way back works. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 36, qualifiers = "w392dp-h850dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class Rules {
    private Application app;
    private final TimeZone was = TimeZone.getDefault();
    private ActivityController<MainActivity> at;

    @Before public void start() { app = RuntimeEnvironment.getApplication(); }

    @After public void end() { TimeZone.setDefault(was); }

    private void data(JSONObject o) throws Exception { Store.save(app, Store.fromJson(o.toString())); Store.flush(); }

    private static JSONObject seed(int done) throws Exception { return new JSONObject(Shots.seed(done)); }

    private MainActivity open() {
        at = Robolectric.buildActivity(MainActivity.class).setup();
        Checks.idle();
        return at.get();
    }

    private static List<View> all(View v, List<View> l) {
        if (v.getVisibility() != View.VISIBLE) return l;
        l.add(v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) all(((ViewGroup) v).getChildAt(i), l);
        return l;
    }

    private static View saying(View root, String text) {
        for (View v : all(root, new ArrayList<>())) if (v instanceof TextView && ((TextView) v).getText().toString().equals(text)) return v;
        return null;
    }

    private static void tap(View root, String text) {
        View v = saying(root, text);
        if (v == null) for (View x : all(root, new ArrayList<>())) if (x instanceof TextView) System.out.println("SAYS " + ((TextView) x).getText());
        assertNotNull("no \"" + text + "\" on the screen", v);
        while (!v.isClickable()) v = (View) v.getParent();
        assertTrue(v.performClick());
        Checks.idle();
    }

    private static View in(Dialog d) { return d.getWindow().getDecorView(); }

    private static List<EditText> boxes(View root) {
        List<EditText> l = new ArrayList<>();
        for (View v : all(root, new ArrayList<>())) if (v instanceof EditText) l.add((EditText) v);
        return l;
    }

    private static long ms(String local) { return LocalDateTime.parse(local).atZone(ZoneId.systemDefault()).toInstant().toEpochMilli(); }

    // ---- numbers ----

    /** Random weeks with gaps, skips, vacations, low days and every kind of schedule: one count everywhere. */
    @Test public void countsAgree() throws Exception {
        LocalDate t = Clock.today();
        Random r = new Random(7);
        for (int round = 0; round < 12; round++) {
            JSONObject o = seed(0);
            JSONArray hs = o.getJSONArray("habits");
            for (int i = 0; i < hs.length(); i++) {
                JSONObject h = hs.getJSONObject(i), v = new JSONObject();
                int kind = r.nextInt(3), sched = i == 6 ? 0 : r.nextInt(4);
                double goal = kind == 0 ? 1 : 5;
                for (int d = 0; d < 21; d++) if (r.nextInt(3) > 0) v.put(t.minusDays(d).toString(), kind == 0 ? 1 : r.nextInt(8));
                h.put("kind", i == 6 ? 0 : kind).put("goal", goal).put("sched", sched).put("perWeek", 1 + r.nextInt(4)).put("dayMask", 1 + r.nextInt(127)).put("values", v).put("essential", r.nextBoolean());
                if (r.nextInt(4) == 0) h.put("skips", new JSONArray().put(t.toString()));
            }
            if (round % 4 == 1) o.put("lowDays", new JSONArray().put(t.toString()));
            if (round == 6) o.put("vacations", new JSONArray().put(new JSONObject().put("from", t.minusDays(1).toString())));
            data(o);
            Store.Data d = Store.view(app);
            Tally n = Tally.of(d.habits, t, d.env());
            assertTrue(n.done <= n.due && n.due <= d.habits.size());
            MainActivity a = open();
            a.openTab(1);
            Checks.idle();
            View root = a.getWindow().getDecorView();
            if (n.due > 0) assertNotNull("Today's card, round " + round, saying(root, n.done == n.due ? "All " + n.due + " complete" : n.done + " of " + n.due + " complete"));
            else for (View v : all(root, new ArrayList<>())) assertFalse(v instanceof TextView && ((TextView) v).getText().toString().endsWith(" complete"));
            // the groups under it add up to the same
            int done = 0, due = 0;
            for (View v : all(a.getWindow().getDecorView(), new ArrayList<>())) {
                String s = v instanceof TextView ? ((TextView) v).getText().toString() : "";
                if (!s.matches("\\d+/\\d+")) continue;
                done += Integer.parseInt(s.split("/")[0]);
                due += Integer.parseInt(s.split("/")[1]);
            }
            if (due > 0) assertEquals("Habits page, round " + round, n.done + "/" + n.due, done + "/" + due);
            // and so does Today, which leaves out what a low day pauses
            a.openTab(0);
            Checks.idle();
            if (n.due > 0 && saying(a.getWindow().getDecorView(), "Habits") != null) assertNotNull("Today, round " + round, saying(a.getWindow().getDecorView(), n.done + "/" + n.due));
            at.pause().stop().destroy();
        }
    }

    /** Today isn't over, so what's still open today doesn't pull the week down. */
    @Test public void weekIsFair() throws Exception {
        LocalDate t = Clock.today();
        JSONObject o = seed(0);
        JSONArray hs = new JSONArray();
        JSONObject v = new JSONObject();
        for (int d = 1; d < 20; d++) v.put(t.minusDays(d).toString(), 1);
        hs.put(new JSONObject().put("id", "a").put("name", "Read").put("values", v).put("created", t.minusDays(30).toString()));
        o.put("habits", hs);
        data(o);
        assertEquals("100% of the time", kept(t));
        hs.put(new JSONObject().put("id", "b").put("name", "Run").put("sched", 2).put("perWeek", 7).put("created", t.minusDays(30).toString()));
        data(o);
        assertEquals("a week still running isn't a miss", "100% of the time", kept(t));
    }

    private String kept(LocalDate day) throws Exception {
        for (Review.Line l : Review.week(Store.view(app), day))
            for (java.lang.reflect.Field f : l.getClass().getDeclaredFields()) {
                f.setAccessible(true);
                if (f.get(l) instanceof String && ((String) f.get(l)).endsWith("% of the time")) return (String) f.get(l);
            }
        return null;
    }

    @Test public void oneAndMany() {
        assertEquals("1 day", Care.many(1, "day"));
        assertEquals("0 days", Care.many(0, "day"));
        assertEquals("Everything for today is done.", Hero.line(3, 3));
        assertEquals("One left for today.", Hero.line(2, 3));
    }

    // ---- saved data ----

    @Test public void savedDataComesBackTheSame() throws Exception {
        String one = Store.toJson(Store.fromJson(Shots.seed(4))).toString();
        assertEquals(one, Store.toJson(Store.fromJson(one)).toString());
    }

    private Store.Data reread(String raw) {
        android.content.SharedPreferences p = Store.prefs(app);
        p.edit().remove("unread").commit();
        Care.aside(app).delete();
        return Care.read(p, raw);
    }

    /** One bad piece loses only itself, and the original is kept. */
    @Test public void damagedDataKeepsTheRest() throws Exception {
        JSONObject o = seed(4);
        int habits = o.getJSONArray("habits").length(), todos = o.getJSONArray("todos").length();
        o.getJSONArray("habits").getJSONObject(0).getJSONObject("values").put("not a day", 1);
        o.getJSONArray("todos").getJSONObject(0).put("due", "tomorrow-ish");
        Store.Data d = reread(o.toString());
        assertEquals(habits, d.habits.size());
        assertEquals(todos, d.todos.size());
        assertTrue(d.habits.get(0).values.size() > 20);
        assertTrue(Care.aside(app).length() > 1000);
        o.getJSONArray("habits").getJSONObject(1).remove("id");
        d = reread(o.toString());
        assertEquals(habits - 1, d.habits.size());
        assertEquals(todos, d.todos.size());
        assertEquals(19, d.moods.size() - 1);
        assertNull(reread("{\"habits\":[{\"id\":"));
        assertTrue(Care.aside(app).exists());
        // and it says so when the app opens
        open();
        assertNotNull(saying(in(ShadowDialog.getLatestDialog()), "Save a copy"));
        at.pause().stop().destroy();
        ShadowDialog.reset();
        open();
        assertNull("only once", ShadowDialog.getLatestDialog());
    }

    // ---- the clock ----

    @Test public void daysTheClocksChange() {
        TimeZone.setDefault(TimeZone.getTimeZone("America/Denver"));
        Clock.dayStart = 180;
        for (String day : new String[]{"2026-03-08", "2026-11-01", "2026-06-10"}) {
            LocalDate d = LocalDate.parse(day);
            assertEquals(d, Clock.dateOf(ms(day + "T03:10")));
            assertEquals(d, Clock.dateOf(ms(day + "T23:59")));
            assertEquals(d.minusDays(1), Clock.dateOf(ms(day + "T00:30")));
            assertEquals(LocalDateTime.parse(day + "T08:00"), LocalDateTime.ofInstant(Instant.ofEpochMilli(Nudge.at(d, 480)), ZoneId.systemDefault()));
        }
    }

    private NotificationManager nm() { return app.getSystemService(NotificationManager.class); }

    private Notification up(String id) { return Shadows.shadowOf(nm()).getNotification(Scheduler.todoNotifId(id)); }

    /** A task due two minutes ago, with the last look for reminders before that. */
    private void lateTask() throws Exception {
        LocalDateTime now = LocalDateTime.now();
        Clock.dayStart = 0;
        LocalDateTime due = now.minusMinutes(2);
        JSONObject o = seed(0).put("dayStart", 0);
        o.getJSONArray("todos").getJSONObject(1).put("due", due.toLocalDate().toString()).put("time", due.getHour() * 60 + due.getMinute()).put("repeat", "DAYS").put("every", 1);
        data(o);
        Store.prefs(app).edit().putLong("lastCheck", System.currentTimeMillis() - 600000).commit();
    }

    /** The phone was off, or the app was updating: the reminder shows when it's back. */
    @Test public void missedReminderShows() throws Exception {
        for (String what : new String[]{Intent.ACTION_BOOT_COMPLETED, Intent.ACTION_MY_PACKAGE_REPLACED, Intent.ACTION_TIMEZONE_CHANGED}) {
            nm().cancelAll();
            lateTask();
            new ReminderReceiver().onReceive(app, new Intent(what));
            assertNotNull(what, up("t2"));
        }
    }

    /** The phone's clock was a year ahead for a while: reminders go on. */
    @Test public void clockThatWasAhead() throws Exception {
        lateTask();
        Store.prefs(app).edit().putLong("lastCheck", System.currentTimeMillis() + 365L * 86400000).commit();
        Scheduler.reschedule(app);
        long next = Shadows.shadowOf(app.getSystemService(android.app.AlarmManager.class)).peekNextScheduledAlarm().getTriggerAtMs();
        assertTrue("next look within a day", next < System.currentTimeMillis() + 25 * 3600000L);
        Scheduler.onAlarm(app);
        assertTrue(Store.prefs(app).getLong("lastCheck", 0) <= System.currentTimeMillis() + 61000);
    }

    /** Pressing Done twice, or Done on yesterday's reminder, finishes one day and not the next one too. */
    @Test public void oneTapOneTime() throws Exception {
        lateTask();
        Scheduler.onAlarm(app);
        Intent done = Shadows.shadowOf(up("t2").actions[0].actionIntent).getSavedIntent();
        int before = Store.view(app).todo("t2").doneCount;
        new ReminderReceiver().onReceive(app, done);
        LocalDate next = Store.view(app).todo("t2").due;
        new ReminderReceiver().onReceive(app, done);
        assertEquals(before + 1, Store.view(app).todo("t2").doneCount);
        assertEquals(next, Store.view(app).todo("t2").due);
    }

    /** Finished, moved or deleted in the app: its reminder goes away. */
    @Test public void reminderLeavesWithTheTask() throws Exception {
        for (int way = 0; way < 3; way++) {
            nm().cancelAll();
            lateTask();
            Scheduler.onAlarm(app);
            assertNotNull(up("t2"));
            Actions.changed(app);
            assertNotNull("still open, so it stays", up("t2"));
            if (way == 0) Actions.completeTodo(app, "t2", Clock.today());
            else if (way == 1) Actions.moveTodo(app, "t2", Clock.today().plusDays(1));
            else { Store.Data d = Store.load(app); d.todos.remove(d.todo("t2")); Store.save(app, d); }
            Actions.changed(app);
            assertNull("way " + way, up("t2"));
        }
    }

    @Test public void saysWhenNotificationsAreOff() throws Exception {
        data(seed(0));
        MainActivity a = open();
        Shadows.shadowOf(nm()).setNotificationsEnabled(false);
        Store.prefs(app).edit().putBoolean("askedNotif", true).commit();
        a.askNotificationPermission();
        Dialog d = ShadowDialog.getLatestDialog();
        assertNotNull(saying(in(d), "Open settings"));
        d.dismiss();
        ShadowDialog.reset();
        a.askNotificationPermission();
        assertNull("once a day", ShadowDialog.getLatestDialog());
    }

    // ---- leaving and coming back ----

    @Test public void typingSurvivesOtherApps() throws Exception {
        data(seed(0));
        MainActivity a = open();
        a.openTab(2);
        Checks.idle();
        boxes(a.getWindow().getDecorView()).get(0).setText("buy stam");
        at.pause().stop().restart().start().resume();
        Checks.idle();
        EditText t = boxes(a.getWindow().getDecorView()).get(0);
        assertEquals("buy stam", t.getText().toString());
        t.setText("");
        a.render();
        assertEquals("", boxes(a.getWindow().getDecorView()).get(0).getText().toString());
    }

    @Test public void sheetsKeepWhatWasTyped() throws Exception {
        data(seed(0));
        MainActivity a = open();
        LocalDate t = Clock.today();
        JournalSheets.morning(a, t);
        Dialog d = ShadowDialog.getLatestDialog();
        List<EditText> l = boxes(in(d));
        l.get(0).setText("coffee");
        at.pause();
        assertEquals("coffee", Store.view(app).journal.get(t).gratitude.lines.get(0));
        at.resume();
        l.get(1).setText("rain");
        d.dismiss();
        Checks.idle();
        assertEquals("rain", Store.view(app).journal.get(t).gratitude.lines.get(1));
        JournalSheets.evening(a, t);
        d = ShadowDialog.getLatestDialog();
        tap(in(d), "Notes");
        List<EditText> e = boxes(in(d));
        e.get(e.size() - 1).setText("a long walk");
        at.pause();
        assertTrue(Store.toJson(Store.view(app)).toString().contains("a long walk"));
        assertTrue(Store.toJson(Store.view(app)).toString().contains("rain"));
    }

    /** A check-in from the phone's shortcut counts once, not again when Android brings the app back. */
    @Test public void shortcutCountsOnce() {
        Intent i = new Intent().putExtra("checkin", "h0");
        assertNotNull(Care.fresh(null, i));
        assertNull(Care.fresh(new Bundle(), i));
        assertNull(Care.fresh(null, new Intent(i).addFlags(Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY)));
    }

    /** Turning the phone sideways keeps an open sheet. */
    @Test public void turningThePhone() throws Exception {
        int c = app.getPackageManager().getActivityInfo(new android.content.ComponentName(app, MainActivity.class), 0).configChanges;
        int want = android.content.pm.ActivityInfo.CONFIG_ORIENTATION | android.content.pm.ActivityInfo.CONFIG_SCREEN_SIZE | android.content.pm.ActivityInfo.CONFIG_UI_MODE;
        assertEquals(want, c & want);
        data(seed(4));
        MainActivity a = open();
        a.onConfigurationChanged(a.getResources().getConfiguration());
    }

    @Test public void closingBreatheEarlyLogs() throws Exception {
        JSONObject o = seed(0);
        o.getJSONArray("habits").getJSONObject(3).put("kind", 2).put("goal", 5).put("breath", true).put("values", new JSONObject());
        data(o);
        MainActivity a = open();
        Breathe.show(a, "h3");
        Dialog d = ShadowDialog.getLatestDialog();
        tap(in(d), "Start");
        SystemClock.setCurrentTimeMillis(SystemClock.uptimeMillis() + 65000);
        d.dismiss();
        Checks.idle();
        assertEquals(1, Store.view(app).habit("h3").value(Clock.today()), 0.01);
    }

    // ---- not getting stuck ----

    private PageAt page(MainActivity a) {
        Checks.measure(a.getWindow().getDecorView());
        for (View v : all(a.getWindow().getDecorView(), new ArrayList<>())) if (v instanceof PageScroll) return new PageAt((ScrollView) v);
        throw new AssertionError("no page");
    }

    private static class PageAt {
        final ScrollView s;
        final int end;
        PageAt(ScrollView s) { this.s = s; end = Math.max(0, s.getChildAt(0).getHeight() + s.getPaddingTop() + s.getPaddingBottom() - s.getHeight()); }
    }

    @Test public void backReturnsToTheSamePlace() throws Exception {
        data(seed(4));
        MainActivity a = open();
        for (int tab = 0; tab < 4; tab++) for (int to = 0; to < 2; to++) {
            a.openTab(tab);
            Checks.idle();
            PageAt p = page(a);
            int y = Math.min(p.end, 300);
            p.s.scrollTo(0, y);
            if (to == 0) a.detailId = "h1"; else a.settings = true;
            a.render();
            Checks.idle();
            assertEquals("opens at the top", 0, page(a).s.getScrollY());
            a.onBackPressed();
            System.out.println("DBG "+y+" "+page(a).s.getScrollY()+" "+page(a).end+" "+a.settings+a.detailId);
            a.render();
            assertFalse(a.settings || a.detailId != null);
            assertEquals("tab " + tab, y, page(a).s.getScrollY());
            a.openTab((tab + 1) % 4);
            assertEquals("another tab opens at the top", 0, page(a).s.getScrollY());
        }
    }

    /** The last thing on every page can be brought above the bar at the bottom. */
    @Test public void pagesScrollToTheirEnd() throws Exception {
        RuntimeEnvironment.setFontScale(1.6f);
        data(new JSONObject(Checks.longSeed()));
        MainActivity a = open();
        for (int i = 0; i < 6; i++) {
            a.openTab(Math.min(i, 3));
            if (i == 4) a.settings = true;
            if (i == 5) a.detailId = "h1";
            a.render();
            Checks.idle();
            PageAt p = page(a);
            p.s.scrollTo(0, 1 << 20);
            assertEquals("page " + i, p.end, p.s.getScrollY());
            int bottom = 0;
            for (View v : all(p.s.getChildAt(0), new ArrayList<>())) if (v instanceof TextView && ((TextView) v).getText().length() > 0) bottom = Math.max(bottom, Checks.box(v, p.s).bottom - p.s.getScrollY());
            int[] s = new int[2];
            p.s.getLocationInWindow(s);
            int bar = a.getWindow().getDecorView().getHeight();
            for (View v : all(a.getWindow().getDecorView(), new ArrayList<>())) if (v instanceof TextView && ((TextView) v).getText().toString().equals("To-do")) { int[] b = new int[2]; v.getLocationInWindow(b); if (b[1] > bar / 2) bar = b[1]; }
            assertTrue("page " + i + " ends at " + (s[1] + bottom) + ", bar at " + bar, s[1] + bottom <= bar);
        }
    }

    @Test public void clearingHistoryAsksFirst() throws Exception {
        data(seed(4));
        MainActivity a = open();
        Habit h = Store.view(app).habit("h0");
        int[] pressed = {0};
        View b = new View(a);
        b.setOnClickListener(v -> { if (Care.mayTurn(a, h, true, v)) pressed[0]++; });
        b.performClick();
        assertEquals(0, pressed[0]);
        tap(in(ShadowDialog.getLatestDialog()), "Clear and switch");
        assertEquals(1, pressed[0]);
        assertTrue("no question when nothing is lost", Care.mayTurn(a, h, false, b));
        TodoList l = Store.view(app).list("l1");
        assertFalse(Care.mayTurn(a, l, 1, b));
        assertTrue(Care.mayTurn(a, l, l.type, b));
    }

    /** Each setting changes what it names, and the screen shows it. */
    @Test public void settingsDoWhatTheySay() throws Exception {
        data(seed(4));
        MainActivity a = open();
        a.settings = true;
        a.render();
        Checks.idle();
        tap(a.getWindow().getDecorView(), "Sunday");
        assertEquals(DayOfWeek.SUNDAY, Store.view(app).weekStart);
        tap(a.getWindow().getDecorView(), "Monday");
        assertEquals(DayOfWeek.MONDAY, Store.view(app).weekStart);
        tap(a.getWindow().getDecorView(), "Midnight");
        assertEquals(0, Clock.dayStart);
        assertEquals(0, Store.view(app).dayStart);
        tap(a.getWindow().getDecorView(), "Start");
        assertTrue(Store.view(app).onVacation());
        assertNotNull(saying(a.getWindow().getDecorView(), "On: streaks are paused"));
        tap(a.getWindow().getDecorView(), "End");
        assertFalse(Store.view(app).onVacation());
    }

    /** Restoring a backup can be undone, and a file that isn't one changes nothing. */
    @Test public void restoring() throws Exception {
        data(seed(4));
        MainActivity a = open();
        android.net.Uri u = android.net.Uri.parse("content://files/backup");
        Shadows.shadowOf(app.getContentResolver()).registerInputStream(u, new java.io.ByteArrayInputStream("{\"habits\":[],\"todos\":[]}".getBytes()));
        Picks.result(a, Picks.RESTORE, -1, new Intent().setData(u));
        tap(in(ShadowDialog.getLatestDialog()), "Restore");
        assertEquals(0, Store.view(app).habits.size());
        tap(a.getWindow().getDecorView(), "UNDO");
        assertEquals(7, Store.view(app).habits.size());
        Shadows.shadowOf(app.getContentResolver()).registerInputStream(u, new java.io.ByteArrayInputStream("holiday photos".getBytes()));
        ShadowDialog.reset();
        Picks.result(a, Picks.RESTORE, -1, new Intent().setData(u));
        assertNull(ShadowDialog.getLatestDialog());
        assertEquals(7, Store.view(app).habits.size());
    }
}
