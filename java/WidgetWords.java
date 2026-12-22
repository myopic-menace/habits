package app.personal.habits;

import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Bundle;
import android.os.SystemClock;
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
        float sp = 14, min, spacing, max = 200;
        boolean caps;
        Look(int weight, float sp, int color, float max) { this.weight = weight; this.sp = sp; this.min = sp; this.color = color; this.max = max; }
        Look caps() { caps = true; spacing = .16f; return this; }
        Look atLeast(float v) { min = v; return this; }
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

    private static long innerAt;
    private static int innerDp = 250;

    /** The room between a widget's 20 dp sides: the narrowest of the placed Habits widgets that fits a list, or a middling guess. */
    static int inner(Context c) {
        long now = SystemClock.elapsedRealtime();
        if (innerAt != 0 && now - innerAt < 3000) return innerDp;
        int best = 0;
        try {
            AppWidgetManager m = AppWidgetManager.getInstance(c);
            Class<?>[] all = {TodayWidgetProvider.class, HabitsWidgetProvider.class, HabitsGridWidgetProvider.class, TodoWidgetProvider.class, JournalWidgetProvider.class};
            for (Class<?> k : all) {
                int[] ids = m.getAppWidgetIds(new ComponentName(c, k));
                if (ids == null) continue;
                for (int id : ids) {
                    Bundle o = m.getAppWidgetOptions(id);
                    int w = o == null ? 0 : o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0);
                    if (w >= 150 && (best == 0 || w < best)) best = w;   // narrower ones show the ring-only layouts
                }
            }
        } catch (RuntimeException ignored) {
        }
        innerAt = now;
        return innerDp = (best > 0 ? best : 290) - 40;
    }

    private static Look style(Context c, int layout, int id) {
        int in = inner(c);
        if (id == R.id.title) {
            if (layout == R.layout.widget_summary) return new Look(500, 12, Dusk.MINT, Math.max(60, in - 56)).caps().atLeast(10);
            return new Look(500, 12.5f, Dusk.MINT, Math.max(60, in - 124)).caps().atLeast(10.5f);
        }
        if (id == R.id.count) return new Look(400, 12, Dusk.ON_GLASS, 76).atLeast(10);
        if (id == R.id.big) {
            if (layout == R.layout.widget_tiny) return new Look(500, 15, Dusk.TEXT, 44).atLeast(10);
            return new Look(300, 20, Dusk.TEXT, Math.max(60, in - 56)).atLeast(14);
        }
        if (id == R.id.caption) return new Look(400, 12, Dusk.ON_GLASS, Math.max(60, in - 56));
        if (id == R.id.extra) return new Look(400, 13, Dusk.ON_GLASS, 92).atLeast(10.5f);
        if (id == R.id.sub) return new Look(400, 12, Dusk.ON_GLASS, Math.max(60, in - 38));
        if (id == R.id.morning || id == R.id.evening) return new Look(500, 13, Dusk.TEXT, Math.max(50, (in - 8) / 2 - 20)).atLeast(11);
        if (id == R.id.empty) return new Look(400, 14, Dusk.ON_GLASS, Math.max(60, in));
        if (id == R.id.name) {
            if (layout == R.layout.widget_item_header) return new Look(500, 10.5f, Dusk.ON_GLASS, in).caps();
            if (layout == R.layout.widget_item_grid) return new Look(400, 12.5f, Dusk.TEXT, 60).atLeast(11);
            if (layout == R.layout.widget_item_todo) return new Look(400, 15, Dusk.TEXT, Math.max(60, in - 38));
            return new Look(400, 15, Dusk.TEXT, Math.max(60, in - 44 - 100));
        }
        return new Look(400, 14, Dusk.TEXT, in);
    }

    /** Stands in for RemoteViews.setTextViewText. */
    static void text(RemoteViews rv, int id, CharSequence t) {
        Object[] a = slot(rv, id);
        a[0] = t == null ? "" : t;
        put(rv, id, a);
    }

    /** Stands in for RemoteViews.setTextColor. */
    static void color(RemoteViews rv, int id, int color) {
        Object[] a = slot(rv, id);
        a[1] = color;
        if (a[0] != null) put(rv, id, a);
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

    private static void put(RemoteViews rv, int id, Object[] a) {
        Context c = context();
        CharSequence t = (CharSequence) a[0];
        if (c == null) return;
        Look k = style(c, rv.getLayoutId(), id);
        if (a[1] != null) k.color = (Integer) a[1];
        if (k.caps) t = t.toString().toUpperCase(Locale.getDefault());
        rv.setContentDescription(id, t);
        rv.setImageViewBitmap(id, draw(c, t.length() == 0 ? "\u00a0" : t, k));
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
        for (float sp = k.sp; ; sp -= .5f) {
            p.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, sp, dm));
            if (sp - .5f < k.min || Layout.getDesiredWidth(t, p) <= room) break;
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
