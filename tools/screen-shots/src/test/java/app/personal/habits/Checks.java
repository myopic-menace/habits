package app.personal.habits;

import android.app.Application;
import android.app.Dialog;
import android.graphics.Rect;
import android.os.Looper;
import android.text.Layout;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ScrollView;
import android.widget.TextView;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDialog;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;

import static org.junit.Assert.assertTrue;

/**
 * The looks check that runs before every release: opens every screen, sheet and dialog at a normal and a narrow
 * phone, with normal and larger text, over data with long names, and measures it. It fails on text that is cut off,
 * text or buttons that run outside what holds them, things that overlap, and text closer than 6dp to a card's edge.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 36, qualifiers = "w392dp-h850dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class Checks {
    interface Scene { void open(MainActivity a) throws Exception; }

    static final TreeSet<String> found = new TreeSet<>();
    static float d;
    /** Names the person typed may end in dots where there is one line for them. The app's own words may not. */
    /** The two rows that are meant to be swiped: the lists on To-do and the emoji in the icon picker. */
    private static final java.util.Set<String> SWIPE = new java.util.HashSet<>(java.util.Arrays.asList("To-do", "Icons"));
    /** An app somebody just installed. */
    static final String NEW = "{\"app\":\"habits\",\"habits\":[],\"todos\":[],\"lists\":[]}";
    static final java.util.Set<String> LONG = new java.util.HashSet<>(java.util.Arrays.asList("Read twenty pages before bed", "No sugar or late night snacking",
            "Errands and shopping around town", "Call the veterinarian about the follow-up appointment and refill"));

    static String longSeed() {
        LocalDate t = Clock.today();
        return Shots.seed(4)
                .replace("\"name\":\"Read\"", "\"name\":\"Read twenty pages before bed\"")
                .replace("\"name\":\"No sugar\"", "\"name\":\"No sugar or late night snacking\"")
                .replace("\"title\":\"Call the vet\"", "\"title\":\"Call the veterinarian about the follow-up appointment and refill\"")
                .replace("\"name\":\"Errands\"", "\"name\":\"Errands and shopping around town\"")
                .replace("\"moods\":{", "\"wins\":[{\"id\":\"w1\",\"date\":\"" + t + "\",\"text\":\"Finished the forms and called about the insurance\"}],\"moods\":{");
    }

    static String name(View v) {
        String s = v instanceof TextView ? "\"" + ((TextView) v).getText() + "\"" : v.getClass().getSimpleName() + (v.getContentDescription() == null ? "" : "[" + v.getContentDescription() + "]");
        return s.length() > 60 ? s.substring(0, 60) + "…" : s;
    }

    static void bad(String scene, String what, View v) { found.add(scene + " · " + what + " · " + name(v)); }

    /** Bounds of v inside root, ignoring scrolling. */
    static Rect box(View v, View root) {
        Rect r = new Rect(0, 0, v.getWidth(), v.getHeight());
        for (View x = v; x != root; x = (View) x.getParent()) r.offset(x.getLeft(), x.getTop());
        return r;
    }

    /** Where the letters are, inside the view. */
    static Rect letters(TextView t) {
        Layout l = t.getLayout();
        if (l == null || t.getText().length() == 0) return null;
        float lo = 1e9f, hi = -1e9f;
        for (int i = 0; i < l.getLineCount(); i++) { lo = Math.min(lo, l.getLineLeft(i)); hi = Math.max(hi, l.getLineRight(i)); }
        int x = t.getTotalPaddingLeft() - t.getScrollX();
        return new Rect(x + (int) lo, t.getTotalPaddingTop(), x + (int) Math.ceil(hi), t.getTotalPaddingTop() + l.getHeight());
    }

    static void walk(String scene, View v, View root, boolean sideways) {
        if (v.getVisibility() != View.VISIBLE || v.getAlpha() == 0f ) return;
        if (v.getWidth() == 0 && v.getHeight() == 0) return;
        if (v instanceof TextView) {
            TextView t = (TextView) v;
            Layout l = t.getLayout();
            Rect in = letters(t);
            if (l != null && in != null) {
                boolean cut = false;
                for (int i = 0; i < l.getLineCount(); i++) if (l.getEllipsisCount(i) > 0) cut = true;
                if (cut && !LONG.contains(t.getText().toString())) bad(scene, "text shortened", v);
                if (in.bottom > t.getHeight() + d) bad(scene, "text taller than its box", v);
                if (!(t instanceof EditText) && (in.right > t.getWidth() + d || in.left < -d)) bad(scene, "text wider than its box", v);
            }
            if (t instanceof EditText && t.getText().length() == 0 && t.getHint() != null && t.getMaxLines() == 1
                    && t.getPaint().measureText(t.getHint().toString()) > t.getWidth() - t.getTotalPaddingLeft() - t.getTotalPaddingRight() + d) bad(scene, "hint cut: " + t.getHint(), v);
        }
        if (v.getParent() instanceof ViewGroup && v != root) {
            ViewGroup p = (ViewGroup) v.getParent();
            boolean sc = p instanceof ScrollView || p instanceof HorizontalScrollView || p instanceof android.widget.AbsListView;
            if (p instanceof HorizontalScrollView && SWIPE.stream().noneMatch(scene::endsWith) && v.getWidth() + p.getPaddingLeft() + p.getPaddingRight() > p.getWidth() + d) bad(scene, "row cut at the side, scrolls", v instanceof ViewGroup && ((ViewGroup) v).getChildCount() > 0 ? first((ViewGroup) v) : v);
            if (!sc && !sideways && v.getTranslationX() == 0 && (v.getRight() > p.getWidth() + d || v.getLeft() < -d)) bad(scene, "runs past the side of what holds it", v);
            if (!sc && v.getTranslationY() == 0 && (v.getBottom() > p.getHeight() + d || v.getTop() < -d)) bad(scene, "runs past the bottom of what holds it", v);
        }
        if (v instanceof TextView && !(v instanceof EditText)) {
            // distance from the letters to the edge of the nearest thing with an outline
            Rect in = letters((TextView) v);
            for (View x = v; in != null && x != null; x = x.getParent() instanceof View && x != root ? (View) x.getParent() : null) {
                if (x instanceof HorizontalScrollView || x instanceof ScrollView) break;
                if (x.getBackground() instanceof Dusk.Card || x.getBackground() instanceof Glass.Panel) {
                    Rect b = box(v, x);
                    int left = b.left + in.left, right = x.getWidth() - b.left - in.right, top = b.top + in.top, bot = x.getHeight() - b.top - in.bottom;
                    if (Math.min(left, right) < 6 * d) bad(scene, "text " + Math.round(Math.min(left, right) / d) + "dp from the side", v);
                    if (Math.min(top, bot) < 2 * d) bad(scene, "text " + Math.round(Math.min(top, bot) / d) + "dp from the top or bottom", v);
                    break;
                }
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            boolean sw = sideways || v instanceof HorizontalScrollView;
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                walk(scene, c, root, sw);
                if (!(g instanceof android.widget.LinearLayout || g instanceof Flow)) continue;
                for (int j = i + 1; j < g.getChildCount(); j++) {
                    View e = g.getChildAt(j);
                    if (c.getVisibility() != View.VISIBLE || e.getVisibility() != View.VISIBLE) continue;
                    Rect a = new Rect(c.getLeft(), c.getTop(), c.getRight(), c.getBottom()), b = new Rect(e.getLeft(), e.getTop(), e.getRight(), e.getBottom());
                    if (a.intersect(b) && a.width() > d && a.height() > d) bad(scene, "overlaps " + name(e), c);
                }
            }
        }
    }

    static View first(ViewGroup g) { View c = g.getChildAt(0); return c instanceof ViewGroup && ((ViewGroup) c).getChildCount() > 0 ? first((ViewGroup) c) : c; }

    static void idle() { Shadows.shadowOf(Looper.getMainLooper()).idleFor(1200, java.util.concurrent.TimeUnit.MILLISECONDS); }

    static void measure(View root) {
        int w = root.getResources().getDisplayMetrics().widthPixels, h = root.getResources().getDisplayMetrics().heightPixels;
        idle();
        for (int i = 0; i < 2; i++) {
            root.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
            root.layout(0, 0, w, h);
            idle();
        }
    }

    static List<Object[]> scenes() {
        List<Object[]> s = new ArrayList<>();
        s.add(new Object[]{"Today", (Scene) a -> a.openTab(0)});
        s.add(new Object[]{"Habits", (Scene) a -> a.openTab(1)});
        s.add(new Object[]{"To-do", (Scene) a -> a.openTab(2)});
        s.add(new Object[]{"Mind", (Scene) a -> a.openTab(3)});
        s.add(new Object[]{"Habit page", (Scene) a -> { a.openTab(1); a.detailId = "h1"; a.render(); }});
        s.add(new Object[]{"Settings", (Scene) a -> { a.openTab(0); a.settings = true; a.render(); }});
        s.add(new Object[]{"Reorder", (Scene) a -> { a.openTab(1); a.reorder = true; a.render(); }});
        s.add(new Object[]{"Undo bar", (Scene) a -> { a.openTab(0); a.offerUndo("Done · Read", a.snapshot()); }});
        s.add(new Object[]{"*Roll", (Scene) Roll::show});
        s.add(new Object[]{"*Habit editor", (Scene) a -> HabitEditor.show(a, "h1")});
        s.add(new Object[]{"*New habit", (Scene) a -> HabitEditor.show(a, null)});
        s.add(new Object[]{"*Task editor", (Scene) a -> TodoEditor.show(a, "t2", null)});
        s.add(new Object[]{"*New task", (Scene) a -> TodoEditor.show(a, null, null)});
        s.add(new Object[]{"*Focus", (Scene) Focus::show});
        s.add(new Object[]{"*Focus running", (Scene) a -> { Focus.start(a, 25, 5, 3); Focus.show(a); Focus.stop(a); }});
        s.add(new Object[]{"*Log amount", (Scene) a -> LogDialog.show(a, "h1", Clock.today())});
        s.add(new Object[]{"*List editor", (Scene) a -> ListEditor.show(a, "l2")});
        s.add(new Object[]{"*Journal habit", (Scene) a -> JournalDialog.show(a, "h5", Clock.today())});
        s.add(new Object[]{"*Mood", (Scene) a -> MindDialogs.mood(a, Clock.today(), 0)});
        s.add(new Object[]{"*Add a win", (Scene) MindDialogs::addWin});
        s.add(new Object[]{"*Wins jar", (Scene) MindDialogs::jar});
        s.add(new Object[]{"*Morning", (Scene) a -> JournalSheets.morning(a, Clock.today())});
        s.add(new Object[]{"*Evening", (Scene) a -> JournalSheets.evening(a, Clock.today())});
        s.add(new Object[]{"*Journal history", (Scene) JournalSheets::history});
        s.add(new Object[]{"*Breathe", (Scene) a -> Breathe.show(a, null)});
        s.add(new Object[]{"*Breathe guide", (Scene) a -> Breathe.guide(a, 0, null)});
        s.add(new Object[]{"*Vibration", (Scene) a -> Breathe.vibrationPicker(a, null)});
        s.add(new Object[]{"*Icons", (Scene) a -> IconPicker.show(a, Glass.ACCENT, null)});
        s.add(new Object[]{"*Confirm", (Scene) a -> a.confirm("Start vacation mode?", "Streaks are paused until you turn it off. Days on vacation don't count against any habit.", "Start", null)});
        return s;
    }

    static void sweep(String size, float font) throws Exception {
        if (!size.isEmpty()) RuntimeEnvironment.setQualifiers(size);
        RuntimeEnvironment.setFontScale(font);
        Application app = RuntimeEnvironment.getApplication();
        Store.save(app, Store.fromJson(longSeed()));
        Store.flush();
        MainActivity a = Robolectric.buildActivity(MainActivity.class).setup().get();
        d = a.getResources().getDisplayMetrics().density;
        String tag = Math.round(a.getResources().getConfiguration().screenWidthDp) + "dp x" + font + " · ";
        for (Object[] s : scenes()) {
            String name = (String) s[0];
            boolean dialog = name.startsWith("*");
            a.settings = false; a.reorder = false; a.detailId = null;
            if (dialog) ShadowDialog.reset();
            ((Scene) s[1]).open(a);
            idle();
            View root = a.getWindow().getDecorView();
            Dialog dl = dialog ? ShadowDialog.getLatestDialog() : null;
            if (dialog) { assertTrue(name + " did not open", dl != null); root = dl.getWindow().getDecorView(); }
            measure(root);
            for (int pass = 0; pass < 2; pass++) walk(tag + name.replace("*", ""), root, root, false);
            if (System.getProperty("checks.pics", "").length() > 0) pic(root, size.length() + "-" + font + "-" + name.replace("*", "").replace(' ', '_'));
            if (dl != null) dl.dismiss();
            idle();
        }
    }

    /** Widgets at the sizes a launcher gives them, their lists filled with the rows their services make. */
    static void widgets(float font) throws Exception {
        RuntimeEnvironment.setFontScale(font);
        Application app = RuntimeEnvironment.getApplication();
        Glass.init(app);
        for (int state = 0; state < 2; state++) {
            Store.save(app, Store.fromJson(state == 0 ? longSeed() : NEW));
            Store.flush();
            String when = "widget x" + font + (state == 0 ? " · " : " empty · ");
            d = app.getResources().getDisplayMetrics().density;
            for (int[] z : new int[][]{{340, 220}, {250, 110}, {180, 150}, {120, 70}, {60, 60}}) {
                String at = " " + z[0] + "x" + z[1];
                int[] id = new int[5];
                Class<?>[] kinds = {TodayWidgetProvider.class, HabitsWidgetProvider.class, HabitsGridWidgetProvider.class, TodoWidgetProvider.class, JournalWidgetProvider.class};
                for (int i = 0; i < 5; i++) id[i] = place(app, kinds[i], z);
                widget(when + "Today" + at, Widgets.buildToday(app, id[0]), new TodayWidgetService.Factory(app, id[0]), z);
                widget(when + "Habits" + at, Widgets.buildHabits(app, id[1], false), new HabitsWidgetService.Factory(app, z[0] < 150 || z[1] < 130 ? "mini" : "list", id[1]), z);
                widget(when + "Habits grid" + at, Widgets.buildHabits(app, id[2], true), new HabitsWidgetService.Factory(app, z[0] < 150 || z[1] < 130 ? "mini" : "grid", id[2]), z);
                widget(when + "To-do" + at, Widgets.buildTodo(app, id[3]), new TodoWidgetService.Factory(app, id[3]), z);
                if (z[0] >= 180) widget(when + "Journal" + at, JournalWidgetProvider.build(app, id[4]), null, z);
            }
        }
    }

    /** Puts a widget on the pretend home screen at a size. */
    @SuppressWarnings("unchecked")
    static int place(Application app, Class<?> kind, int[] z) {
        android.appwidget.AppWidgetManager m = android.appwidget.AppWidgetManager.getInstance(app);
        int id = Shadows.shadowOf(m).createWidget((Class<? extends android.appwidget.AppWidgetProvider>) kind, app.getResources().getIdentifier("widget_today", "layout", app.getPackageName()));
        android.os.Bundle o = new android.os.Bundle();
        o.putInt(android.appwidget.AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, z[0]);
        o.putInt(android.appwidget.AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, z[1]);
        m.updateAppWidgetOptions(id, o);
        return id;
    }

    static void widget(String name, android.widget.RemoteViews rv, android.widget.RemoteViewsService.RemoteViewsFactory rows, int[] z) throws Exception {
        Application app = RuntimeEnvironment.getApplication();
        android.widget.FrameLayout f = new android.widget.FrameLayout(app);
        View v = null;
        for (java.lang.reflect.Method m : android.widget.RemoteViews.class.getDeclaredMethods())
            if (m.getName().equals("apply") && m.getParameterCount() == 4 && m.getParameterTypes()[3] == android.util.SizeF.class) {
                m.setAccessible(true);
                v = (View) m.invoke(rv, app, f, null, new android.util.SizeF(z[0], z[1]));
            }
        final int w = Math.round(z[0] * d), h = Math.round(z[1] * d);
        f.addView(v, new android.widget.FrameLayout.LayoutParams(w, h));
        View list = v.findViewById(app.getResources().getIdentifier("list", "id", app.getPackageName()));
        View empty = v.findViewById(app.getResources().getIdentifier("empty", "id", app.getPackageName()));
        if (list instanceof android.widget.AbsListView && rows != null) {
            rows.onDataSetChanged();
            ((android.widget.AbsListView) list).setAdapter(new android.widget.BaseAdapter() {
                public int getCount() { return rows.getCount(); }
                public Object getItem(int i) { return i; }
                public long getItemId(int i) { return i; }
                public View getView(int i, View old, ViewGroup g) { return rows.getViewAt(i).apply(app, g); }
            });
            if (empty != null) empty.setVisibility(rows.getCount() == 0 ? View.VISIBLE : View.GONE);
            list.setVisibility(rows.getCount() == 0 ? View.GONE : View.VISIBLE);
        }
        for (int i = 0; i < 2; i++) {
            f.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
            f.layout(0, 0, w, h);
            idle();
        }
        pictures(name, f, f);
        if (System.getProperty("checks.pics", "").length() > 0) pic(f, name.replace(" · ", "-").replace(' ', '_'));
    }

    /** Words on widgets are pictures: they must keep their size and stay inside. */
    static void pictures(String scene, View v, View root) {
        if (v.getVisibility() != View.VISIBLE) return;
        if (v instanceof android.widget.ImageView && ((android.widget.ImageView) v).getDrawable() instanceof android.graphics.drawable.BitmapDrawable && v.getContentDescription() != null) {
            android.graphics.drawable.Drawable p = ((android.widget.ImageView) v).getDrawable();
            float room = Math.min((v.getWidth() - v.getPaddingLeft() - v.getPaddingRight()) / (float) p.getIntrinsicWidth(), (v.getHeight() - v.getPaddingTop() - v.getPaddingBottom()) / (float) p.getIntrinsicHeight());
            if (room < .85f) bad(scene, "words squeezed to " + Math.round(room * 100) + "%", v);
        }
        if (v.getParent() instanceof ViewGroup && v != root && !(v.getParent() instanceof android.widget.AbsListView)) {
            ViewGroup p = (ViewGroup) v.getParent();
            if (v.getRight() > p.getWidth() + d || v.getLeft() < -d || v.getBottom() > p.getHeight() + d || v.getTop() < -d) bad(scene, "cut off", v);
        }
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) pictures(scene, ((ViewGroup) v).getChildAt(i), root);
    }

    static void pic(View root, String name) throws Exception {
        android.graphics.Bitmap b = android.graphics.Bitmap.createBitmap(root.getWidth(), root.getHeight(), android.graphics.Bitmap.Config.ARGB_8888);
        android.graphics.Canvas c = new android.graphics.Canvas(b);
        c.drawColor(0xFF04091A);
        root.draw(c);
        try (java.io.FileOutputStream o = new java.io.FileOutputStream(System.getProperty("checks.pics") + "/" + name + ".png")) { b.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, o); }
    }

    static void report() {
        for (String s : found) System.out.println("LOOK " + s);
        assertTrue(found.size() + " things look wrong, listed above as LOOK", found.isEmpty());
    }

    @Test public void widgets() throws Exception { found.clear(); widgets(1f); widgets(1.3f); widgets(1.6f); report(); }
    @Test public void phone() throws Exception { found.clear(); sweep("", 1f); report(); }
    @Test public void phoneLargerText() throws Exception { found.clear(); sweep("", 1.3f); report(); }
    @Test public void narrowPhone() throws Exception { found.clear(); sweep("w340dp-h700dp-xhdpi", 1f); report(); }
    @Test public void largestText() throws Exception { found.clear(); sweep("", 1.6f); report(); }
}
