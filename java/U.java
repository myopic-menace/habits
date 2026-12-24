package app.personal.habits;

/**
 * Small view helpers every screen uses. Rewritten from the recovered code for Duskfall 2.1: Jost on every text,
 * wide-capital mint titles, pill buttons. Method names and shapes are the ones the screens in smali/ call.
 */
final class U {
    static final int MATCH = -1;
    static final int WRAP = -2;
    /** The faint fill of a chip, a field or a round button. */
    static final int CHIP = 0x14FFFFFF;

    /** A space a line never breaks at, so "5:00 PM" and "Sat, Dec 26" stay in one piece. */
    static final char NB = '\u00a0';

    interface IntCb {
        void set(int i);
    }

    static final class Theme {
        final boolean night = true;
        final int bg = 0xFF04091A;
        final int card = Dusk.SOLID;
        final int text = Pal.TEXT;
        final int sub = Dusk.ON_GLASS;
        final int accent = Glass.ACCENT;
        final int onAccent = Pal.INK;
        final int outline = Dusk.OUTLINE;
        final int danger = Pal.ROSE;
        final int good = Pal.TEAL;

        Theme(android.content.Context context) {
        }
    }

    private U() {
    }

    static int dp(android.content.Context context, float f) {
        return (int) ((context.getResources().getDisplayMetrics().density * f) + 0.5f);
    }

    static android.graphics.Typeface medium() {
        return Dusk.jost(500);
    }

    static android.graphics.Typeface light() {
        return Dusk.jost(300);
    }

    static android.widget.TextView text(android.content.Context context, java.lang.CharSequence charSequence, float f, int i, boolean z) {
        Glyph.Text text = new Glyph.Text(context);
        text.setText(charSequence);
        text.setTextSize(f);
        text.setTextColor(i);
        text.setTypeface(z ? medium() : Dusk.jost(400));
        return text;
    }

    static android.graphics.drawable.GradientDrawable round(int i, float f) {
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        if (i == Glass.ACCENT) {
            // A filled button in the accent is the main button: the aurora blend.
            gradientDrawable.setOrientation(android.graphics.drawable.GradientDrawable.Orientation.LEFT_RIGHT);
            gradientDrawable.setColors(Dusk.AURORA, Dusk.AURORA_AT);
        } else {
            gradientDrawable.setColor(i);
        }
        gradientDrawable.setCornerRadius(f);
        return gradientDrawable;
    }

    static android.graphics.drawable.GradientDrawable oval(int i) {
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(i);
        return gradientDrawable;
    }

    static android.widget.LinearLayout hbox(android.content.Context context) {
        android.widget.LinearLayout linearLayout = new Row(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        return linearLayout;
    }

    /**
     * A row. A row of nothing but chips and words that is too wide for the screen goes on to a second line,
     * so no choice is cut in half at the side or squeezed until its words stack.
     */
    static final class Row extends android.widget.LinearLayout {
        private static final int GAP = 8;
        private boolean wrapped;

        Row(android.content.Context context) { super(context); }

        private boolean chips() {
            int n = 0;
            boolean chip = false;
            for (int i = 0; i < getChildCount(); i++) {
                android.view.View v = getChildAt(i);
                if (v.getVisibility() == GONE) continue;
                if (!(v instanceof android.widget.TextView) || v instanceof android.widget.EditText || ((LayoutParams) v.getLayoutParams()).weight > 0) return false;
                chip |= v.getBackground() instanceof Glass.Panel;
                n++;
            }
            return chip && n > 1;
        }

        @Override protected void onMeasure(int ws, int hs) {
            wrapped = false;
            if (android.view.View.MeasureSpec.getMode(ws) != android.view.View.MeasureSpec.UNSPECIFIED && chips()) {
                int room = android.view.View.MeasureSpec.getSize(ws) - getPaddingLeft() - getPaddingRight(), need = 0, last = 0;
                for (int i = 0; i < getChildCount(); i++) {
                    android.view.View v = getChildAt(i);
                    if (v.getVisibility() == GONE) continue;
                    LayoutParams lp = (LayoutParams) v.getLayoutParams();
                    v.measure(android.view.View.MeasureSpec.makeMeasureSpec(room, android.view.View.MeasureSpec.AT_MOST), android.view.View.MeasureSpec.makeMeasureSpec(0, 0));
                    need += lp.leftMargin + v.getMeasuredWidth() + (last = lp.rightMargin);
                }
                if (need - last > room) {
                    wrapped = true;
                    setMeasuredDimension(android.view.View.MeasureSpec.getSize(ws), resolveSize(place(room, false), hs));
                    return;
                }
            }
            super.onMeasure(ws, hs);
        }

        @Override protected void onLayout(boolean changed, int l, int t, int r, int b) {
            if (wrapped) place(r - l - getPaddingLeft() - getPaddingRight(), true);
            else super.onLayout(changed, l, t, r, b);
        }

        /** Puts the children line by line; returns the height they take, padding included. */
        private int place(int room, boolean lay) {
            int gap = dp(getContext(), GAP), y = getPaddingTop(), i = 0, n = getChildCount();
            boolean centred = (getGravity() & 7) == 1, first = true;
            while (i < n) {
                int x = 0, h = 0, from = i;
                for (; i < n; i++) {
                    android.view.View v = getChildAt(i);
                    if (v.getVisibility() == GONE) continue;
                    int w = v.getMeasuredWidth();
                    if (x > 0 && x + gap + w > room) break;
                    x += (x > 0 ? gap : 0) + w;
                    h = Math.max(h, v.getMeasuredHeight());
                }
                if (h == 0) break;
                if (!first) y += gap;
                else { LayoutParams lp = (LayoutParams) getChildAt(from).getLayoutParams(); y += lp.topMargin; }
                first = false;
                if (lay) {
                    int at = getPaddingLeft() + (centred ? (room - x) / 2 : 0);
                    for (int j = from; j < i; j++) {
                        android.view.View v = getChildAt(j);
                        if (v.getVisibility() == GONE) continue;
                        int w = v.getMeasuredWidth(), vh = v.getMeasuredHeight(), top = y + (h - vh) / 2;
                        v.layout(at, top, at + w, top + vh);
                        at += w + gap;
                    }
                }
                y += h;
            }
            return y + getPaddingBottom();
        }
    }

    /** What used to be a sideways scroller for a row of chips. The row now wraps instead, so nothing hides past the edge. */
    static final class ChipRow extends android.widget.HorizontalScrollView {
        ChipRow(android.content.Context context) { super(context); }

        private static int limit(int parentSpec, int padding, int size) {
            return size >= 0 ? android.view.View.MeasureSpec.makeMeasureSpec(size, android.view.View.MeasureSpec.EXACTLY)
                    : android.view.View.MeasureSpec.makeMeasureSpec(Math.max(0, android.view.View.MeasureSpec.getSize(parentSpec) - padding), android.view.View.MeasureSpec.AT_MOST);
        }

        @Override protected void measureChild(android.view.View child, int ws, int hs) {
            child.measure(limit(ws, getPaddingLeft() + getPaddingRight(), child.getLayoutParams().width),
                    getChildMeasureSpec(hs, getPaddingTop() + getPaddingBottom(), child.getLayoutParams().height));
        }

        @Override protected void measureChildWithMargins(android.view.View child, int ws, int wUsed, int hs, int hUsed) {
            measureChild(child, ws, hs);
        }
    }

    static android.widget.LinearLayout vbox(android.content.Context context) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    static android.widget.LinearLayout.LayoutParams lp(int i, int i2) {
        return new android.widget.LinearLayout.LayoutParams(i, i2);
    }

    static android.widget.LinearLayout.LayoutParams weight(float f) {
        return new android.widget.LinearLayout.LayoutParams(0, WRAP, f);
    }

    static android.widget.LinearLayout.LayoutParams margins(int i, int i2, int i3, int i4, int i5, int i6) {
        android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(i, i2);
        layoutParams.setMargins(i3, i4, i5, i6);
        return layoutParams;
    }

    static void tap(android.view.View view, final java.lang.Runnable runnable) {
        view.setOnClickListener(new android.view.View.OnClickListener() { // from class: U.1
            @Override // android.view.View.OnClickListener
            public void onClick(android.view.View view2) {
                runnable.run();
            }
        });
    }

    static void hold(android.view.View view, final java.lang.Runnable runnable) {
        view.setOnLongClickListener(new android.view.View.OnLongClickListener() { // from class: U.2
            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(android.view.View view2) {
                runnable.run();
                return true;
            }
        });
    }

    static java.lang.String time(android.content.Context context, int i) {
        return java.time.LocalTime.of((i / 60) % 24, i % 60).format(java.time.format.DateTimeFormatter.ofPattern(android.text.format.DateFormat.is24HourFormat(context) ? "H:mm" : "h:mm a")).replace(' ', NB);
    }

    static java.lang.String date(java.time.LocalDate localDate, java.time.LocalDate localDate2) {
        if (localDate.equals(localDate2)) {
            return "Today";
        }
        if (localDate.equals(localDate2.plusDays(1L))) {
            return "Tomorrow";
        }
        if (localDate.equals(localDate2.minusDays(1L))) {
            return "Yesterday";
        }
        return localDate.format(java.time.format.DateTimeFormatter.ofPattern(localDate.getYear() == localDate2.getYear() ? "EEE, MMM d" : "EEE, MMM d, yyyy")).replace(' ', NB);
    }

    static java.lang.String short2(java.lang.String str) {
        return str.length() <= 2 ? str : str.substring(0, 2);
    }

    static java.lang.String short1(java.lang.String str) {
        return str.length() <= 1 ? str : str.substring(0, 1);
    }

    static android.widget.TextView chip(android.content.Context context, U.Theme theme, java.lang.String str, boolean z, int i) {
        android.widget.TextView text = text(context, str, 14.0f, z ? i : Pal.TEXT, true);
        text.setGravity(17);
        text.setPadding(dp(context, 14.0f), dp(context, 8.0f), dp(context, 14.0f), dp(context, 8.0f));
        styleChip(context, theme, text, z, i);
        return text;
    }

    static void styleChip(android.content.Context context, U.Theme theme, android.widget.TextView textView, boolean z, int i) {
        textView.setTextColor(z ? lighten(i) : Pal.TEXT);
        textView.setBackground(z ? Glass.selected(context, i, 20.0f) : Glass.pill(context, CHIP, Dusk.OUTLINE, 20.0f));
    }

    static int lighten(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        int i4 = i & 255;
        return ((i2 + (((255 - i2) * 35) / 100)) << 16) | (-16777216) | ((i3 + (((255 - i3) * 35) / 100)) << 8) | (i4 + (((255 - i4) * 35) / 100));
    }

    static android.widget.ImageView iconButton(android.content.Context context, java.lang.String str, int i, int i2, boolean z) {
        android.widget.ImageView imageView = new android.widget.ImageView(context);
        imageView.setImageDrawable(Ico.get(context, str, z ? Pal.INK : i));
        int dp = dp(context, i2 * 0.26f);
        imageView.setPadding(dp, dp, dp, dp);
        imageView.setBackground(z ? Dusk.aurora(context, i2, false) : Glass.pill(context, CHIP, Dusk.OUTLINE, i2));
        imageView.setLayoutParams(lp(dp(context, i2), dp(context, i2)));
        imageView.setContentDescription(describe(str));
        return imageView;
    }

    static java.lang.String describe(java.lang.String str) {
        switch (str) {
            case "x":
                return "Close";
            case "plus":
                return "Add";
            case "minus":
                return "Less";
            case "chevron-left":
                return "Back";
            case "chevron-right":
                return "Next";
            case "dots-vertical":
                return "More options";
            case "pencil":
                return "Edit";
            case "check":
                return "Done";
            case "trash":
                return "Delete";
            case "arrows-shuffle":
                return "Different prompt";
            case "dice-5":
                return "Pick one for me";
            case "history":
                return "History";
            default:
                return str.replace('-', ' ');
        }
    }

    static void collapse(final android.view.View view, final java.lang.Runnable runnable) {
        int height = view.getHeight();
        if (height <= 0) {
            runnable.run();
            return;
        }
        final android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        android.animation.ValueAnimator ofInt = android.animation.ValueAnimator.ofInt(height, 0);
        ofInt.setDuration(170L);
        ofInt.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: U.3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                layoutParams.height = ((java.lang.Integer) valueAnimator.getAnimatedValue()).intValue();
                view.setAlpha(1.0f - valueAnimator.getAnimatedFraction());
                view.requestLayout();
            }
        });
        ofInt.addListener(new android.animation.AnimatorListenerAdapter() { // from class: U.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(android.animation.Animator animator) {
                runnable.run();
            }
        });
        ofInt.start();
    }

    static android.view.View stepper(android.content.Context context, U.Theme theme, int i, final int i2, final int i3, final U.IntCb intCb) {
        android.widget.LinearLayout hbox = hbox(context);
        final int[] iArr = {i};
        final android.widget.TextView text = text(context, java.lang.String.valueOf(i), 17.0f, Pal.TEXT, true);
        text.setGravity(17);
        android.widget.ImageView iconButton = iconButton(context, "minus", Glass.ACCENT, 38, false);
        android.widget.ImageView iconButton2 = iconButton(context, "plus", Glass.ACCENT, 38, false);
        tap(iconButton, new java.lang.Runnable() { // from class: U.5
            @Override // java.lang.Runnable
            public void run() {
                if (iArr[0] > i2) {
                    int[] iArr2 = iArr;
                    iArr2[0] = iArr2[0] + U.MATCH;
                    text.setText(java.lang.String.valueOf(iArr[0]));
                    intCb.set(iArr[0]);
                }
            }
        });
        tap(iconButton2, new java.lang.Runnable() { // from class: U.6
            @Override // java.lang.Runnable
            public void run() {
                if (iArr[0] < i3) {
                    int[] iArr2 = iArr;
                    iArr2[0] = iArr2[0] + 1;
                    text.setText(java.lang.String.valueOf(iArr[0]));
                    intCb.set(iArr[0]);
                }
            }
        });
        hbox.addView(iconButton);
        hbox.addView(text, lp(dp(context, 52.0f), WRAP));
        hbox.addView(iconButton2);
        return hbox;
    }

    static android.widget.TextView label(android.content.Context context, U.Theme theme, java.lang.String str) {
        android.widget.TextView text = text(context, str, 12.5f, Glass.ACCENT, true);
        Dusk.title(text);
        text.setPadding(0, dp(context, 20.0f), 0, dp(context, 10.0f));
        return text;
    }

    static android.view.View header(android.content.Context context, java.lang.String str, java.lang.String str2, java.lang.String str3, int i) {
        android.widget.LinearLayout hbox = hbox(context);
        hbox.setTag(Dusk.HEADER);
        hbox.setPadding(dp(context, 4.0f), dp(context, 6.0f), dp(context, 4.0f), dp(context, 12.0f));
        if (str != null) {
            hbox.addView(Ico.view(context, str, i, 16));
        }
        android.widget.TextView text = text(context, str2, 12.5f, i == Dusk.ON_GLASS ? Glass.ACCENT : i, true);
        Dusk.title(text);
        android.widget.LinearLayout.LayoutParams weight = weight(1.0f);
        weight.leftMargin = str != null ? dp(context, 8.0f) : 0;
        hbox.addView(text, weight);
        if (str3 != null) {
            hbox.addView(text(context, str3, 13.5f, Dusk.ON_GLASS, false));
        }
        return hbox;
    }

    static boolean holds(android.view.View v, Class<?> kind) {
        if (kind.isInstance(v)) return true;
        if (!(v instanceof android.view.ViewGroup)) return false;
        for (int i = 0; i < ((android.view.ViewGroup) v).getChildCount(); i++) if (holds(((android.view.ViewGroup) v).getChildAt(i), kind)) return true;
        return false;
    }

    /** The dialog theme draws the panel with its margin at the sides, the same for every dialog. */
    static void glassDialog(android.content.Context context, android.app.AlertDialog alertDialog) {
    }

    static android.app.AlertDialog.Builder dialog(android.content.Context context) {
        return new android.app.AlertDialog.Builder(context, Glass.dialogTheme()) {
            private boolean typing;

            /** Everything in a dialog can be reached: with larger text or the keyboard up, what doesn't fit scrolls. */
            @Override public android.app.AlertDialog.Builder setView(android.view.View v) {
                typing = holds(v, android.widget.EditText.class);
                if (v instanceof android.widget.ScrollView || holds(v, android.widget.AbsListView.class)) return super.setView(v);
                android.widget.ScrollView s = new android.widget.ScrollView(getContext());
                s.addView(v);
                return super.setView(s);
            }

            @Override public android.app.AlertDialog create() {
                android.app.AlertDialog d = super.create();
                if (typing) d.setCanceledOnTouchOutside(false);      // a stray tap beside it must not throw away what was typed
                final android.app.AlertDialog shown = d;
                d.setOnShowListener(new android.content.DialogInterface.OnShowListener() {
                    @Override public void onShow(android.content.DialogInterface di) {
                        android.view.View m = shown.findViewById(android.R.id.message);     // Android gives it its own letters
                        if (m instanceof android.widget.TextView) ((android.widget.TextView) m).setTypeface(Dusk.jost(400));
                    }
                });
                return d;
            }
        };
    }
}
