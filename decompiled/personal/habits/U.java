package app.personal.habits;

/* loaded from: classes.dex */
final class U {
    static final int MATCH = -1;
    static final int WRAP = -2;

    interface IntCb {
        void set(int i);
    }

    static final class Theme {
        final boolean night = true;
        final int bg = -15986144;
        final int card = -1004920000;
        final int text = app.personal.habits.Pal.TEXT;
        final int sub = -4273445;
        final int accent = app.personal.habits.Glass.ACCENT;
        final int onAccent = app.personal.habits.Pal.INK;
        final int outline = -1723640720;
        final int danger = app.personal.habits.Pal.ROSE;
        final int good = app.personal.habits.Pal.TEAL;

        Theme(android.content.Context context) {
        }
    }

    private U() {
    }

    static int dp(android.content.Context context, float f) {
        return (int) ((context.getResources().getDisplayMetrics().density * f) + 0.5f);
    }

    static android.graphics.Typeface medium() {
        return android.graphics.Typeface.create("sans-serif-medium", 0);
    }

    static android.graphics.Typeface light() {
        return android.graphics.Typeface.create("sans-serif-light", 0);
    }

    static android.widget.TextView text(android.content.Context context, java.lang.CharSequence charSequence, float f, int i, boolean z) {
        app.personal.habits.Glyph.Text text = new app.personal.habits.Glyph.Text(context);
        text.setText(charSequence);
        text.setTextSize(f);
        text.setTextColor(i);
        if (z) {
            text.setTypeface(medium());
        }
        return text;
    }

    static android.graphics.drawable.GradientDrawable round(int i, float f) {
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        gradientDrawable.setColor(i);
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
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        return linearLayout;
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
        view.setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.U.1
            @Override // android.view.View.OnClickListener
            public void onClick(android.view.View view2) {
                runnable.run();
            }
        });
    }

    static void hold(android.view.View view, final java.lang.Runnable runnable) {
        view.setOnLongClickListener(new android.view.View.OnLongClickListener() { // from class: app.personal.habits.U.2
            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(android.view.View view2) {
                runnable.run();
                return true;
            }
        });
    }

    static java.lang.String time(android.content.Context context, int i) {
        return java.time.LocalTime.of((i / 60) % 24, i % 60).format(java.time.format.DateTimeFormatter.ofPattern(android.text.format.DateFormat.is24HourFormat(context) ? "H:mm" : "h:mm a"));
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
        return localDate.format(java.time.format.DateTimeFormatter.ofPattern(localDate.getYear() == localDate2.getYear() ? "EEE, MMM d" : "EEE, MMM d, yyyy"));
    }

    static java.lang.String short2(java.lang.String str) {
        return str.length() <= 2 ? str : str.substring(0, 2);
    }

    static java.lang.String short1(java.lang.String str) {
        return str.length() <= 1 ? str : str.substring(0, 1);
    }

    static android.widget.TextView chip(android.content.Context context, app.personal.habits.U.Theme theme, java.lang.String str, boolean z, int i) {
        android.widget.TextView text = text(context, str, 14.0f, z ? i : app.personal.habits.Pal.TEXT, true);
        text.setGravity(17);
        text.setPadding(dp(context, 14.0f), dp(context, 8.0f), dp(context, 14.0f), dp(context, 8.0f));
        styleChip(context, theme, text, z, i);
        return text;
    }

    static void styleChip(android.content.Context context, app.personal.habits.U.Theme theme, android.widget.TextView textView, boolean z, int i) {
        textView.setTextColor(z ? lighten(i) : app.personal.habits.Pal.TEXT);
        textView.setBackground(z ? app.personal.habits.Glass.selected(context, i, 20.0f) : app.personal.habits.Glass.pill(context, -787540439, 701755383, 20.0f));
    }

    static int lighten(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        int i4 = i & 255;
        return ((i2 + (((255 - i2) * 35) / 100)) << 16) | (-16777216) | ((i3 + (((255 - i3) * 35) / 100)) << 8) | (i4 + (((255 - i4) * 35) / 100));
    }

    static android.widget.ImageView iconButton(android.content.Context context, java.lang.String str, int i, int i2, boolean z) {
        android.widget.ImageView imageView = new android.widget.ImageView(context);
        imageView.setImageDrawable(app.personal.habits.Ico.get(context, str, z ? app.personal.habits.Pal.INK : i));
        int dp = dp(context, i2 * 0.26f);
        imageView.setPadding(dp, dp, dp, dp);
        imageView.setBackground(z ? app.personal.habits.Glass.pill(context, i, 0, i2) : app.personal.habits.Glass.pill(context, -787540439, 701755383, i2));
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
        ofInt.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: app.personal.habits.U.3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                layoutParams.height = ((java.lang.Integer) valueAnimator.getAnimatedValue()).intValue();
                view.setAlpha(1.0f - valueAnimator.getAnimatedFraction());
                view.requestLayout();
            }
        });
        ofInt.addListener(new android.animation.AnimatorListenerAdapter() { // from class: app.personal.habits.U.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(android.animation.Animator animator) {
                runnable.run();
            }
        });
        ofInt.start();
    }

    static android.view.View stepper(android.content.Context context, app.personal.habits.U.Theme theme, int i, final int i2, final int i3, final app.personal.habits.U.IntCb intCb) {
        android.widget.LinearLayout hbox = hbox(context);
        final int[] iArr = {i};
        final android.widget.TextView text = text(context, java.lang.String.valueOf(i), 17.0f, app.personal.habits.Pal.TEXT, true);
        text.setGravity(17);
        android.widget.ImageView iconButton = iconButton(context, "minus", app.personal.habits.Glass.ACCENT, 38, false);
        android.widget.ImageView iconButton2 = iconButton(context, "plus", app.personal.habits.Glass.ACCENT, 38, false);
        tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.U.5
            @Override // java.lang.Runnable
            public void run() {
                if (iArr[0] > i2) {
                    int[] iArr2 = iArr;
                    iArr2[0] = iArr2[0] + app.personal.habits.U.MATCH;
                    text.setText(java.lang.String.valueOf(iArr[0]));
                    intCb.set(iArr[0]);
                }
            }
        });
        tap(iconButton2, new java.lang.Runnable() { // from class: app.personal.habits.U.6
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

    static android.widget.TextView label(android.content.Context context, app.personal.habits.U.Theme theme, java.lang.String str) {
        android.widget.TextView text = text(context, str.toUpperCase(), 11.5f, app.personal.habits.Glass.ACCENT, true);
        text.setLetterSpacing(0.08f);
        text.setPadding(0, dp(context, 18.0f), 0, dp(context, 8.0f));
        return text;
    }

    static android.view.View header(android.content.Context context, java.lang.String str, java.lang.String str2, java.lang.String str3, int i) {
        android.widget.LinearLayout hbox = hbox(context);
        hbox.setPadding(dp(context, 4.0f), dp(context, 14.0f), dp(context, 4.0f), dp(context, 8.0f));
        if (str != null) {
            hbox.addView(app.personal.habits.Ico.view(context, str, i, 16));
        }
        android.widget.TextView text = text(context, str2.toUpperCase(), 11.5f, i, true);
        text.setLetterSpacing(0.08f);
        android.widget.LinearLayout.LayoutParams weight = weight(1.0f);
        weight.leftMargin = str != null ? dp(context, 6.0f) : 0;
        hbox.addView(text, weight);
        if (str3 != null) {
            hbox.addView(text(context, str3, 12.0f, -2695445, false));
        }
        return hbox;
    }

    static void glassDialog(android.content.Context context, android.app.AlertDialog alertDialog) {
        if (alertDialog.getWindow() != null) {
            alertDialog.getWindow().setBackgroundDrawable(app.personal.habits.Glass.panel(context, 26.0f));
        }
    }

    static android.app.AlertDialog.Builder dialog(android.content.Context context) {
        return new android.app.AlertDialog.Builder(context, app.personal.habits.Glass.dialogTheme());
    }
}
