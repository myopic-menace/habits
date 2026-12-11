package app.personal.habits;

/* loaded from: classes.dex */
final class HabitEditor {
    private static final int[] NAG = {0, 5, 10, 15, 30, 60};

    private HabitEditor() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static double parse(android.widget.EditText editText, double d) {
        try {
            double parseDouble = java.lang.Double.parseDouble(editText.getText().toString().trim());
            return parseDouble > 0.0d ? parseDouble : d;
        } catch (java.lang.Exception e) {
            return d;
        }
    }

    private static android.widget.TextView chipRow(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, java.lang.String str, boolean z) {
        android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, str, false, app.personal.habits.Glass.ACCENT);
        linearLayout.addView(chip, app.personal.habits.U.margins(-2, -2, 0, 0, z ? 0 : app.personal.habits.U.dp(mainActivity, 8.0f), 0));
        return chip;
    }

    private static android.widget.HorizontalScrollView scroller(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout) {
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(mainActivity);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    static void show(final app.personal.habits.MainActivity mainActivity, java.lang.String str) {
        java.lang.String str2;
        final app.personal.habits.U.Theme theme = mainActivity.th;
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.Habit habit = str == null ? null : view.habit(str);
        if (str == null || habit != null) {
            final java.time.DayOfWeek dayOfWeek = view.weekStart;
            final java.lang.String[] strArr = new java.lang.String[1];
            strArr[0] = habit == null ? "" : habit.icon;
            final java.lang.String[] strArr2 = new java.lang.String[1];
            strArr2[0] = habit == null ? "" : habit.emoji;
            final int[] iArr = new int[1];
            iArr[0] = habit == null ? app.personal.habits.Store.PALETTE[view.habits.size() % app.personal.habits.Store.PALETTE.length] : habit.color;
            final boolean[] zArr = new boolean[1];
            zArr[0] = habit != null && habit.avoid;
            final int[] iArr2 = new int[1];
            iArr2[0] = habit == null ? 0 : habit.kind;
            final int[] iArr3 = new int[1];
            iArr3[0] = habit == null ? 0 : habit.sched;
            final int[] iArr4 = new int[1];
            iArr4[0] = habit == null ? 127 : habit.dayMask;
            final int[] iArr5 = new int[1];
            iArr5[0] = habit == null ? 3 : habit.perWeek;
            final int[] iArr6 = new int[1];
            iArr6[0] = habit == null ? 1 : habit.perDay;
            final int[] iArr7 = new int[1];
            iArr7[0] = habit == null ? 0 : habit.limit;
            final int[] iArr8 = new int[1];
            iArr8[0] = habit == null ? 0 : habit.tod;
            final int[] iArr9 = new int[1];
            iArr9[0] = habit == null ? 0 : habit.nag;
            final boolean[] zArr2 = new boolean[1];
            zArr2[0] = habit != null && habit.sched == 3;
            final boolean[] zArr3 = new boolean[1];
            zArr3[0] = habit != null && habit.journal;
            final java.lang.String[] strArr3 = new java.lang.String[1];
            strArr3[0] = (habit == null || habit.pack.equals("gratitude") || habit.pack.equals("evening")) ? "reflect" : habit.pack;
            final int[] iArr10 = new int[1];
            iArr10[0] = habit == null ? 3 : habit.lines;
            final boolean[] zArr4 = new boolean[1];
            zArr4[0] = habit != null && habit.gentle;
            final boolean[] zArr5 = new boolean[1];
            zArr5[0] = habit != null && habit.essential;
            final boolean[] zArr6 = new boolean[1];
            zArr6[0] = habit != null && habit.drill;
            final int[] iArr11 = new int[1];
            iArr11[0] = habit == null ? 0 : habit.dice;
            final boolean[] zArr7 = new boolean[1];
            zArr7[0] = habit != null && habit.breath;
            final int[] iArr12 = new int[1];
            iArr12[0] = habit == null ? 0 : habit.pattern;
            final java.util.ArrayList arrayList = new java.util.ArrayList(habit == null ? new java.util.ArrayList<>() : habit.reminders);
            android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            scrollView.addView(vbox);
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            final app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(mainActivity);
            hbox.addView(ringView, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 52.0f), app.personal.habits.U.dp(mainActivity, 52.0f)));
            final android.widget.EditText editText = new android.widget.EditText(mainActivity);
            editText.setHint("Name, e.g. Drink water");
            editText.setSingleLine(true);
            editText.setInputType(16385);
            if (habit != null) {
                editText.setText(habit.name);
            }
            android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
            weight.leftMargin = app.personal.habits.U.dp(mainActivity, 12.0f);
            hbox.addView(editText, weight);
            vbox.addView(hbox);
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Tap the circle to pick an icon", 12.0f, -4273445, false);
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
            vbox.addView(text);
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(iArr[0]);
                    plain.icon = strArr[0];
                    plain.emoji = strArr2[0];
                    java.lang.String trim = editText.getText().toString().trim();
                    plain.letter = trim.isEmpty() ? "+" : trim.substring(0, trim.offsetByCodePoints(0, 1)).toUpperCase();
                    ringView.set(plain);
                }
            };
            runnable.run();
            app.personal.habits.U.tap(ringView, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.2
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.IconPicker.show(app.personal.habits.MainActivity.this, iArr[0], new app.personal.habits.IconPicker.Picked() { // from class: app.personal.habits.HabitEditor.2.1
                        @Override // app.personal.habits.IconPicker.Picked
                        public void on(java.lang.String str3, java.lang.String str4) {
                            strArr[0] = str3;
                            strArr2[0] = str4;
                            runnable.run();
                        }
                    });
                }
            });
            editText.addTextChangedListener(new android.text.TextWatcher() { // from class: app.personal.habits.HabitEditor.3
                @Override // android.text.TextWatcher
                public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void afterTextChanged(android.text.Editable editable) {
                    runnable.run();
                }
            });
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Color"));
            final android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
            final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
            runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.4
                @Override // java.lang.Runnable
                public void run() {
                    hbox2.removeAllViews();
                    for (final int i : app.personal.habits.Store.PALETTE) {
                        android.view.View view2 = new android.view.View(mainActivity);
                        android.graphics.drawable.GradientDrawable oval = app.personal.habits.U.oval(i);
                        if (i == iArr[0]) {
                            oval.setStroke(app.personal.habits.U.dp(mainActivity, 3.0f), app.personal.habits.Pal.TEXT);
                        }
                        view2.setBackground(oval);
                        android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 28.0f));
                        lp.weight = 1.0f;
                        lp.setMargins(app.personal.habits.U.dp(mainActivity, 3.0f), 0, app.personal.habits.U.dp(mainActivity, 3.0f), 0);
                        app.personal.habits.U.tap(view2, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                iArr[0] = i;
                                runnableArr[0].run();
                                runnable.run();
                            }
                        });
                        hbox2.addView(view2, lp);
                    }
                }
            };
            runnableArr[0].run();
            vbox.addView(hbox2);
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Type"));
            android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow = chipRow(mainActivity, hbox3, "Build a habit", false);
            final android.widget.TextView chipRow2 = chipRow(mainActivity, hbox3, "Avoid something", true);
            vbox.addView(scroller(mainActivity, hbox3));
            final android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text2);
            final android.widget.LinearLayout hbox4 = app.personal.habits.U.hbox(mainActivity);
            hbox4.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
            vbox2.addView(app.personal.habits.U.text(mainActivity, "Allowed per day", 15.0f, app.personal.habits.Pal.TEXT, false));
            vbox2.addView(app.personal.habits.U.text(mainActivity, "0 = none. e.g. 2 for “max 2 coffees”", 12.0f, -4273445, false));
            hbox4.addView(vbox2, app.personal.habits.U.weight(1.0f));
            hbox4.addView(app.personal.habits.U.stepper(mainActivity, theme, iArr7[0], 0, 20, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.HabitEditor.5
                @Override // app.personal.habits.U.IntCb
                public void set(int i) {
                    iArr7[0] = i;
                }
            }));
            vbox.addView(hbox4);
            final android.widget.TextView label = app.personal.habits.U.label(mainActivity, theme, "Track");
            vbox.addView(label);
            android.widget.LinearLayout hbox5 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow3 = chipRow(mainActivity, hbox5, "Check-ins", false);
            final android.widget.TextView chipRow4 = chipRow(mainActivity, hbox5, "Amount", false);
            final android.widget.TextView chipRow5 = chipRow(mainActivity, hbox5, "Time", false);
            final android.widget.TextView chipRow6 = chipRow(mainActivity, hbox5, "Journal", true);
            final android.widget.HorizontalScrollView scroller = scroller(mainActivity, hbox5);
            vbox.addView(scroller);
            final android.widget.LinearLayout vbox3 = app.personal.habits.U.vbox(mainActivity);
            vbox3.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
            vbox3.addView(app.personal.habits.U.label(mainActivity, theme, "Prompts"));
            android.widget.LinearLayout hbox6 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView[] textViewArr = new android.widget.TextView[app.personal.habits.Mind.HABIT_PACKS.length];
            int i = 0;
            while (i < app.personal.habits.Mind.HABIT_PACKS.length) {
                textViewArr[i] = chipRow(mainActivity, hbox6, app.personal.habits.Mind.HABIT_PACKS[i].name, i == app.personal.habits.Mind.HABIT_PACKS.length + (-1));
                i++;
            }
            vbox3.addView(scroller(mainActivity, hbox6));
            final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text3.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox3.addView(text3);
            android.widget.LinearLayout hbox7 = app.personal.habits.U.hbox(mainActivity);
            hbox7.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            hbox7.addView(app.personal.habits.U.text(mainActivity, "Lines to fill", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            final android.widget.LinearLayout hbox8 = app.personal.habits.U.hbox(mainActivity);
            hbox7.addView(hbox8);
            vbox3.addView(hbox7);
            vbox.addView(vbox3);
            final java.lang.Runnable runnable2 = new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.6
                @Override // java.lang.Runnable
                public void run() {
                    hbox8.removeAllViews();
                    hbox8.addView(app.personal.habits.U.stepper(mainActivity, theme, iArr10[0], 1, 10, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.HabitEditor.6.1
                        @Override // app.personal.habits.U.IntCb
                        public void set(int i2) {
                            iArr10[0] = i2;
                        }
                    }));
                }
            };
            runnable2.run();
            final android.widget.LinearLayout vbox4 = app.personal.habits.U.vbox(mainActivity);
            vbox4.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            android.widget.LinearLayout hbox9 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow7 = chipRow(mainActivity, hbox9, "", true);
            vbox4.addView(hbox9);
            android.widget.LinearLayout hbox10 = app.personal.habits.U.hbox(mainActivity);
            hbox10.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
            final android.widget.TextView[] textViewArr2 = new android.widget.TextView[app.personal.habits.Breathe.NAMES.length];
            int i2 = 0;
            while (i2 < textViewArr2.length) {
                textViewArr2[i2] = chipRow(mainActivity, hbox10, app.personal.habits.Breathe.NAMES[i2], i2 == textViewArr2.length + (-1));
                i2++;
            }
            final android.widget.HorizontalScrollView scroller2 = scroller(mainActivity, hbox10);
            vbox4.addView(scroller2);
            final android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text4.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox4.addView(text4);
            vbox.addView(vbox4);
            final android.widget.LinearLayout hbox11 = app.personal.habits.U.hbox(mainActivity);
            hbox11.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            android.widget.LinearLayout vbox5 = app.personal.habits.U.vbox(mainActivity);
            vbox5.addView(app.personal.habits.U.text(mainActivity, "Times a day", 15.0f, app.personal.habits.Pal.TEXT, false));
            vbox5.addView(app.personal.habits.U.text(mainActivity, "e.g. 2 for morning and night", 12.0f, -4273445, false));
            hbox11.addView(vbox5, app.personal.habits.U.weight(1.0f));
            hbox11.addView(app.personal.habits.U.stepper(mainActivity, theme, iArr6[0], 1, 99, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.HabitEditor.7
                @Override // app.personal.habits.U.IntCb
                public void set(int i3) {
                    iArr6[0] = i3;
                }
            }));
            vbox.addView(hbox11);
            final android.widget.LinearLayout vbox6 = app.personal.habits.U.vbox(mainActivity);
            vbox6.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            android.widget.LinearLayout hbox12 = app.personal.habits.U.hbox(mainActivity);
            hbox12.addView(app.personal.habits.U.text(mainActivity, "Goal", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            final android.widget.EditText editText2 = new android.widget.EditText(mainActivity);
            editText2.setInputType(8194);
            editText2.setGravity(17);
            hbox12.addView(editText2, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 90.0f), -2));
            final android.widget.EditText editText3 = new android.widget.EditText(mainActivity);
            editText3.setHint("unit");
            editText3.setSingleLine(true);
            editText3.setText(habit != null ? habit.unit : "");
            hbox12.addView(editText3, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 110.0f), -2));
            final android.widget.TextView text5 = app.personal.habits.U.text(mainActivity, "minutes", 15.0f, -4273445, false);
            text5.setPadding(app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0, 0);
            hbox12.addView(text5);
            vbox6.addView(hbox12);
            final android.widget.LinearLayout hbox13 = app.personal.habits.U.hbox(mainActivity);
            hbox13.addView(app.personal.habits.U.text(mainActivity, "Each tap adds", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            final android.widget.EditText editText4 = new android.widget.EditText(mainActivity);
            editText4.setInputType(8194);
            editText4.setGravity(17);
            editText4.setText(app.personal.habits.Habit.num(habit != null ? habit.step : 1.0d));
            hbox13.addView(editText4, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 90.0f), -2));
            vbox6.addView(hbox13);
            android.widget.LinearLayout hbox14 = app.personal.habits.U.hbox(mainActivity);
            hbox14.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
            final android.widget.TextView chipRow8 = chipRow(mainActivity, hbox14, "Per day", false);
            final android.widget.TextView chipRow9 = chipRow(mainActivity, hbox14, "Per week", true);
            vbox6.addView(hbox14);
            vbox.addView(vbox6);
            double d = (habit == null || habit.kind == 0) ? 0.0d : habit.goal;
            editText2.setText(d > 0.0d ? app.personal.habits.Habit.num(d) : "");
            final android.widget.TextView label2 = app.personal.habits.U.label(mainActivity, theme, "Which days");
            vbox.addView(label2);
            android.widget.LinearLayout hbox15 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow10 = chipRow(mainActivity, hbox15, "Every day", false);
            final android.widget.TextView chipRow11 = chipRow(mainActivity, hbox15, "Some days", false);
            final android.widget.TextView chipRow12 = chipRow(mainActivity, hbox15, "× a week", true);
            final android.widget.HorizontalScrollView scroller3 = scroller(mainActivity, hbox15);
            vbox.addView(scroller3);
            final android.widget.LinearLayout hbox16 = app.personal.habits.U.hbox(mainActivity);
            hbox16.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            final android.widget.TextView[] textViewArr3 = new android.widget.TextView[7];
            for (int i3 = 0; i3 < 7; i3++) {
                android.widget.TextView text6 = app.personal.habits.U.text(mainActivity, app.personal.habits.U.short2(app.personal.habits.Habit.dayName(dayOfWeek.plus(i3))), 13.0f, app.personal.habits.Pal.TEXT, true);
                text6.setGravity(17);
                textViewArr3[i3] = text6;
                android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 38.0f));
                lp.weight = 1.0f;
                lp.setMargins(app.personal.habits.U.dp(mainActivity, 2.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f), 0);
                hbox16.addView(text6, lp);
            }
            vbox.addView(hbox16);
            final android.widget.LinearLayout hbox17 = app.personal.habits.U.hbox(mainActivity);
            hbox17.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            hbox17.addView(app.personal.habits.U.text(mainActivity, "Days a week", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            hbox17.addView(app.personal.habits.U.stepper(mainActivity, theme, iArr5[0], 1, 6, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.HabitEditor.8
                @Override // app.personal.habits.U.IntCb
                public void set(int i4) {
                    iArr5[0] = i4;
                }
            }));
            vbox.addView(hbox17);
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Time of day"));
            android.widget.LinearLayout hbox18 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView[] textViewArr4 = new android.widget.TextView[4];
            int[] iArr13 = {0, 1, 2, 3};
            int i4 = 0;
            while (true) {
                int i5 = i4;
                if (i5 >= 4) {
                    break;
                }
                textViewArr4[iArr13[i5]] = chipRow(mainActivity, hbox18, app.personal.habits.Habit.todName(iArr13[i5]), i5 == 3);
                i4 = i5 + 1;
            }
            vbox.addView(scroller(mainActivity, hbox18));
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Be kind to yourself"));
            android.widget.LinearLayout hbox19 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow13 = chipRow(mainActivity, hbox19, "Gentle streak", false);
            final android.widget.TextView chipRow14 = chipRow(mainActivity, hbox19, "Essential on low days", false);
            final android.widget.TextView chipRow15 = chipRow(mainActivity, hbox19, "Pause on drill days", true);
            vbox.addView(scroller(mainActivity, hbox19));
            final android.widget.TextView text7 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text7.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text7);
            final android.widget.TextView label3 = app.personal.habits.U.label(mainActivity, theme, "Reminders");
            vbox.addView(label3);
            final android.widget.LinearLayout vbox7 = app.personal.habits.U.vbox(mainActivity);
            vbox.addView(vbox7);
            final android.widget.TextView text8 = app.personal.habits.U.text(mainActivity, "Keep reminding until it's done", 13.0f, -4273445, false);
            text8.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, app.personal.habits.U.dp(mainActivity, 6.0f));
            vbox.addView(text8);
            android.widget.LinearLayout hbox20 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView[] textViewArr5 = new android.widget.TextView[NAG.length];
            int i6 = 0;
            while (i6 < NAG.length) {
                if (NAG[i6] == 0) {
                    str2 = "Off";
                } else {
                    str2 = NAG[i6] == 60 ? "Every hour" : "Every " + NAG[i6] + "m";
                }
                textViewArr5[i6] = chipRow(mainActivity, hbox20, str2, i6 == NAG.length + (-1));
                i6++;
            }
            final android.widget.HorizontalScrollView scroller4 = scroller(mainActivity, hbox20);
            vbox.addView(scroller4);
            final android.widget.TextView label4 = app.personal.habits.U.label(mainActivity, theme, "Dice roll");
            vbox.addView(label4);
            final android.widget.LinearLayout hbox21 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chipRow16 = chipRow(mainActivity, hbox21, "", true);
            vbox.addView(hbox21);
            final android.widget.TextView text9 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text9.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text9);
            final java.lang.Runnable runnable3 = new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.9
                @Override // java.lang.Runnable
                public void run() {
                    java.lang.String str3;
                    java.lang.String str4;
                    boolean z = zArr[0];
                    int i7 = iArr2[0];
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow, !z, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow2, z, app.personal.habits.Glass.ACCENT);
                    text2.setText(z ? "Counts up on its own every day. Tap it only when you slip." : "Check it off, log an amount, or time it.");
                    hbox4.setVisibility(z ? 0 : 8);
                    label.setVisibility(z ? 8 : 0);
                    scroller.setVisibility(z ? 8 : 0);
                    boolean z2 = zArr3[0] && !z;
                    int i8 = z2 ? 0 : i7;
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow3, i8 == 0 && !z2, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow6, z2, app.personal.habits.Glass.ACCENT);
                    vbox3.setVisibility(z2 ? 0 : 8);
                    for (int i9 = 0; i9 < app.personal.habits.Mind.HABIT_PACKS.length; i9++) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr[i9], app.personal.habits.Mind.HABIT_PACKS[i9].key.equals(strArr3[0]), app.personal.habits.Glass.ACCENT);
                    }
                    text3.setText(app.personal.habits.Mind.pack(strArr3[0]) == app.personal.habits.Mind.REFLECT ? "One open question a day, to think something through." : "Just blank lines, no prompts.");
                    boolean z3 = (i8 != 2 || z || z2) ? false : true;
                    vbox4.setVisibility(z3 ? 0 : 8);
                    chipRow7.setText(zArr7[0] ? "\ue00b  Guided breathing" : "Guided breathing");
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow7, zArr7[0], app.personal.habits.Glass.ACCENT);
                    scroller2.setVisibility(zArr7[0] ? 0 : 8);
                    text4.setVisibility(z3 ? 0 : 8);
                    android.widget.TextView textView = text4;
                    if (zArr7[0]) {
                        str3 = app.personal.habits.Breathe.NOTES[java.lang.Math.min(iArr12[0], app.personal.habits.Breathe.NAMES.length - 1)] + " Tapping the ring opens the breathing screen and logs the minutes.";
                    } else {
                        str3 = "Turn on to do this habit with an animated breathing guide.";
                    }
                    textView.setText(str3);
                    int i10 = 0;
                    while (i10 < textViewArr2.length) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr2[i10], iArr12[0] == i10, app.personal.habits.Glass.ACCENT);
                        i10++;
                    }
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow13, zArr4[0], app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow14, zArr5[0], app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow15, zArr6[0], app.personal.habits.Glass.ACCENT);
                    chipRow13.setVisibility(z ? 8 : 0);
                    text7.setText(((!zArr4[0] || z) ? "" : "Gentle: a missed day pauses the streak; it only resets after 3 misses in a row. ") + (zArr5[0] ? "Essential: stays on Today when you mark a low day. " : "On a low day this pauses without breaking anything. ") + (zArr6[0] ? "Paused on drill days (set them in Settings)." : ""));
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow3, i8 == 0 && !z2, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow4, i8 == 1, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow5, i8 == 2, app.personal.habits.Glass.ACCENT);
                    boolean z4 = (z || i8 == 0 || z2) ? false : true;
                    vbox6.setVisibility(z4 ? 0 : 8);
                    editText3.setVisibility(i8 == 1 ? 0 : 8);
                    text5.setVisibility(i8 == 2 ? 0 : 8);
                    hbox13.setVisibility(i8 == 1 ? 0 : 8);
                    editText2.setHint(i8 == 2 ? "30" : "8");
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow8, !zArr2[0], app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow9, zArr2[0], app.personal.habits.Glass.ACCENT);
                    boolean z5 = (z || (z4 && zArr2[0])) ? false : true;
                    label2.setVisibility(z5 ? 0 : 8);
                    scroller3.setVisibility(z5 ? 0 : 8);
                    chipRow12.setVisibility((i8 == 0 || z2) ? 0 : 8);
                    if (i8 != 0 && iArr3[0] == 2) {
                        iArr3[0] = 0;
                    }
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow10, iArr3[0] == 0 || iArr3[0] == 3, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow11, iArr3[0] == 1, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow12, iArr3[0] == 2, app.personal.habits.Glass.ACCENT);
                    hbox16.setVisibility((z5 && iArr3[0] == 1) ? 0 : 8);
                    hbox17.setVisibility((z5 && iArr3[0] == 2) ? 0 : 8);
                    hbox11.setVisibility((z || z2 || i8 != 0 || iArr3[0] == 2) ? 8 : 0);
                    for (int i11 = 0; i11 < 7; i11++) {
                        boolean z6 = (iArr4[0] & app.personal.habits.Habit.bit(dayOfWeek.plus((long) i11))) != 0;
                        textViewArr3[i11].setTextColor(z6 ? app.personal.habits.Glass.ACCENT : app.personal.habits.Pal.TEXT);
                        textViewArr3[i11].setBackground(z6 ? app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Glass.ACCENT, 19.0f) : app.personal.habits.Glass.pill(mainActivity, -787540439, 701755383, 19.0f));
                    }
                    int i12 = 0;
                    while (i12 < 4) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr4[i12], iArr8[0] == i12, app.personal.habits.Glass.ACCENT);
                        i12++;
                    }
                    label3.setVisibility(z ? 8 : 0);
                    vbox7.setVisibility(z ? 8 : 0);
                    boolean z7 = (z || arrayList.isEmpty()) ? false : true;
                    text8.setVisibility(z7 ? 0 : 8);
                    scroller4.setVisibility(z7 ? 0 : 8);
                    for (int i13 = 0; i13 < app.personal.habits.HabitEditor.NAG.length; i13++) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr5[i13], iArr9[0] == app.personal.habits.HabitEditor.NAG[i13], app.personal.habits.Glass.ACCENT);
                    }
                    boolean inDice = app.personal.habits.Habit.inDice(iArr11[0], arrayList.isEmpty() ? false : true);
                    chipRow16.setText(inDice ? "\ue00b  In “Pick one for me”" : "In “Pick one for me”");
                    app.personal.habits.U.styleChip(mainActivity, theme, chipRow16, inDice, app.personal.habits.Glass.ACCENT);
                    android.widget.TextView textView2 = text9;
                    if (iArr11[0] != 0 || inDice) {
                        str4 = inDice ? "The dice can pick this when you can't decide what to do next." : "The dice will never pick this.";
                    } else {
                        str4 = "Left out because it has set reminder times. Tap to include it anyway.";
                    }
                    textView2.setText(str4);
                    label4.setVisibility(z ? 8 : 0);
                    hbox21.setVisibility(z ? 8 : 0);
                    text9.setVisibility(z ? 8 : 0);
                }
            };
            app.personal.habits.U.tap(chipRow, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.10
                @Override // java.lang.Runnable
                public void run() {
                    zArr[0] = false;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow2, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.11
                @Override // java.lang.Runnable
                public void run() {
                    zArr[0] = true;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow3, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.12
                @Override // java.lang.Runnable
                public void run() {
                    iArr2[0] = 0;
                    zArr3[0] = false;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow4, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.13
                @Override // java.lang.Runnable
                public void run() {
                    iArr2[0] = 1;
                    zArr3[0] = false;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow5, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.14
                @Override // java.lang.Runnable
                public void run() {
                    iArr2[0] = 2;
                    zArr3[0] = false;
                    runnable3.run();
                }
            });
            final app.personal.habits.Habit habit2 = habit;
            app.personal.habits.U.tap(chipRow6, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.15
                @Override // java.lang.Runnable
                public void run() {
                    if (!zArr3[0] && habit2 == null) {
                        zArr4[0] = true;
                    }
                    iArr2[0] = 0;
                    zArr3[0] = true;
                    if (editText.getText().toString().trim().isEmpty()) {
                        editText.setText(app.personal.habits.Mind.pack(strArr3[0]) == app.personal.habits.Mind.CUSTOM ? "Journal" : app.personal.habits.Mind.pack(strArr3[0]).name);
                        if (strArr[0].isEmpty() && strArr2[0].isEmpty()) {
                            strArr[0] = "notebook";
                        }
                        runnable.run();
                    }
                    runnable3.run();
                }
            });
            int i7 = 0;
            while (true) {
                int i8 = i7;
                if (i8 >= app.personal.habits.Mind.HABIT_PACKS.length) {
                    break;
                }
                final app.personal.habits.Mind.Pack pack = app.personal.habits.Mind.HABIT_PACKS[i8];
                app.personal.habits.U.tap(textViewArr[i8], new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.16
                    @Override // java.lang.Runnable
                    public void run() {
                        java.lang.String str3 = app.personal.habits.Mind.pack(strArr3[0]).name;
                        java.lang.String trim = editText.getText().toString().trim();
                        strArr3[0] = pack.key;
                        iArr10[0] = pack.lines;
                        runnable2.run();
                        if (trim.isEmpty() || trim.equals(str3) || trim.equals("Journal")) {
                            editText.setText(pack == app.personal.habits.Mind.CUSTOM ? "Journal" : pack.name);
                        }
                        runnable.run();
                        runnable3.run();
                    }
                });
                i7 = i8 + 1;
            }
            app.personal.habits.U.tap(chipRow7, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.17
                @Override // java.lang.Runnable
                public void run() {
                    zArr7[0] = !zArr7[0];
                    runnable3.run();
                }
            });
            for (final int i9 = 0; i9 < textViewArr2.length; i9++) {
                app.personal.habits.U.tap(textViewArr2[i9], new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.18
                    @Override // java.lang.Runnable
                    public void run() {
                        iArr12[0] = i9;
                        runnable3.run();
                    }
                });
            }
            app.personal.habits.U.tap(chipRow13, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.19
                @Override // java.lang.Runnable
                public void run() {
                    zArr4[0] = !zArr4[0];
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow14, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.20
                @Override // java.lang.Runnable
                public void run() {
                    zArr5[0] = !zArr5[0];
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow15, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.21
                @Override // java.lang.Runnable
                public void run() {
                    zArr6[0] = !zArr6[0];
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow16, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.22
                @Override // java.lang.Runnable
                public void run() {
                    iArr11[0] = app.personal.habits.Habit.inDice(iArr11[0], !arrayList.isEmpty()) ? 2 : 1;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow8, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.23
                @Override // java.lang.Runnable
                public void run() {
                    zArr2[0] = false;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow9, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.24
                @Override // java.lang.Runnable
                public void run() {
                    zArr2[0] = true;
                    runnable3.run();
                }
            });
            for (int i10 = 0; i10 < 7; i10++) {
                final int bit = app.personal.habits.Habit.bit(dayOfWeek.plus(i10));
                app.personal.habits.U.tap(textViewArr3[i10], new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.25
                    @Override // java.lang.Runnable
                    public void run() {
                        int[] iArr14 = iArr4;
                        iArr14[0] = iArr14[0] ^ bit;
                        runnable3.run();
                    }
                });
            }
            app.personal.habits.U.tap(chipRow10, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.26
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = 0;
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow11, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.27
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = 1;
                    if (iArr4[0] == 127) {
                        iArr4[0] = 31;
                    }
                    runnable3.run();
                }
            });
            app.personal.habits.U.tap(chipRow12, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.28
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = 2;
                    runnable3.run();
                }
            });
            for (final int i11 = 0; i11 < 4; i11++) {
                app.personal.habits.U.tap(textViewArr4[i11], new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.29
                    @Override // java.lang.Runnable
                    public void run() {
                        iArr8[0] = i11;
                        runnable3.run();
                    }
                });
            }
            for (int i12 = 0; i12 < NAG.length; i12++) {
                final int i13 = NAG[i12];
                app.personal.habits.U.tap(textViewArr5[i12], new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.30
                    @Override // java.lang.Runnable
                    public void run() {
                        iArr9[0] = i13;
                        runnable3.run();
                    }
                });
            }
            java.lang.Runnable[] runnableArr2 = new java.lang.Runnable[1];
            runnableArr2[0] = new app.personal.habits.HabitEditor.AnonymousClass31(vbox7, arrayList, mainActivity, runnableArr2, runnable3, theme, iArr8);
            runnableArr2[0].run();
            runnable3.run();
            final android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle(habit == null ? "New habit" : "Edit habit").setView(scrollView).setPositiveButton(habit == null ? "Add" : "Save", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
            if (habit == null && create.getWindow() != null) {
                create.getWindow().setSoftInputMode(4);
            }
            create.show();
            final app.personal.habits.Habit habit3 = habit;
            create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.HabitEditor.32
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view2) {
                    int i14;
                    java.lang.String trim = editText.getText().toString().trim();
                    if (trim.isEmpty()) {
                        mainActivity.toast("Give it a name");
                        return;
                    }
                    boolean z = zArr[0];
                    boolean z2 = zArr3[0] && !z;
                    int i15 = (z || z2) ? 0 : iArr2[0];
                    int i16 = iArr3[0];
                    if (z) {
                        i14 = 0;
                    } else if (i15 == 0 || !zArr2[0]) {
                        i14 = i16 == 3 ? 0 : i16;
                    } else {
                        i14 = 3;
                    }
                    if (i14 == 1 && iArr4[0] == 0) {
                        mainActivity.toast("Pick at least one day");
                        return;
                    }
                    double parse = i15 == 0 ? 1.0d : app.personal.habits.HabitEditor.parse(editText2, -1.0d);
                    if (parse <= 0.0d) {
                        mainActivity.toast(i15 == 2 ? "Set a goal in minutes" : "Set a goal amount");
                        return;
                    }
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(mainActivity);
                    app.personal.habits.Habit habit4 = habit3 == null ? new app.personal.habits.Habit() : load.habit(habit3.id);
                    if (habit4 == null) {
                        create.dismiss();
                        return;
                    }
                    if (habit3 == null) {
                        habit4.id = app.personal.habits.Store.newId();
                        habit4.created = app.personal.habits.Clock.today();
                        load.habits.add(habit4);
                    } else if (habit4.avoid != z) {
                        habit4.clearValues();
                        habit4.created = app.personal.habits.Clock.today();
                    }
                    habit4.name = trim;
                    habit4.icon = strArr[0];
                    habit4.emoji = strArr2[0];
                    habit4.color = iArr[0];
                    habit4.avoid = z;
                    habit4.limit = iArr7[0];
                    habit4.kind = i15;
                    habit4.sched = i14;
                    habit4.dayMask = iArr4[0];
                    habit4.perWeek = iArr5[0];
                    habit4.perDay = z2 ? 1 : iArr6[0];
                    habit4.journal = z2;
                    habit4.pack = strArr3[0];
                    habit4.lines = iArr10[0];
                    habit4.gentle = zArr4[0] && !z;
                    habit4.essential = zArr5[0];
                    habit4.drill = zArr6[0];
                    habit4.dice = iArr11[0];
                    habit4.breath = i15 == 2 && zArr7[0];
                    habit4.pattern = iArr12[0];
                    habit4.goal = parse;
                    habit4.unit = editText3.getText().toString().trim();
                    habit4.step = app.personal.habits.HabitEditor.parse(editText4, 1.0d);
                    habit4.tod = iArr8[0];
                    habit4.nag = z ? 0 : iArr9[0];
                    habit4.reminders.clear();
                    if (!z) {
                        habit4.reminders.addAll(arrayList);
                    }
                    if (i15 != 2 && habit4.timerStart > 0) {
                        app.personal.habits.Scheduler.timerNotification(mainActivity, habit4, false);
                        habit4.timerStart = 0L;
                    }
                    java.util.Iterator it = new java.util.ArrayList(habit4.values.keySet()).iterator();
                    while (it.hasNext()) {
                        java.time.LocalDate localDate = (java.time.LocalDate) it.next();
                        habit4.setValue(localDate, habit4.value(localDate));
                    }
                    app.personal.habits.Store.save(mainActivity, load);
                    create.dismiss();
                    if (!habit4.reminders.isEmpty()) {
                        mainActivity.askNotificationPermission();
                    }
                    mainActivity.changed();
                }
            });
        }
    }

    /* renamed from: app.personal.habits.HabitEditor$31, reason: invalid class name */
    class AnonymousClass31 implements java.lang.Runnable {
        final /* synthetic */ app.personal.habits.MainActivity val$a;
        final /* synthetic */ java.lang.Runnable val$draw;
        final /* synthetic */ java.lang.Runnable[] val$drawRem;
        final /* synthetic */ android.widget.LinearLayout val$remList;
        final /* synthetic */ java.util.ArrayList val$reminders;
        final /* synthetic */ app.personal.habits.U.Theme val$th;
        final /* synthetic */ int[] val$tod;

        AnonymousClass31(android.widget.LinearLayout linearLayout, java.util.ArrayList arrayList, app.personal.habits.MainActivity mainActivity, java.lang.Runnable[] runnableArr, java.lang.Runnable runnable, app.personal.habits.U.Theme theme, int[] iArr) {
            this.val$remList = linearLayout;
            this.val$reminders = arrayList;
            this.val$a = mainActivity;
            this.val$drawRem = runnableArr;
            this.val$draw = runnable;
            this.val$th = theme;
            this.val$tod = iArr;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.val$remList.removeAllViews();
            java.util.Collections.sort(this.val$reminders);
            java.util.Iterator it = new java.util.ArrayList(this.val$reminders).iterator();
            while (it.hasNext()) {
                final java.lang.Integer num = (java.lang.Integer) it.next();
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.val$a);
                hbox.addView(app.personal.habits.Ico.view(this.val$a, "bell", app.personal.habits.Glass.ACCENT, 18));
                android.widget.TextView text = app.personal.habits.U.text(this.val$a, app.personal.habits.U.time(this.val$a, num.intValue()), 16.0f, app.personal.habits.Pal.TEXT, false);
                text.setPadding(app.personal.habits.U.dp(this.val$a, 10.0f), 0, 0, 0);
                hbox.addView(text, app.personal.habits.U.weight(1.0f));
                android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this.val$a, "x", -4273445, 34, false);
                app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.31.1
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.HabitEditor.AnonymousClass31.this.val$reminders.remove(num);
                        app.personal.habits.HabitEditor.AnonymousClass31.this.val$drawRem[0].run();
                        app.personal.habits.HabitEditor.AnonymousClass31.this.val$draw.run();
                    }
                });
                hbox.addView(iconButton);
                this.val$remList.addView(hbox, app.personal.habits.U.margins(-1, -2, 0, 0, 0, app.personal.habits.U.dp(this.val$a, 6.0f)));
            }
            android.widget.TextView chip = app.personal.habits.U.chip(this.val$a, this.val$th, "+ Add a reminder", false, app.personal.habits.Glass.ACCENT);
            chip.setTextColor(app.personal.habits.Glass.ACCENT);
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.HabitEditor.31.2
                @Override // java.lang.Runnable
                public void run() {
                    int i;
                    if (app.personal.habits.HabitEditor.AnonymousClass31.this.val$tod[0] == 1) {
                        i = 8;
                    } else {
                        i = app.personal.habits.HabitEditor.AnonymousClass31.this.val$tod[0] == 2 ? 13 : app.personal.habits.HabitEditor.AnonymousClass31.this.val$tod[0] == 3 ? 20 : 9;
                    }
                    new android.app.TimePickerDialog(app.personal.habits.HabitEditor.AnonymousClass31.this.val$a, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: app.personal.habits.HabitEditor.31.2.1
                        @Override // android.app.TimePickerDialog.OnTimeSetListener
                        public void onTimeSet(android.widget.TimePicker timePicker, int i2, int i3) {
                            int i4 = (i2 * 60) + i3;
                            if (!app.personal.habits.HabitEditor.AnonymousClass31.this.val$reminders.contains(java.lang.Integer.valueOf(i4))) {
                                app.personal.habits.HabitEditor.AnonymousClass31.this.val$reminders.add(java.lang.Integer.valueOf(i4));
                            }
                            app.personal.habits.HabitEditor.AnonymousClass31.this.val$drawRem[0].run();
                            app.personal.habits.HabitEditor.AnonymousClass31.this.val$draw.run();
                        }
                    }, i, 0, android.text.format.DateFormat.is24HourFormat(app.personal.habits.HabitEditor.AnonymousClass31.this.val$a)).show();
                }
            });
            android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(this.val$a);
            hbox2.addView(chip);
            this.val$remList.addView(hbox2);
        }
    }
}
