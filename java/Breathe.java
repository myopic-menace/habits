package app.personal.habits;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * The breathing screen. Calm, Box, 4-7-8 and Sigh are set by breaths per minute; Custom by seconds.
 * A "Which one?" guide says what each is best for.
 */
final class Breathe {
    static final String[] NAMES = BreathPlan.NAMES;
    /** Short "best for" lines (also shown in the habit editor). */
    static final String[] NOTES = BreathPlan.NOTES;

    private Breathe() {}

    static final class Pattern {
        final String name, blurb;
        final String[] labels;
        final float[] secs, to;

        Pattern(String name, String blurb, String[] labels, float[] secs, float[] to) {
            this.name = name;
            this.blurb = blurb;
            this.labels = labels;
            this.secs = secs;
            this.to = to;
        }

        float cycle() {
            float s = 0;
            for (float f : secs) s += f;
            return s;
        }
    }

    // ---- settings ----

    /** Breaths per minute for a standard style (an older seconds setting is converted once). */
    static float rate(Context c, int style) {
        SharedPreferences p = Store.prefs(c);
        int tenths = p.getInt("breathBpm" + style, -1);
        if (tenths > 0) return BreathPlan.clampRate(style, tenths / 10f);
        String old = style < BreathPlan.SIGH ? p.getString("breathT" + style, null) : null;
        if (old != null) {
            int[] t = parse(old, new int[4]);
            return BreathPlan.clampRate(style, BreathPlan.rateOf(t));
        }
        return BreathPlan.RATE[style];
    }

    static void saveRate(Context c, int style, float bpm) {
        Store.prefs(c).edit().putInt("breathBpm" + style, Math.round(bpm * 10)).apply();
    }

    /** Custom seconds: in, hold, out, hold after. */
    static int[] custom(Context c) {
        return parse(Store.prefs(c).getString("breathT" + BreathPlan.CUSTOM, null), new int[]{5, 0, 5, 0});
    }

    static void saveCustom(Context c, int[] t) {
        Store.prefs(c).edit().putString("breathT" + BreathPlan.CUSTOM, t[0] + "," + t[1] + "," + t[2] + "," + t[3]).apply();
    }

    private static int[] parse(String s, int[] def) {
        int[] t = def.clone();
        if (s == null) return t;
        String[] f = s.split(",");
        for (int i = 0; i < 4 && i < f.length; i++) {
            try {
                t[i] = Integer.parseInt(f[i].trim());
            } catch (NumberFormatException ignored) {}
        }
        return t;
    }

    /** Seconds for each part of the chosen style right now. */
    static float[] seconds(Context c, int style) {
        if (style == BreathPlan.CUSTOM) {
            int[] t = custom(c);
            return new float[]{Math.max(1, t[0]), t[1], Math.max(1, t[2]), t[3]};
        }
        return BreathPlan.secondsAt(style, rate(c, style));
    }

    static Pattern make(int style, float[] s) {
        java.util.List<String> l = new java.util.ArrayList<>();
        java.util.List<Float> sec = new java.util.ArrayList<>(), to = new java.util.ArrayList<>();
        if (style == BreathPlan.SIGH) {
            // two breaths in (the second a short top-up), one long sigh out
            l.add("Breathe in"); sec.add(s[0]); to.add(0.75f);
            l.add("A little more"); sec.add(s[1]); to.add(1f);
            l.add("Long sigh out"); sec.add(s[2]); to.add(0f);
        } else {
            l.add("Breathe in"); sec.add(s[0]); to.add(1f);
            if (s[1] > 0.05f) { l.add("Hold"); sec.add(s[1]); to.add(1f); }
            l.add("Breathe out"); sec.add(s[2]); to.add(0f);
            if (s[3] > 0.05f) { l.add("Hold"); sec.add(s[3]); to.add(0f); }
        }
        float[] a = new float[sec.size()], o = new float[to.size()];
        for (int i = 0; i < a.length; i++) { a[i] = sec.get(i); o[i] = to.get(i); }
        return new Pattern(NAMES[style], BreathPlan.describe(s), l.toArray(new String[0]), a, o);
    }

    /** "6 breaths a minute · in 4 · out 6". */
    static String summary(Context c, int style) {
        float[] s = seconds(c, style);
        float bpm = style == BreathPlan.CUSTOM ? 60f / (s[0] + s[1] + s[2] + s[3]) : rate(c, style);
        String r = BreathPlan.rate(Math.round(bpm * 10) / 10f) + " a minute";
        if (style == BreathPlan.SIGH) return r + " · 2 in, 1 long sigh out";
        return r + " · " + BreathPlan.describe(s).toLowerCase();
    }

    static Habit breathHabit(Store.Data d) {
        for (Habit h : d.habits) if (h.breath && h.kind == 2) return h;
        return null;
    }

    // ---- the screen ----

    static void show(final MainActivity a, String habitId) {
        Store.Data d = Store.view(a);
        Habit h = habitId != null ? d.habit(habitId) : breathHabit(d);
        final String logTo = h == null ? null : h.id;
        final String logName = h == null ? null : h.name;
        final SharedPreferences prefs = Store.prefs(a);
        final int[] style = {h != null ? Math.min(h.pattern, NAMES.length - 1) : prefs.getInt("breathStyle", 0)};
        style[0] = Math.max(0, Math.min(NAMES.length - 1, style[0]));
        final int[] mins = {prefs.getInt("breathMins", 3)};

        final Dialog dialog = new Dialog(a, Glass.appTheme());
        Window w = dialog.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(Glass.background());
            w.addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
            w.setStatusBarColor(0);
            w.setNavigationBarColor(0);
            w.setDecorFitsSystemWindows(false);
        }
        LinearLayout col = U.vbox(a);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        col.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override public WindowInsets onApplyWindowInsets(View v, WindowInsets in) {
                android.graphics.Insets i = in.getInsets(WindowInsets.Type.systemBars());
                v.setPadding(i.left + U.dp(a, 12), i.top + U.dp(a, 8), i.right + U.dp(a, 12), i.bottom + U.dp(a, 28));
                return WindowInsets.CONSUMED;
            }
        });

        // top bar: vibration · title · guide · close
        LinearLayout top = U.hbox(a);
        final ImageView vib = U.iconButton(a, "device-mobile-vibration", Glass.SUB, 40, false);
        top.addView(vib);
        TextView eye = U.text(a, "BREATHE" + (logName != null ? " · " + logName.toUpperCase() : ""), 11.5f, Glass.ACCENT, true);
        eye.setLetterSpacing(0.1f);
        eye.setGravity(Gravity.CENTER);
        eye.setPadding(U.dp(a, 40), 0, 0, 0);     // two buttons on the right, one on the left: this keeps it in the middle
        Glyph.fit(eye);
        top.addView(eye, U.weight(1f));
        ImageView help = U.iconButton(a, "help", Glass.SUB, 40, false);
        help.setContentDescription("Which one should I use?");
        top.addView(help);
        ImageView close = U.iconButton(a, "x", Glass.SUB, 40, false);
        close.setContentDescription("Close");
        top.addView(close);
        col.addView(top, U.lp(U.MATCH, U.WRAP));
        final Runnable drawVib = new Runnable() {
            @Override public void run() {
                int st = Buzz.strength(a);
                vib.setColorFilter(st == 2 ? Glass.ACCENT : Glass.SUB);
                vib.setAlpha(st == 0 ? 0.4f : 1f);
                vib.setContentDescription("Vibration: " + (st == 2 ? "strong" : st == 1 ? "light" : "off"));
            }
        };
        drawVib.run();
        U.tap(vib, new Runnable() {
            @Override public void run() { vibrationPicker(a, drawVib); }
        });

        final LinearLayout chips = U.hbox(a);
        chips.setGravity(Gravity.CENTER);
        final U.ChipRow cs = new U.ChipRow(a);
        cs.setHorizontalScrollBarEnabled(false);
        cs.addView(chips);
        col.addView(cs, U.margins(U.WRAP, U.WRAP, 0, U.dp(a, 14), 0, 0));
        final TextView note = U.text(a, "", 13, Glass.SECOND, false);
        note.setGravity(Gravity.CENTER);
        note.setLineSpacing(0, 1.1f);
        note.setPadding(U.dp(a, 16), U.dp(a, 10), U.dp(a, 16), 0);
        col.addView(note, U.lp(U.MATCH, U.WRAP));
        final TextView sum = U.text(a, "", 13.5f, Glass.SUB, false);
        sum.setGravity(Gravity.CENTER);
        sum.setPadding(U.dp(a, 12), U.dp(a, 6), U.dp(a, 12), U.dp(a, 10));
        col.addView(sum, U.lp(U.MATCH, U.WRAP));

        final Orb orb = new Orb(a);
        col.addView(orb, new LinearLayout.LayoutParams(U.MATCH, 0, 1f));
        final TextView phase = U.text(a, "Ready when you are", 26, Pal.TEXT, false);
        phase.setTypeface(U.light());
        phase.setGravity(Gravity.CENTER);
        col.addView(phase, U.lp(U.MATCH, U.WRAP));
        final TextView left = U.text(a, "", 13, Glass.SUB, false);
        left.setGravity(Gravity.CENTER);
        left.setPadding(0, U.dp(a, 4), 0, U.dp(a, 18));
        col.addView(left, U.lp(U.MATCH, U.WRAP));
        final TextView go = U.text(a, "Start", 16, Pal.INK, true);
        go.setGravity(Gravity.CENTER);
        go.setBackground(Glass.aurora(a, 26));
        col.addView(go, U.lp(U.dp(a, 200), U.dp(a, 52)));

        final Runnable[] draw = new Runnable[1];
        draw[0] = new Runnable() {
            @Override public void run() {
                chips.removeAllViews();
                for (int i = 0; i < NAMES.length; i++) {
                    final int k = i;
                    TextView ch = U.chip(a, a.th, NAMES[i], style[0] == i, Glass.ACCENT);
                    U.tap(ch, new Runnable() {
                        @Override public void run() {
                            if (orb.running) return;
                            style[0] = k;
                            prefs.edit().putInt("breathStyle", k).apply();
                            draw[0].run();
                        }
                    });
                    chips.addView(ch, U.margins(U.WRAP, U.WRAP, U.dp(a, 3), 0, U.dp(a, 3), 0));
                }
                note.setText(NOTES[style[0]]);
                String s = summary(a, style[0]) + " · " + mins[0] + " min";
                sum.setText(s + "   " + Glyph.PENCIL);
                sum.setContentDescription(s + ". Tap to adjust.");
                float al = orb.running ? 0.35f : 1f;
                cs.setAlpha(al);
                sum.setAlpha(al);
                note.setAlpha(al);
            }
        };
        draw[0].run();
        U.tap(sum, new Runnable() {
            @Override public void run() {
                if (orb.running) return;
                adjust(a, style[0], mins, draw[0]);
            }
        });
        U.tap(help, new Runnable() {
            @Override public void run() {
                guide(a, orb.running ? -1 : style[0], new U.IntCb() {
                    @Override public void set(int k) {
                        if (orb.running) return;
                        style[0] = k;
                        prefs.edit().putInt("breathStyle", k).apply();
                        draw[0].run();
                    }
                });
            }
        });

        orb.listener = new Orb.Listener() {
            @Override public void phase(String label, int secsLeft) {
                phase.setText(label);
                Buzz.phase(a, Buzz.kindOf(label), orb.phaseSecs);
            }

            @Override public void tick(int secsLeft) {
                left.setText(secsLeft / 60 + ":" + String.format(java.util.Locale.US, "%02d", secsLeft % 60) + " left");
            }

            @Override public void done(float minutesDone) {
                Buzz.phase(a, 3);
                phase.setText("Nice. Notice how you feel.");
                left.setText(logTo != null ? "Logged " + Habit.minutes(minutesDone) + " to " + logName : "");
                go.setText("Again");
                draw[0].run();
                if (logTo != null) {
                    Actions.addHabitValue(a, logTo, Clock.today(), minutesDone);
                    a.changed();
                }
            }
        };
        U.tap(go, new Runnable() {
            @Override public void run() {
                if (orb.running) {
                    float m = orb.stop();
                    phase.setText("Stopped");
                    go.setText("Start");
                    left.setText("");
                    draw[0].run();
                    if (logTo != null && m >= 0.5f) {
                        Actions.addHabitValue(a, logTo, Clock.today(), Math.round(m * 2) / 2f);
                        a.changed();
                        left.setText("Logged " + Habit.minutes(Math.round(m * 2) / 2f) + " to " + logName);
                    }
                    return;
                }
                orb.start(make(style[0], seconds(a, style[0])), mins[0] * 60);
                go.setText("Stop");
                draw[0].run();
            }
        });
        U.tap(close, new Runnable() {
            @Override public void run() { dialog.dismiss(); }
        });
        dialog.setContentView(col);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            // the close button and going back both end here, so the minutes so far count either way
            @Override public void onDismiss(DialogInterface di) {
                if (!orb.running) return;
                float m = orb.stop();
                if (logTo == null || m < 0.5f) return;
                Actions.addHabitValue(a, logTo, Clock.today(), Math.round(m * 2) / 2f);
                a.changed();
                a.toast("Logged " + Habit.minutes(Math.round(m * 2) / 2f) + " to " + logName);
            }
        });
        dialog.show();
    }

    /** Breaths per minute (or seconds for Custom) and session length. */
    private static void adjust(final MainActivity a, final int style, final int[] mins, final Runnable changed) {
        final boolean custom = style == BreathPlan.CUSTOM;
        final float[] bpm = {rate(a, style)};
        final int[] t = custom(a);
        final int[] m = {mins[0]};
        LinearLayout f = U.vbox(a);
        f.setPadding(U.dp(a, 24), U.dp(a, 4), U.dp(a, 24), U.dp(a, 4));
        TextView n = U.text(a, NOTES[style], 13, Glass.SUB, false);
        n.setLineSpacing(0, 1.12f);
        f.addView(n);
        final TextView detail = U.text(a, "", 13, Glass.SUB, false);
        detail.setPadding(0, U.dp(a, 6), 0, 0);
        final Runnable redetail = new Runnable() {
            @Override public void run() {
                if (custom) detail.setText(BreathPlan.rate(Math.round(BreathPlan.rateOf(t) * 10) / 10f) + " breaths a minute.");
                else detail.setText(BreathPlan.describe(BreathPlan.secondsAt(style, bpm[0])) + " seconds"
                        + (bpm[0] == BreathPlan.RATE[style] ? "" : " · usual: " + BreathPlan.rate(BreathPlan.RATE[style])) + ".");
            }
        };
        if (custom) {
            String[] lab = {"Breathe in", "Hold", "Breathe out", "Hold after"};
            int[] lo = {1, 0, 1, 0};
            for (int i = 0; i < 4; i++) {
                final int k = i;
                f.addView(row(a, lab[i] + " (sec)", U.stepper(a, a.th, t[i], lo[i], 20, new U.IntCb() {
                    @Override public void set(int v) { t[k] = v; redetail.run(); }
                })));
            }
        } else {
            f.addView(row(a, "Breaths per minute", rateStepper(a, style, bpm, redetail)));
        }
        redetail.run();
        f.addView(detail);
        f.addView(row(a, "Minutes", U.stepper(a, a.th, m[0], 1, 30, new U.IntCb() {
            @Override public void set(int v) { m[0] = v; }
        })));
        AlertDialog.Builder b = U.dialog(a).setTitle(NAMES[style]).setView(f)
                .setPositiveButton("Done", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface di, int w) {
                        if (custom) saveCustom(a, t);
                        else saveRate(a, style, bpm[0]);
                        mins[0] = m[0];
                        Store.prefs(a).edit().putInt("breathMins", m[0]).apply();
                        changed.run();
                    }
                })
                .setNegativeButton("Cancel", null);
        if (!custom && rate(a, style) != BreathPlan.RATE[style]) {
            b.setNeutralButton("Reset", new DialogInterface.OnClickListener() {
                @Override public void onClick(DialogInterface di, int w) {
                    saveRate(a, style, BreathPlan.RATE[style]);
                    changed.run();
                }
            });
        }
        AlertDialog d = b.create();
        U.glassDialog(a, d);
        d.show();
    }

    private static View row(Context c, String label, View control) {
        LinearLayout r = U.hbox(c);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(0, U.dp(c, 10), 0, 0);
        r.addView(U.text(c, label, 15, Pal.TEXT, false), U.weight(1f));
        r.addView(control);
        return r;
    }

    /** − 6 + in half-breath steps. */
    private static View rateStepper(final Context c, final int style, final float[] bpm, final Runnable changed) {
        LinearLayout h = U.hbox(c);
        h.setGravity(Gravity.CENTER_VERTICAL);
        final TextView v = U.text(c, BreathPlan.rate(bpm[0]), 17, Pal.TEXT, true);
        v.setGravity(Gravity.CENTER);
        ImageView minus = U.iconButton(c, "minus", Glass.ACCENT, 38, false);
        minus.setContentDescription("Slower");
        ImageView plus = U.iconButton(c, "plus", Glass.ACCENT, 38, false);
        plus.setContentDescription("Faster");
        U.tap(minus, new Runnable() {
            @Override public void run() {
                bpm[0] = BreathPlan.clampRate(style, bpm[0] - BreathPlan.RATE_STEP);
                v.setText(BreathPlan.rate(bpm[0]));
                changed.run();
            }
        });
        U.tap(plus, new Runnable() {
            @Override public void run() {
                bpm[0] = BreathPlan.clampRate(style, bpm[0] + BreathPlan.RATE_STEP);
                v.setText(BreathPlan.rate(bpm[0]));
                changed.run();
            }
        });
        h.addView(minus);
        h.addView(v, U.lp(U.dp(c, 52), U.WRAP));
        h.addView(plus);
        return h;
    }

    /** Which one to use when. Tap "Use this" to switch to it (not while a session runs: current = -1). */
    static void guide(final MainActivity a, final int current, final U.IntCb pick) {
        LinearLayout f = U.vbox(a);
        f.setPadding(U.dp(a, 24), U.dp(a, 4), U.dp(a, 24), U.dp(a, 8));
        final AlertDialog[] dlg = new AlertDialog[1];
        String[] heads = {"Lower heart rate, higher HRV", "Focus and composure", "Falling asleep", "Quick stress reset", "Your own"};
        for (int i = 0; i < NAMES.length; i++) {
            final int k = i;
            LinearLayout card = U.vbox(a);
            boolean on = current == i;
            card.setBackground(on ? Glass.selected(a, Glass.ACCENT, 18) : Glass.card(a, 18));
            card.setPadding(U.dp(a, 16), U.dp(a, 14), U.dp(a, 16), U.dp(a, 14));
            LinearLayout top = U.hbox(a);
            top.setGravity(Gravity.CENTER_VERTICAL);
            TextView name = U.text(a, NAMES[i], 15.5f, on ? U.lighten(Glass.ACCENT) : Pal.TEXT, true);
            top.addView(name);
            TextView head = U.text(a, "  ·  " + heads[i], 12.5f, Glass.SECOND, false);
            Glyph.fit(head);
            top.addView(head, U.weight(1f));
            card.addView(top);
            TextView body = U.text(a, BreathPlan.BEST_FOR[i], 13, Glass.SUB, false);
            body.setLineSpacing(0, 1.12f);
            body.setPadding(0, U.dp(a, 4), 0, 0);
            card.addView(body);
            if (current >= 0 && !on) {
                TextView use = U.chip(a, a.th, "Use " + NAMES[i], false, Glass.ACCENT);
                U.tap(use, new Runnable() {
                    @Override public void run() {
                        pick.set(k);
                        if (dlg[0] != null) dlg[0].dismiss();
                    }
                });
                card.addView(use, U.margins(U.WRAP, U.WRAP, 0, U.dp(a, 8), 0, 0));
            }
            f.addView(card, U.margins(U.MATCH, U.WRAP, 0, U.dp(a, 8), 0, on ? U.dp(a, 12) : 0));
        }
        TextView foot = U.text(a, "For all of them: breathe through your nose if you can, and keep it gentle, not forced. "
                + "Stop if you feel dizzy.", 12.5f, Glass.SUB, false);
        foot.setLineSpacing(0, 1.12f);
        foot.setPadding(0, U.dp(a, 12), 0, 0);
        f.addView(foot);
        ScrollView sc = new ScrollView(a);
        sc.addView(f);
        dlg[0] = U.dialog(a).setTitle("Which one?").setView(sc).setPositiveButton("Close", null).create();
        U.glassDialog(a, dlg[0]);
        dlg[0].show();
    }

    /** Strength and style of the breathing vibration, with buttons to feel each phase. */
    static void vibrationPicker(final MainActivity a, final Runnable changed) {
        final int[] st = {Buzz.strength(a)}, sty = {Buzz.style(a)};
        final LinearLayout f = U.vbox(a);
        f.setPadding(U.dp(a, 24), U.dp(a, 4), U.dp(a, 24), U.dp(a, 4));
        final Runnable[] draw = new Runnable[1];
        draw[0] = new Runnable() {
            @Override public void run() {
                f.removeAllViews();
                LinearLayout sr = U.hbox(a);
                String[] sn = {"Off", "Light", "Strong"};
                for (int k = 2; k >= 0; k--) {
                    final int v = k;
                    TextView ch = U.chip(a, a.th, sn[k], st[0] == k, Glass.ACCENT);
                    ch.setGravity(Gravity.CENTER);
                    U.tap(ch, new Runnable() {
                        @Override public void run() {
                            st[0] = v;
                            if (v > 0) Buzz.play(a, sty[0], BuzzPattern.IN, v, 4f);
                            draw[0].run();
                        }
                    });
                    LinearLayout.LayoutParams lp = U.weight(1f);
                    if (k < 2) lp.leftMargin = U.dp(a, 8);
                    sr.addView(ch, lp);
                }
                f.addView(sr);
                if (st[0] == 0) return;
                TextView hint = U.text(a, "Pick a style, then feel each phase.", 13, Glass.SUB, false);
                hint.setPadding(0, U.dp(a, 12), 0, U.dp(a, 2));
                f.addView(hint);
                for (int s = 0; s < BuzzPattern.NAMES.length; s++) {
                    final int sv = s;
                    final boolean on = sty[0] == s;
                    LinearLayout card = U.vbox(a);
                    card.setBackground(on ? Glass.selected(a, Glass.ACCENT, 18) : Glass.card(a, 18));
                    card.setPadding(U.dp(a, 16), U.dp(a, 14), U.dp(a, 16), U.dp(a, 14));
                    card.addView(U.text(a, (on ? Glyph.CHECK + "  " : "") + BuzzPattern.NAMES[s], 15,
                            on ? U.lighten(Glass.ACCENT) : Pal.TEXT, true));
                    TextView n = U.text(a, BuzzPattern.NOTES[s], 12.5f, Glass.SUB, false);
                    n.setLineSpacing(0, 1.1f);
                    n.setPadding(0, U.dp(a, 2), 0, U.dp(a, 6));
                    card.addView(n);
                    LinearLayout tries = U.hbox(a);
                    String[] lab = {"in", "hold", "out"};
                    final int[] kinds = {BuzzPattern.IN, BuzzPattern.HOLD, BuzzPattern.OUT};
                    for (int k = 0; k < 3; k++) {
                        final int kind = kinds[k];
                        TextView t = U.chip(a, a.th, "Feel " + lab[k], false, Glass.ACCENT);
                        t.setGravity(Gravity.CENTER);
                        Glyph.tight(t);
                        U.tap(t, new Runnable() {
                            @Override public void run() {
                                sty[0] = sv;
                                Buzz.play(a, sv, kind, st[0], 4f);
                                draw[0].run();
                            }
                        });
                        LinearLayout.LayoutParams lp = U.weight(1f);
                        if (k > 0) lp.leftMargin = U.dp(a, 6);
                        tries.addView(t, lp);
                    }
                    card.addView(tries);
                    U.tap(card, new Runnable() {
                        @Override public void run() {
                            sty[0] = sv;
                            draw[0].run();
                        }
                    });
                    f.addView(card, U.margins(U.MATCH, U.WRAP, 0, U.dp(a, 8), 0, on ? U.dp(a, 12) : 0));
                }
            }
        };
        draw[0].run();
        ScrollView sc = new ScrollView(a);
        sc.addView(f);
        AlertDialog d = U.dialog(a).setTitle("Vibration").setView(sc)
                .setPositiveButton("Done", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface di, int w) {
                        Buzz.setStrength(a, st[0]);
                        Buzz.setStyle(a, sty[0]);
                        changed.run();
                    }
                })
                .setNegativeButton("Cancel", null)
                .create();
        U.glassDialog(a, d);
        d.show();
    }

    /** The breathing circle. */
    static final class Orb extends View {
        interface Listener {
            void phase(String label, int secsLeft);
            void tick(int secsLeft);
            void done(float minutesDone);
        }

        Listener listener;
        boolean running;
        /** Length of the current phase, for vibrations that last the whole phase. */
        float phaseSecs = 4f;
        private Pattern pattern;
        private long startMs;
        private int totalSecs, lastPhase = -1, lastSec = -1;
        private float shown = 0.15f;
        private final Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG), core = new Paint(Paint.ANTI_ALIAS_FLAG),
                rim = new Paint(Paint.ANTI_ALIAS_FLAG), guide = new Paint(Paint.ANTI_ALIAS_FLAG);

        Orb(Context c) {
            super(c);
            rim.setStyle(Paint.Style.STROKE);
            rim.setStrokeWidth(U.dp(c, 1.5f));
            guide.setStyle(Paint.Style.STROKE);
            guide.setStrokeWidth(U.dp(c, 1f));
            guide.setColor(0x2ED3EFF7);
        }

        void start(Pattern p, int secs) {
            pattern = p;
            totalSecs = secs;
            startMs = SystemClock.uptimeMillis();
            lastPhase = -1;
            lastSec = -1;
            running = true;
            postInvalidateOnAnimation();
        }

        /** Stops and returns minutes done. */
        float stop() {
            running = false;
            float m = (SystemClock.uptimeMillis() - startMs) / 60000f;
            invalidate();
            return m;
        }

        private static float ease(float t) {
            return (float) (0.5 - Math.cos(Math.PI * Math.max(0f, Math.min(1f, t))) * 0.5);
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth(), h = getHeight(), cx = w / 2f, cy = h / 2f;
            float max = Math.min(w, h) * 0.42f, min = max * 0.38f;
            if (running && pattern != null) {
                float el = (SystemClock.uptimeMillis() - startMs) / 1000f;
                float target;
                if (el >= totalSecs) {
                    running = false;
                    if (listener != null) listener.done(totalSecs / 60f);
                    target = 0;
                } else {
                    float cyc = pattern.cycle(), pos = el % cyc, acc = 0, from = pattern.to[pattern.to.length - 1];
                    int ph = 0;
                    target = 0;
                    for (int i = 0; i < pattern.secs.length; i++) {
                        if (pos < acc + pattern.secs[i]) {
                            ph = i;
                            target = from + (pattern.to[i] - from) * ease((pos - acc) / pattern.secs[i]);
                            break;
                        }
                        acc += pattern.secs[i];
                        from = pattern.to[i];
                    }
                    int phaseIndex = (int) (el / cyc) * 100 + ph;
                    if (phaseIndex != lastPhase) {
                        lastPhase = phaseIndex;
                        phaseSecs = pattern.secs[ph];
                        if (listener != null) listener.phase(pattern.labels[ph], totalSecs - (int) el);
                    }
                    int sec = totalSecs - (int) el;
                    if (sec != lastSec) {
                        lastSec = sec;
                        if (listener != null) listener.tick(sec);
                    }
                }
                shown = target;
            } else {
                float idle = 0.12f + 0.06f * (float) Math.sin((SystemClock.uptimeMillis() % 6000) / 6000f * Math.PI * 2);
                shown += (idle - shown) * 0.08f;
            }
            float r = min + (max - min) * shown;
            c.drawCircle(cx, cy, max, guide);
            c.drawCircle(cx, cy, min, guide);
            glow.setShader(new RadialGradient(cx, cy, r * 1.6f,
                    new int[]{Ring.alpha(Glass.ACCENT, 0x55), Ring.alpha(Glass.ACCENT, 0)}, null, Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, r * 1.6f, glow);
            core.setShader(new RadialGradient(cx, cy - r * 0.3f, r * 1.2f,
                    new int[]{Ring.alpha(Glass.ACCENT, 0xCC), Ring.alpha(Glass.ORB2, 0x88)}, null, Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, r, core);
            rim.setColor(Ring.alpha(Pal.TEXT, 0x55));
            c.drawCircle(cx, cy, r, rim);
            if (isAttachedToWindow()) postInvalidateOnAnimation();
        }
    }
}
