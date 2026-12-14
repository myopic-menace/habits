package app.personal.habits;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * Frostline pieces for the Habits tab: the frosted "Daily progress" hero card at the top of the list
 * and the date kicker over the title (the count moved into the card).
 */
final class Hero {
    private Hero() {}

    static final int TEXT = 0xFFF0F4FA, MUTED = 0xFFA9B5C8, AQUA = 0xFFA8E4F2, TEAL = 0xFF86DCCB;

    /** The kicker over "Habits": the date, like Today, or vacation mode. */
    static String eyebrow(Store.Data data, LocalDate day) {
        if (data.onVacation()) return "VACATION MODE";
        return day.format(DateTimeFormatter.ofPattern("EEEE · MMM d")).toUpperCase(Locale.getDefault());
    }

    /** Adds the frosted progress card: kicker, "3 of 5 complete", one plain line, and a teal-to-aqua bar. */
    static void progress(MainActivity a, LinearLayout parent, Store.Data data) {
        LocalDate day = Clock.today();
        int due = 0, done = 0;
        for (Habit h : data.habits) {
            if (!h.scheduled(day)) continue;
            due++;
            if (h.complete(day)) done++;
        }
        if (due == 0) return;

        LinearLayout card = new LinearLayout(a);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(a, 18), dp(a, 16), dp(a, 18), dp(a, 18));
        card.setBackground(new Frost(dp(a, 20), dp(a, 1)));

        TextView k = text(a, "DAILY PROGRESS", 11, AQUA, Typeface.create("monospace", Typeface.BOLD));
        k.setLetterSpacing(0.14f);
        card.addView(k);

        TextView t = text(a, done == due ? "All " + due + " complete" : done + " of " + due + " complete", 19, TEXT,
                Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setLetterSpacing(-0.01f);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(-1, -2);
        tl.topMargin = dp(a, 8);
        card.addView(t, tl);

        TextView s = text(a, line(done, due), 14, MUTED, Typeface.create("sans-serif", Typeface.NORMAL));
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-1, -2);
        sl.topMargin = dp(a, 4);
        card.addView(s, sl);

        Bar bar = new Bar(a, done / (float) due);
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(-1, dp(a, 6));
        bl.topMargin = dp(a, 16);
        card.addView(bar, bl);

        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(-1, -2);
        cl.topMargin = dp(a, 4);
        cl.bottomMargin = dp(a, 14);
        parent.addView(card, cl);
    }

    /** The first number in "2 of 3 glasses today": the unit is said once, after the goal. */
    static String lead(Habit h, double v) {
        return h.kind == 1 && !h.unit.isEmpty() ? Habit.num(v) : h.fmt(v);
    }

    static String line(int done, int due) {
        int left = due - done;
        if (left == 0) return "Everything for today is done.";
        if (done == 0) return due == 1 ? "One to go. Start whenever you're ready." : "Start with the easiest one.";
        if (left == 1) return "One left for today.";
        return (done == 1 ? "One down" : done + " down") + ", " + left + " to go.";
    }

    static TextView text(Context c, String s, float sp, int color, Typeface tf) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setTypeface(tf);
        t.setIncludeFontPadding(false);
        return t;
    }

    static int dp(Context c, float v) { return Math.round(v * c.getResources().getDisplayMetrics().density); }

    /** Frostline glass: plum-tinted navy, a soft sheen from the top left, a 1px ice edge and a faint top highlight. */
    static final class Frost extends Drawable {
        final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG), sheen = new Paint(Paint.ANTI_ALIAS_FLAG), edge = new Paint(Paint.ANTI_ALIAS_FLAG);
        final float r, stroke;
        final RectF rf = new RectF();
        int lw, lh;

        Frost(float radius, float strokePx) {
            r = radius;
            stroke = Math.max(1f, strokePx);
            fill.setColor(0xD9262846);
            edge.setStyle(Paint.Style.STROKE);
            edge.setStrokeWidth(stroke);
        }

        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            if (b.width() != lw || b.height() != lh) {
                lw = b.width(); lh = b.height();
                sheen.setShader(new LinearGradient(b.left, b.top, b.left + lw * .36f, b.bottom,
                        new int[]{0x1AFFFFFF, 0x05FFFFFF, 0x00FFFFFF}, new float[]{0f, .44f, 1f}, Shader.TileMode.CLAMP));
                edge.setShader(new LinearGradient(0, b.top, 0, b.bottom, new int[]{0x38FFFFFF, 0x29D3EFF7, 0x1FD3EFF7},
                        new float[]{0f, .25f, 1f}, Shader.TileMode.CLAMP));
            }
            rf.set(b.left + stroke / 2, b.top + stroke / 2, b.right - stroke / 2, b.bottom - stroke / 2);
            c.drawRoundRect(rf, r, r, fill);
            c.drawRoundRect(rf, r, r, sheen);
            c.drawRoundRect(rf, r, r, edge);
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter cf) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** 6dp track in ice at 14% with a teal-to-aqua fill. */
    static final class Bar extends View {
        final float frac;
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        final RectF rf = new RectF();

        Bar(Context c, float frac) {
            super(c);
            this.frac = Math.max(0f, Math.min(1f, frac));
        }

        @Override protected void onDraw(Canvas c) {
            float h = getHeight(), w = getWidth(), rad = h / 2f;
            p.setShader(null);
            p.setColor(0x24D3EFF7);
            rf.set(0, 0, w, h);
            c.drawRoundRect(rf, rad, rad, p);
            if (frac <= 0f) return;
            float fw = Math.max(h, w * frac);
            p.setColor(0xFF000000);
            p.setShader(new LinearGradient(0, 0, fw, 0, TEAL, AQUA, Shader.TileMode.CLAMP));
            rf.set(0, 0, fw, h);
            c.drawRoundRect(rf, rad, rad, p);
        }
    }
}
