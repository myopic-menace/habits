package app.personal.habits;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Bundle;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.widget.RemoteViews;

import java.util.HashMap;
import java.util.Locale;
import java.util.WeakHashMap;

/**
 * Words on a widget, drawn as pictures (7.0.1). A launcher builds a widget's views with a restricted context, and
 * Android's text views skip an app's own fonts (res/font) in one, so a widget TextView can only show the phone's
 * letters. A picture shows Jost everywhere. The words go along as the picture's description for TalkBack, and they
 * follow the phone's text size. Same idea as Lumen's Words.java (see the Duskfall 2.1 notes).
 *
 * The widget code in smali still says "set this text": its setTextViewText and setTextColor calls point here, and
 * the layouts hold an ImageView under each old text id. How each id looks is in style().
 */
final class WidgetWords {
    private WidgetWords() {
    }

    private static final class Look {
        int weight = 400, color = Dusk.TEXT;
        float sp = 14, min, spacing, max = 200, most = 9;
        boolean caps;
        Look(int weight, float sp, int color, float max) { this.weight = weight; this.sp = sp; this.min = sp; this.color = color; this.max = max; }
        Look caps() { caps = true; spacing = .16f; return this; }
        /** Long words get smaller before they are cut short, but never below this, in dp: larger text gives way first. */
        Look atLeast(float v) { min = v; return this; }
        /** How many times its own size it may grow with the phone's text size, where height is short. */
        Look most(float v) { most = v; return this; }
    }

    /** What was last asked for on a view, so a colour set after the words can redraw them. */
    private static final WeakHashMap<RemoteViews, HashMap<Integer, Object[]>> asked = new WeakHashMap<>();

    private static Context context() {
        if (Dusk.app != null) return Dusk.app;
        try {
            Object a = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            if (a instanceof Context) { Dusk.init((Context) a); return (Context) a; }
        } catch (Exception ignored) {
        }
        return null;
    }

    /**
     * The size of the copy being built, in dp. Widgets and their rows are made on several threads at once, one copy
     * at a time on each, so it is kept per thread. Portrait: a launcher reports the narrow width with the tall height.
     */
    private static final ThreadLocal<int[]> size = new ThreadLocal<int[]>() {
        @Override protected int[] initialValue() { return new int[]{290, 160}; }
    };

    static int[] size(Context c, int id) {
        int w = 0, h = 0;
        try {
            Bundle o = AppWidgetManager.getInstance(c).getAppWidgetOptions(id);
            if (o != null) {
                w = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0);
                h = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0);
            }
        } catch (RuntimeException ignored) {   // no such widget: the usual size will do
        }
        int[] s = {w > 0 ? w : 290, h > 0 ? h : 160};
        size.set(s);
        return s;
    }

    /** The full list needs 150 x 130 dp and the one-line kind 110 x 60, whatever the launcher says. */
    private static int wide(int least) { return Math.max(least, size.get()[0]) - 40; }

    static boolean summaryRing() { return size.get()[0] >= 170; }
    static boolean summaryCaption() { return Math.max(60, size.get()[1]) >= 84; }
    /** Is there only room for a name and a number in a row? */
    static boolean little() { return wide(150) < 200; }

    private static Look style(Context c, int layout, int id) {
        int w = size.get()[0], h = size.get()[1], in = wide(150);
        if (layout == R.layout.widget_summary) {
            int room = wide(110) - (summaryRing() ? 56 : 0);
            float most = (Math.max(60, h) - 30) / (summaryCaption() ? 55f : 40f);   // its lines at their own size are that tall
            if (id == R.id.title) return new Look(500, 12, Dusk.MINT, room).caps().atLeast(9).most(most);
            if (id == R.id.big) return new Look(300, 20, Dusk.TEXT, room).atLeast(13).most(most);
            return new Look(400, 12, Dusk.ON_GLASS, room).atLeast(10.5f).most(most);
        }
        if (id == R.id.title) return new Look(500, 12.5f, Dusk.MINT, in).caps().atLeast(10).most(1.6f);
        if (id == R.id.count) return new Look(400, 12, Dusk.ON_GLASS, 76).atLeast(10);
        if (id == R.id.big) return new Look(500, 15, Dusk.TEXT, Math.max(26, Math.min(44, Math.min(w, h) - 30))).atLeast(9);
        if (id == R.id.extra) return new Look(400, 13, Dusk.ON_GLASS, Math.min(110, in * .42f)).atLeast(10.5f);
        if (id == R.id.sub) return new Look(400, 12, Dusk.ON_GLASS, in - 38).atLeast(11);
        if (id == R.id.morning || id == R.id.evening) return new Look(500, 13, Dusk.TEXT, (w - (w < 250 ? 16 : 40) - 8) / 2 - 16).atLeast(10).most(1.6f);
        if (id == R.id.empty) return new Look(400, 14, Dusk.ON_GLASS, layout == R.layout.widget_mini ? wide(110) + 20 : in).atLeast(10);
        if (id == R.id.name) {
            if (layout == R.layout.widget_item_header) return new Look(500, 10.5f, Dusk.ON_GLASS, in).caps();
            if (layout == R.layout.widget_item_grid) return new Look(400, 12.5f, Dusk.TEXT, in / Math.max(1, in / 64) - 5).atLeast(10.5f);
            if (layout == R.layout.widget_item_todo) return new Look(400, 15, Dusk.TEXT, in - 38).atLeast(13);
            return new Look(400, 15, Dusk.TEXT, in - 54).atLeast(13);
        }
        return new Look(400, 14, Dusk.TEXT, in);
    }

    /** A widget's top line: icon, title, count, and what stands right of them ("after" dp). What doesn't fit goes. */
    static void header(RemoteViews rv, String title, String count, int color, int after) {
        int in = rv.getLayoutId() == R.layout.widget_journal ? size.get()[0] - (size.get()[0] < 250 ? 16 : 40) : wide(150);
        boolean icon = in >= 170, number = count.length() > 0 && in >= 135;
        rv.setViewVisibility(R.id.hicon, icon ? android.view.View.VISIBLE : android.view.View.GONE);
        rv.setInt(R.id.hicon, "setColorFilter", color);
        rv.setViewVisibility(R.id.count, number ? android.view.View.VISIBLE : android.view.View.GONE);
        float room = in - 6 - after - (icon ? 16 : 0);
        if (number) room -= 8 + put(rv, R.id.count, slot(rv, R.id.count, count, null), in < 200 ? 46 : 76);
        put(rv, R.id.title, slot(rv, R.id.title, title, color), room);
    }

    /** A habit's row: the name gets all the room the words at the end leave. */
    static void row(RemoteViews rv, String name, String extra) {
        float taken = extra.isEmpty() ? 0 : 10 + put(rv, R.id.extra, slot(rv, R.id.extra, extra, null), 0);
        rv.setViewVisibility(R.id.extra, extra.isEmpty() ? android.view.View.GONE : android.view.View.VISIBLE);
        put(rv, R.id.name, slot(rv, R.id.name, name, null), wide(150) - 44 - taken);
    }

    private static Object[] slot(RemoteViews rv, int id, CharSequence t, Integer color) {
        Object[] a = slot(rv, id);
        a[0] = t;
        if (color != null) a[1] = color;
        return a;
    }

    /** Stands in for RemoteViews.setTextViewText. */
    static void text(RemoteViews rv, int id, CharSequence t) {
        Object[] a = slot(rv, id);
        a[0] = t == null ? "" : t;
        put(rv, id, a, 0);
    }

    /** Stands in for RemoteViews.setTextColor. */
    static void color(RemoteViews rv, int id, int color) {
        Object[] a = slot(rv, id);
        a[1] = color;
        if (a[0] != null) put(rv, id, a, 0);
    }

    /** Words the layouts used to carry themselves. Called right after a widget's RemoteViews is made. */
    static void fixed(RemoteViews rv) {
        int l = rv.getLayoutId();
        String s = l == R.layout.widget_today ? "Nothing left today"
                : l == R.layout.widget_todo ? "All caught up"
                : l == R.layout.widget_mini ? "All set"
                : l == R.layout.widget_habits || l == R.layout.widget_grid ? "Nothing to check in today" : null;
        if (s != null) text(rv, R.id.empty, s);
    }

    private static Object[] slot(RemoteViews rv, int id) {
        synchronized (asked) {
            HashMap<Integer, Object[]> m = asked.get(rv);
            if (m == null) asked.put(rv, m = new HashMap<>());
            Object[] a = m.get(id);
            if (a == null) m.put(id, a = new Object[2]);
            return a;
        }
    }

    /** Draws the words into the view; "room" in dp overrides the look's own. Returns the width they took, in dp. */
    private static float put(RemoteViews rv, int id, Object[] a, float room) {
        Context c = context();
        CharSequence t = (CharSequence) a[0];
        if (c == null) return 0;
        Look k = style(c, rv.getLayoutId(), id);
        if (room > 0) k.max = room;
        if (a[1] != null) k.color = (Integer) a[1];
        if (k.caps) t = t.toString().toUpperCase(Locale.getDefault());
        rv.setContentDescription(id, t);
        Bitmap b = draw(c, t.length() == 0 ? "\u00a0" : t, k);
        rv.setImageViewBitmap(id, b);
        return b.getWidth() / c.getResources().getDisplayMetrics().density;
    }

    /** One line, set smaller down to the look's least size if it is too long, then cut short with an ellipsis. */
    static Bitmap draw(Context c, CharSequence t, Look k) {
        DisplayMetrics dm = c.getResources().getDisplayMetrics();
        int room = Math.max(1, (int) (k.max * dm.density));
        TextPaint p = new TextPaint(TextPaint.ANTI_ALIAS_FLAG | TextPaint.SUBPIXEL_TEXT_FLAG);
        p.setTypeface(Dusk.jost(k.weight));
        p.setColor(k.color);
        p.setLetterSpacing(k.spacing);
        p.setFontFeatureSettings("tnum");
        float px = Math.min(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, k.sp, dm), k.sp * k.most * dm.density), step = dm.density / 2;
        for (; ; px -= step) {
            p.setTextSize(px);
            if (px - step < k.min * dm.density || Layout.getDesiredWidth(t, p) <= room) break;
        }
        // Jost's own line box is loose: the line is 1.25 times its size, with the capitals in the middle of it.
        float line = p.getTextSize() * 1.25f, own = p.getFontMetrics().descent - p.getFontMetrics().ascent;
        StaticLayout s = StaticLayout.Builder.obtain(t, 0, t.length(), p, room).setMaxLines(1)
                .setEllipsize(TextUtils.TruncateAt.END).setIncludePad(false).setLineSpacing(0, line / own).build();
        float w = Math.max(1, Math.min(room, s.getLineWidth(0)));
        Bitmap b = Bitmap.createBitmap((int) Math.ceil(w) + 1, Math.max(1, (int) Math.ceil(line)), Bitmap.Config.ARGB_8888);
        b.setDensity(dm.densityDpi);
        Canvas g = new Canvas(b);
        g.translate(0, line / 2 + p.getTextSize() * .35f - s.getLineBaseline(0));
        s.draw(g);
        return b;
    }
}
