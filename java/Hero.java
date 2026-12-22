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
 * Pieces for the Habits tab: the "Daily progress" card at the top of the list and the date over the title.
 */
final class Hero {
    private Hero() {}

    static final int TEXT = Dusk.TEXT, MUTED = Dusk.ON_GLASS;

    /** The kicker over "Habits": the date, like Today, or vacation mode. */
    static String eyebrow(Store.Data data, LocalDate day) {
        if (data.onVacation()) return "VACATION MODE";
        return day.format(DateTimeFormatter.ofPattern("EEEE · MMM d")).toUpperCase(Locale.getDefault());
    }

    /** Adds the progress card: title, "3 of 5 complete", one plain line, and an aurora bar. */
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
        card.setPadding(dp(a, 20), dp(a, 20), dp(a, 20), dp(a, 20));
        card.setBackground(Glass.card(a));

        TextView k = text(a, "Daily progress", 12.5f, Dusk.MINT, Dusk.jost(500));
        Dusk.title(k);
        card.addView(k);

        TextView t = text(a, done == due ? "All " + due + " complete" : done + " of " + due + " complete", 24, TEXT, Dusk.jost(300));
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(-1, -2);
        tl.topMargin = dp(a, 10);
        card.addView(t, tl);

        TextView s = text(a, line(done, due), 14, MUTED, Dusk.jost(400));
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-1, -2);
        sl.topMargin = dp(a, 4);
        card.addView(s, sl);

        Dusk.Bar bar = new Dusk.Bar(a, done / (float) due);
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(-1, dp(a, 6));
        bl.topMargin = dp(a, 16);
        card.addView(bar, bl);

        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(-1, -2);
        cl.topMargin = dp(a, 4);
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
}
