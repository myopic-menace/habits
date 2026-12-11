package app.personal.habits;

/* loaded from: classes.dex */
final class Breathe {
    static final java.lang.String[] NAMES = {"Calm", "Box", "4-7-8", "Sigh", "Custom"};
    static final int[][] DEFAULTS = {new int[]{4, 0, 6, 0}, new int[]{4, 4, 4, 4}, new int[]{4, 7, 8, 0}, new int[]{0, 0, 0, 0}, new int[]{5, 0, 5, 0}};
    static final java.lang.String[] NOTES = {"Best for slowing your heart rate. Aim for about 6 breaths a minute.", "Steady and focusing.", "Good before sleep.", "Two breaths in through the nose, one long sigh out. A fast reset.", "Your own rhythm."};
    static final app.personal.habits.Breathe.Pattern SIGH = new app.personal.habits.Breathe.Pattern("Sigh", NOTES[3], new java.lang.String[]{"Breathe in", "A little more", "Long sigh out"}, new float[]{2.5f, 1.2f, 6.5f}, new float[]{0.75f, 1.0f, 0.0f});

    private Breathe() {
    }

    static final class Pattern {
        final java.lang.String blurb;
        final java.lang.String[] labels;
        final java.lang.String name;
        final float[] secs;
        final float[] to;

        Pattern(java.lang.String str, java.lang.String str2, java.lang.String[] strArr, float[] fArr, float[] fArr2) {
            this.name = str;
            this.blurb = str2;
            this.labels = strArr;
            this.secs = fArr;
            this.to = fArr2;
        }

        float cycle() {
            float f = 0.0f;
            for (float f2 : this.secs) {
                f += f2;
            }
            return f;
        }
    }

    static int[] timing(android.content.Context context, int i) {
        int[] iArr = (int[]) DEFAULTS[i].clone();
        java.lang.String string = app.personal.habits.Store.prefs(context).getString("breathT" + i, null);
        if (string != null) {
            java.lang.String[] split = string.split(",");
            for (int i2 = 0; i2 < 4 && i2 < split.length; i2++) {
                try {
                    iArr[i2] = java.lang.Integer.parseInt(split[i2].trim());
                } catch (java.lang.NumberFormatException e) {
                }
            }
        }
        return iArr;
    }

    static void saveTiming(android.content.Context context, int i, int[] iArr) {
        app.personal.habits.Store.prefs(context).edit().putString("breathT" + i, iArr[0] + "," + iArr[1] + "," + iArr[2] + "," + iArr[3]).apply();
    }

    static app.personal.habits.Breathe.Pattern make(int i, int[] iArr) {
        if (i == 3) {
            return SIGH;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        java.util.ArrayList arrayList3 = new java.util.ArrayList();
        arrayList.add("Breathe in");
        arrayList2.add(java.lang.Float.valueOf(java.lang.Math.max(1, iArr[0])));
        arrayList3.add(java.lang.Float.valueOf(1.0f));
        if (iArr[1] > 0) {
            arrayList.add("Hold");
            arrayList2.add(java.lang.Float.valueOf(iArr[1]));
            arrayList3.add(java.lang.Float.valueOf(1.0f));
        }
        arrayList.add("Breathe out");
        arrayList2.add(java.lang.Float.valueOf(java.lang.Math.max(1, iArr[2])));
        arrayList3.add(java.lang.Float.valueOf(0.0f));
        if (iArr[3] > 0) {
            arrayList.add("Hold");
            arrayList2.add(java.lang.Float.valueOf(iArr[3]));
            arrayList3.add(java.lang.Float.valueOf(0.0f));
        }
        float[] fArr = new float[arrayList2.size()];
        float[] fArr2 = new float[arrayList3.size()];
        for (int i2 = 0; i2 < fArr.length; i2++) {
            fArr[i2] = ((java.lang.Float) arrayList2.get(i2)).floatValue();
            fArr2[i2] = ((java.lang.Float) arrayList3.get(i2)).floatValue();
        }
        return new app.personal.habits.Breathe.Pattern(NAMES[i], describe(iArr), (java.lang.String[]) arrayList.toArray(new java.lang.String[0]), fArr, fArr2);
    }

    static java.lang.String describe(int[] iArr) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder("In " + iArr[0]);
        if (iArr[1] > 0) {
            sb.append(" · hold ").append(iArr[1]);
        }
        sb.append(" · out ").append(iArr[2]);
        if (iArr[3] > 0) {
            sb.append(" · hold ").append(iArr[3]);
        }
        return sb.toString();
    }

    static java.lang.String perMinute(int[] iArr) {
        return java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Float.valueOf(60.0f / java.lang.Math.max(1, ((iArr[0] + iArr[1]) + iArr[2]) + iArr[3]))).replace(".0", "") + " breaths a minute";
    }

    static app.personal.habits.Habit breathHabit(app.personal.habits.Store.Data data) {
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (next.breath && next.kind == 2) {
                return next;
            }
        }
        return null;
    }

    static void show(final app.personal.habits.MainActivity mainActivity, java.lang.String str) {
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.Habit habit = str != null ? view.habit(str) : breathHabit(view);
        final java.lang.String str2 = habit == null ? null : habit.id;
        final java.lang.String str3 = habit == null ? null : habit.name;
        final android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(mainActivity);
        final int[] iArr = new int[1];
        iArr[0] = habit != null ? java.lang.Math.min(habit.pattern, NAMES.length - 1) : prefs.getInt("breathStyle", 0);
        final int[] iArr2 = {prefs.getInt("breathMins", 3)};
        final int[][] iArr3 = {timing(mainActivity, iArr[0])};
        final android.app.Dialog dialog = new android.app.Dialog(mainActivity, app.personal.habits.Glass.appTheme());
        android.view.Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(app.personal.habits.Glass.background());
            window.addFlags(128);
            window.setStatusBarColor(0);
            window.setNavigationBarColor(0);
            window.setDecorFitsSystemWindows(false);
        }
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setGravity(1);
        vbox.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() { // from class: app.personal.habits.Breathe.1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public android.view.WindowInsets onApplyWindowInsets(android.view.View view2, android.view.WindowInsets windowInsets) {
                android.graphics.Insets insets = windowInsets.getInsets(android.view.WindowInsets.Type.systemBars());
                view2.setPadding(insets.left + app.personal.habits.U.dp(app.personal.habits.MainActivity.this, 12.0f), insets.top + app.personal.habits.U.dp(app.personal.habits.MainActivity.this, 8.0f), insets.right + app.personal.habits.U.dp(app.personal.habits.MainActivity.this, 12.0f), insets.bottom + app.personal.habits.U.dp(app.personal.habits.MainActivity.this, 28.0f));
                return android.view.WindowInsets.CONSUMED;
            }
        });
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        final android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "device-mobile-vibration", -4273445, 40, false);
        hbox.addView(iconButton);
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, "BREATHE" + (str3 != null ? " · " + str3.toUpperCase() : ""), 11.5f, app.personal.habits.Glass.ACCENT, true);
        text.setLetterSpacing(0.1f);
        text.setGravity(17);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        android.widget.ImageView iconButton2 = app.personal.habits.U.iconButton(mainActivity, "x", -4273445, 40, false);
        hbox.addView(iconButton2);
        vbox.addView(hbox, app.personal.habits.U.lp(-1, -2));
        final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.Breathe.2
            @Override // java.lang.Runnable
            public void run() {
                java.lang.String str4;
                int strength = app.personal.habits.Buzz.strength(app.personal.habits.MainActivity.this);
                iconButton.setColorFilter(strength == 2 ? app.personal.habits.Glass.ACCENT : -4273445);
                iconButton.setAlpha(strength == 0 ? 0.4f : 1.0f);
                android.widget.ImageView imageView = iconButton;
                java.lang.StringBuilder append = new java.lang.StringBuilder().append("Vibration: ");
                if (strength == 2) {
                    str4 = "strong";
                } else {
                    str4 = strength == 1 ? "light" : "off";
                }
                imageView.setContentDescription(append.append(str4).toString());
            }
        };
        runnable.run();
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.3
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Breathe.vibrationPicker(app.personal.habits.MainActivity.this, runnable);
            }
        });
        final android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
        final android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(mainActivity);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(hbox2);
        vbox.addView(horizontalScrollView, app.personal.habits.U.margins(-2, -2, 0, app.personal.habits.U.dp(mainActivity, 14.0f), 0, 0));
        final android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "", 13.5f, -4273445, false);
        text2.setGravity(17);
        text2.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 10.0f));
        vbox.addView(text2, app.personal.habits.U.lp(-1, -2));
        final app.personal.habits.Breathe.Orb orb = new app.personal.habits.Breathe.Orb(mainActivity);
        vbox.addView(orb, new android.widget.LinearLayout.LayoutParams(-1, 0, 1.0f));
        final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "Ready when you are", 26.0f, app.personal.habits.Pal.TEXT, false);
        text3.setTypeface(app.personal.habits.U.light());
        text3.setGravity(17);
        vbox.addView(text3, app.personal.habits.U.lp(-1, -2));
        final android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, "", 13.0f, -4273445, false);
        text4.setGravity(17);
        text4.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, app.personal.habits.U.dp(mainActivity, 18.0f));
        vbox.addView(text4, app.personal.habits.U.lp(-1, -2));
        final android.widget.TextView text5 = app.personal.habits.U.text(mainActivity, "Start", 16.0f, app.personal.habits.Pal.INK, true);
        text5.setGravity(17);
        text5.setBackground(app.personal.habits.Glass.aurora(mainActivity, 26.0f));
        vbox.addView(text5, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 200.0f), app.personal.habits.U.dp(mainActivity, 52.0f)));
        final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
        runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.Breathe.4
            @Override // java.lang.Runnable
            public void run() {
                hbox2.removeAllViews();
                final int i = 0;
                while (i < app.personal.habits.Breathe.NAMES.length) {
                    android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, app.personal.habits.Breathe.NAMES[i], iArr[0] == i, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (!orb.running) {
                                iArr[0] = i;
                                iArr3[0] = app.personal.habits.Breathe.timing(mainActivity, i);
                                prefs.edit().putInt("breathStyle", i).apply();
                                runnableArr[0].run();
                            }
                        }
                    });
                    hbox2.addView(chip, app.personal.habits.U.margins(-2, -2, app.personal.habits.U.dp(mainActivity, 3.0f), 0, app.personal.habits.U.dp(mainActivity, 3.0f), 0));
                    i++;
                }
                java.lang.String describe = iArr[0] == 3 ? "2 breaths in, 1 long sigh out" : app.personal.habits.Breathe.describe(iArr3[0]);
                text2.setText(describe + "  ·  " + iArr2[0] + " min   \ue00e");
                text2.setContentDescription(describe + ", " + iArr2[0] + " minutes. Tap to adjust.");
                horizontalScrollView.setAlpha(orb.running ? 0.35f : 1.0f);
                text2.setAlpha(orb.running ? 0.35f : 1.0f);
            }
        };
        runnableArr[0].run();
        app.personal.habits.U.tap(text2, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.5
            @Override // java.lang.Runnable
            public void run() {
                if (!app.personal.habits.Breathe.Orb.this.running) {
                    app.personal.habits.Breathe.adjust(mainActivity, iArr[0], iArr3[0], iArr2, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            iArr3[0] = app.personal.habits.Breathe.timing(mainActivity, iArr[0]);
                            runnableArr[0].run();
                        }
                    });
                }
            }
        });
        orb.listener = new app.personal.habits.Breathe.Orb.Listener() { // from class: app.personal.habits.Breathe.6
            @Override // app.personal.habits.Breathe.Orb.Listener
            public void phase(java.lang.String str4, int i) {
                text3.setText(str4);
                app.personal.habits.Buzz.phase(mainActivity, app.personal.habits.Buzz.kindOf(str4), orb.phaseSecs);
            }

            @Override // app.personal.habits.Breathe.Orb.Listener
            public void tick(int i) {
                text4.setText((i / 60) + ":" + java.lang.String.format(java.util.Locale.US, "%02d", java.lang.Integer.valueOf(i % 60)) + " left");
            }

            @Override // app.personal.habits.Breathe.Orb.Listener
            public void done(float f) {
                app.personal.habits.Buzz.phase(mainActivity, 3);
                text3.setText("Nice. Notice how you feel.");
                text4.setText(str2 != null ? "Logged " + app.personal.habits.Habit.minutes(f) + " to " + str3 : "");
                text5.setText("Again");
                runnableArr[0].run();
                if (str2 != null) {
                    app.personal.habits.Actions.addHabitValue(mainActivity, str2, app.personal.habits.Clock.today(), f);
                    mainActivity.changed();
                }
            }
        };
        final java.lang.String str4 = str2;
        final java.lang.String str5 = str3;
        app.personal.habits.U.tap(text5, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.7
            @Override // java.lang.Runnable
            public void run() {
                if (app.personal.habits.Breathe.Orb.this.running) {
                    float stop = app.personal.habits.Breathe.Orb.this.stop();
                    text3.setText("Stopped");
                    text5.setText("Start");
                    text4.setText("");
                    runnableArr[0].run();
                    if (str4 != null && stop >= 0.5f) {
                        app.personal.habits.Actions.addHabitValue(mainActivity, str4, app.personal.habits.Clock.today(), java.lang.Math.round(stop * 2.0f) / 2.0f);
                        mainActivity.changed();
                        text4.setText("Logged " + app.personal.habits.Habit.minutes(stop) + " to " + str5);
                        return;
                    }
                    return;
                }
                app.personal.habits.Breathe.Orb.this.start(app.personal.habits.Breathe.make(iArr[0], iArr3[0]), iArr2[0] * 60);
                text5.setText("Stop");
                runnableArr[0].run();
            }
        });
        final java.lang.String str6 = str2;
        app.personal.habits.U.tap(iconButton2, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.8
            @Override // java.lang.Runnable
            public void run() {
                if (app.personal.habits.Breathe.Orb.this.running) {
                    float stop = app.personal.habits.Breathe.Orb.this.stop();
                    if (str6 != null && stop >= 0.5f) {
                        app.personal.habits.Actions.addHabitValue(mainActivity, str6, app.personal.habits.Clock.today(), java.lang.Math.round(stop * 2.0f) / 2.0f);
                        mainActivity.changed();
                    }
                }
                dialog.dismiss();
            }
        });
        dialog.setContentView(vbox);
        dialog.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() { // from class: app.personal.habits.Breathe.9
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(android.content.DialogInterface dialogInterface) {
                app.personal.habits.Breathe.Orb.this.running = false;
            }
        });
        dialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void adjust(final app.personal.habits.MainActivity mainActivity, final int i, int[] iArr, final int[] iArr2, final java.lang.Runnable runnable) {
        final int[] iArr3 = (int[]) iArr.clone();
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
        final android.widget.TextView text = app.personal.habits.U.text(mainActivity, "", 13.0f, -4273445, false);
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, NOTES[i], 13.0f, -4273445, false);
        text2.setLineSpacing(0.0f, 1.12f);
        vbox.addView(text2);
        if (i != 3) {
            java.lang.String[] strArr = {"Breathe in", "Hold", "Breathe out", "Hold after"};
            int[] iArr4 = {1, 0, 1, 0};
            int i2 = 0;
            while (true) {
                final int i3 = i2;
                if (i3 >= 4) {
                    break;
                }
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
                hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
                hbox.addView(app.personal.habits.U.text(mainActivity, strArr[i3], 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
                hbox.addView(app.personal.habits.U.stepper(mainActivity, mainActivity.th, iArr3[i3], iArr4[i3], 15, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.Breathe.10
                    @Override // app.personal.habits.U.IntCb
                    public void set(int i4) {
                        iArr3[i3] = i4;
                        text.setText("Seconds each. " + app.personal.habits.Breathe.perMinute(iArr3) + ".");
                    }
                }));
                vbox.addView(hbox);
                i2 = i3 + 1;
            }
            text.setText("Seconds each. " + perMinute(iArr3) + ".");
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text);
        }
        final int[] iArr5 = {iArr2[0]};
        android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
        hbox2.setPadding(0, app.personal.habits.U.dp(mainActivity, 14.0f), 0, 0);
        hbox2.addView(app.personal.habits.U.text(mainActivity, "Minutes", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
        hbox2.addView(app.personal.habits.U.stepper(mainActivity, mainActivity.th, iArr5[0], 1, 30, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.Breathe.11
            @Override // app.personal.habits.U.IntCb
            public void set(int i4) {
                iArr5[0] = i4;
            }
        }));
        vbox.addView(hbox2);
        android.app.AlertDialog.Builder negativeButton = app.personal.habits.U.dialog(mainActivity).setTitle(NAMES[i]).setView(vbox).setPositiveButton("Done", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Breathe.12
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i4) {
                if (i != 3) {
                    app.personal.habits.Breathe.saveTiming(mainActivity, i, iArr3);
                }
                iArr2[0] = iArr5[0];
                app.personal.habits.Store.prefs(mainActivity).edit().putInt("breathMins", iArr5[0]).apply();
                runnable.run();
            }
        }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null);
        if (i < 3 && !java.util.Arrays.equals(iArr, DEFAULTS[i])) {
            negativeButton.setNeutralButton("Reset", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Breathe.13
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(android.content.DialogInterface dialogInterface, int i4) {
                    app.personal.habits.Breathe.saveTiming(app.personal.habits.MainActivity.this, i, (int[]) app.personal.habits.Breathe.DEFAULTS[i].clone());
                    runnable.run();
                }
            });
        }
        negativeButton.show();
    }

    static void vibrationPicker(final app.personal.habits.MainActivity mainActivity, final java.lang.Runnable runnable) {
        final int[] iArr = {app.personal.habits.Buzz.strength(mainActivity)};
        final int[] iArr2 = {app.personal.habits.Buzz.style(mainActivity)};
        final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
        final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
        runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.Breathe.14
            @Override // java.lang.Runnable
            public void run() {
                vbox.removeAllViews();
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
                java.lang.String[] strArr = {"Off", "Light", "Strong"};
                final int i = 2;
                while (i >= 0) {
                    android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, strArr[i], iArr[0] == i, app.personal.habits.Glass.ACCENT);
                    chip.setGravity(17);
                    app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.14.1
                        @Override // java.lang.Runnable
                        public void run() {
                            iArr[0] = i;
                            if (i > 0) {
                                app.personal.habits.Buzz.play(mainActivity, iArr2[0], 0, i, 4.0f);
                            }
                            runnableArr[0].run();
                        }
                    });
                    android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
                    if (i < 2) {
                        weight.leftMargin = app.personal.habits.U.dp(mainActivity, 8.0f);
                    }
                    hbox.addView(chip, weight);
                    i--;
                }
                vbox.addView(hbox);
                if (iArr[0] != 0) {
                    android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Pick a style, then feel each phase.", 13.0f, -4273445, false);
                    text.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f));
                    vbox.addView(text);
                    int i2 = 0;
                    while (true) {
                        final int i3 = i2;
                        if (i3 < app.personal.habits.BuzzPattern.NAMES.length) {
                            boolean z = iArr2[0] == i3;
                            android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
                            vbox2.setBackground(z ? app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Glass.ACCENT, 18.0f) : app.personal.habits.Glass.card(mainActivity, 18.0f));
                            vbox2.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 10.0f));
                            vbox2.addView(app.personal.habits.U.text(mainActivity, (z ? "\ue00b  " : "") + app.personal.habits.BuzzPattern.NAMES[i3], 15.0f, z ? app.personal.habits.U.lighten(app.personal.habits.Glass.ACCENT) : app.personal.habits.Pal.TEXT, true));
                            android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, app.personal.habits.BuzzPattern.NOTES[i3], 12.5f, -4273445, false);
                            text2.setLineSpacing(0.0f, 1.1f);
                            text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 2.0f), 0, app.personal.habits.U.dp(mainActivity, 6.0f));
                            vbox2.addView(text2);
                            android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
                            java.lang.String[] strArr2 = {"In", "Hold", "Out"};
                            int[] iArr3 = {0, 1, 2};
                            for (int i4 = 0; i4 < 3; i4++) {
                                final int i5 = iArr3[i4];
                                android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, mainActivity.th, "Feel " + strArr2[i4].toLowerCase(), false, app.personal.habits.Glass.ACCENT);
                                chip2.setGravity(17);
                                app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.14.2
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        iArr2[0] = i3;
                                        app.personal.habits.Buzz.play(mainActivity, i3, i5, iArr[0], 4.0f);
                                        runnableArr[0].run();
                                    }
                                });
                                android.widget.LinearLayout.LayoutParams weight2 = app.personal.habits.U.weight(1.0f);
                                if (i4 > 0) {
                                    weight2.leftMargin = app.personal.habits.U.dp(mainActivity, 6.0f);
                                }
                                hbox2.addView(chip2, weight2);
                            }
                            vbox2.addView(hbox2);
                            app.personal.habits.U.tap(vbox2, new java.lang.Runnable() { // from class: app.personal.habits.Breathe.14.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    iArr2[0] = i3;
                                    runnableArr[0].run();
                                }
                            });
                            vbox.addView(vbox2, app.personal.habits.U.margins(-1, -2, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0));
                            i2 = i3 + 1;
                        } else {
                            return;
                        }
                    }
                }
            }
        };
        runnableArr[0].run();
        android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
        scrollView.addView(vbox);
        android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle("Vibration").setView(scrollView).setPositiveButton("Done", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Breathe.15
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i) {
                app.personal.habits.Buzz.setStrength(app.personal.habits.MainActivity.this, iArr[0]);
                app.personal.habits.Buzz.setStyle(app.personal.habits.MainActivity.this, iArr2[0]);
                runnable.run();
            }
        }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
        app.personal.habits.U.glassDialog(mainActivity, create);
        create.show();
    }

    static final class Orb extends android.view.View {
        private final android.graphics.Paint core;
        private final android.graphics.Paint glow;
        private final android.graphics.Paint guide;
        private int lastPhase;
        private int lastSec;
        app.personal.habits.Breathe.Orb.Listener listener;
        private app.personal.habits.Breathe.Pattern pattern;
        float phaseSecs;
        private final android.graphics.Paint rim;
        boolean running;
        private float shown;
        private long startMs;
        private int totalSecs;

        interface Listener {
            void done(float f);

            void phase(java.lang.String str, int i);

            void tick(int i);
        }

        Orb(android.content.Context context) {
            super(context);
            this.lastPhase = -1;
            this.lastSec = -1;
            this.phaseSecs = 4.0f;
            this.shown = 0.15f;
            this.glow = new android.graphics.Paint(1);
            this.core = new android.graphics.Paint(1);
            this.rim = new android.graphics.Paint(1);
            this.guide = new android.graphics.Paint(1);
            this.rim.setStyle(android.graphics.Paint.Style.STROKE);
            this.rim.setStrokeWidth(app.personal.habits.U.dp(context, 1.5f));
            this.guide.setStyle(android.graphics.Paint.Style.STROKE);
            this.guide.setStrokeWidth(app.personal.habits.U.dp(context, 1.0f));
            this.guide.setColor(785641463);
        }

        void start(app.personal.habits.Breathe.Pattern pattern, int i) {
            this.pattern = pattern;
            this.totalSecs = i;
            this.startMs = android.os.SystemClock.uptimeMillis();
            this.lastPhase = -1;
            this.lastSec = -1;
            this.running = true;
            postInvalidateOnAnimation();
        }

        float stop() {
            this.running = false;
            float uptimeMillis = (android.os.SystemClock.uptimeMillis() - this.startMs) / 60000.0f;
            invalidate();
            return uptimeMillis;
        }

        private static float ease(float f) {
            return (float) (0.5d - (java.lang.Math.cos(3.141592653589793d * java.lang.Math.max(0.0f, java.lang.Math.min(1.0f, f))) * 0.5d));
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            float f;
            float width = getWidth();
            float height = getHeight();
            float f2 = width / 2.0f;
            float f3 = height / 2.0f;
            float min = java.lang.Math.min(width, height) * 0.42f;
            float f4 = min * 0.38f;
            if (this.running && this.pattern != null) {
                float uptimeMillis = (android.os.SystemClock.uptimeMillis() - this.startMs) / 1000.0f;
                if (uptimeMillis >= this.totalSecs) {
                    this.running = false;
                    if (this.listener != null) {
                        this.listener.done(this.totalSecs / 60.0f);
                    }
                    f = 0.0f;
                } else {
                    float cycle = this.pattern.cycle();
                    float f5 = uptimeMillis % cycle;
                    float f6 = 0.0f;
                    float f7 = this.pattern.to[this.pattern.to.length - 1];
                    int i = 0;
                    while (true) {
                        if (i >= this.pattern.secs.length) {
                            i = 0;
                            f = 0.0f;
                            break;
                        } else if (f5 < this.pattern.secs[i] + f6) {
                            f = f7 + (ease((f5 - f6) / this.pattern.secs[i]) * (this.pattern.to[i] - f7));
                            break;
                        } else {
                            f6 += this.pattern.secs[i];
                            f7 = this.pattern.to[i];
                            i++;
                        }
                    }
                    int i2 = (((int) (uptimeMillis / cycle)) * 100) + i;
                    if (i2 != this.lastPhase) {
                        this.lastPhase = i2;
                        this.phaseSecs = this.pattern.secs[i];
                        if (this.listener != null) {
                            this.listener.phase(this.pattern.labels[i], this.totalSecs - ((int) uptimeMillis));
                        }
                    }
                    int i3 = this.totalSecs - ((int) uptimeMillis);
                    if (i3 != this.lastSec) {
                        this.lastSec = i3;
                        if (this.listener != null) {
                            this.listener.tick(i3);
                        }
                    }
                }
                this.shown = f;
            } else {
                this.shown = ((((((float) java.lang.Math.sin((((android.os.SystemClock.uptimeMillis() % 6000) / 6000.0f) * 3.141592653589793d) * 2.0d)) * 0.06f) + 0.12f) - this.shown) * 0.08f) + this.shown;
            }
            float f8 = f4 + ((min - f4) * this.shown);
            canvas.drawCircle(f2, f3, min, this.guide);
            canvas.drawCircle(f2, f3, f4, this.guide);
            this.glow.setShader(new android.graphics.RadialGradient(f2, f3, 1.6f * f8, new int[]{app.personal.habits.Ring.alpha(app.personal.habits.Glass.ACCENT, 85), app.personal.habits.Ring.alpha(app.personal.habits.Glass.ACCENT, 0)}, (float[]) null, android.graphics.Shader.TileMode.CLAMP));
            canvas.drawCircle(f2, f3, 1.6f * f8, this.glow);
            this.core.setShader(new android.graphics.RadialGradient(f2, f3 - (0.3f * f8), f8 * 1.2f, new int[]{app.personal.habits.Ring.alpha(app.personal.habits.Glass.ACCENT, 204), app.personal.habits.Ring.alpha(app.personal.habits.Glass.ORB2, 136)}, (float[]) null, android.graphics.Shader.TileMode.CLAMP));
            canvas.drawCircle(f2, f3, f8, this.core);
            this.rim.setColor(app.personal.habits.Ring.alpha(app.personal.habits.Pal.TEXT, 85));
            canvas.drawCircle(f2, f3, f8, this.rim);
            if (isAttachedToWindow()) {
                postInvalidateOnAnimation();
            }
        }
    }
}
