package app.personal.habits;

/* loaded from: classes.dex */
final class TodoEditor {
    private static final app.personal.habits.Repeat[] OPTS = {app.personal.habits.Repeat.NONE, app.personal.habits.Repeat.DAYS, app.personal.habits.Repeat.WEEKS, app.personal.habits.Repeat.MONTHS, app.personal.habits.Repeat.YEARS, app.personal.habits.Repeat.WEEKDAYS, app.personal.habits.Repeat.MONTH_DAYS, app.personal.habits.Repeat.QUARTER, app.personal.habits.Repeat.YEAR};
    private static final java.lang.String[] LABELS = {"Once", "Every few days", "Every few weeks", "Every few months", "Every few years", "On weekdays I pick", "On dates of the month", "Start of each quarter", "Start of each year"};
    private static final int[] NAG = {0, 5, 10, 15, 30, 60};

    private TodoEditor() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static java.lang.String unit(app.personal.habits.Repeat repeat, int i) {
        java.lang.String str;
        switch (repeat) {
            case DAYS:
                str = "day";
                break;
            case WEEKS:
                str = "week";
                break;
            case MONTHS:
                str = "month";
                break;
            default:
                str = "year";
                break;
        }
        return i == 1 ? str : str + "s";
    }

    private static android.widget.HorizontalScrollView scroller(app.personal.habits.MainActivity mainActivity, android.view.View view) {
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(mainActivity);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(view);
        return horizontalScrollView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void styleCell(app.personal.habits.MainActivity mainActivity, android.widget.TextView textView, boolean z, float f) {
        textView.setTextColor(z ? app.personal.habits.Glass.ACCENT : app.personal.habits.Pal.TEXT);
        textView.setBackground(z ? app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Glass.ACCENT, f) : app.personal.habits.Glass.pill(mainActivity, -787540439, 701755383, f));
    }

    static void show(app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2) {
        show(mainActivity, str, str2, false);
    }

    static void show(final app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2, boolean z) {
        java.lang.String str3;
        java.lang.String str4;
        java.lang.String str5;
        final app.personal.habits.U.Theme theme = mainActivity.th;
        final app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        final app.personal.habits.Todo doVar = str == null ? null : view.todo(str);
        if (str == null || doVar != null) {
            final java.time.DayOfWeek dayOfWeek = view.weekStart;
            final java.time.LocalDate localDate = app.personal.habits.Clock.today();
            java.lang.String str6 = view.lists.get(0).id;
            java.util.Iterator<app.personal.habits.TodoList> it = view.lists.iterator();
            while (true) {
                if (!it.hasNext()) {
                    str3 = str6;
                    break;
                }
                app.personal.habits.TodoList next = it.next();
                if (!next.checklist()) {
                    str3 = next.id;
                    break;
                }
            }
            final java.lang.String[] strArr = new java.lang.String[1];
            if (doVar != null) {
                str2 = view.listOf(doVar).id;
            } else if (str2 == null || view.list(str2) == null) {
                str2 = str3;
            }
            strArr[0] = str2;
            final app.personal.habits.Repeat[] repeatArr = new app.personal.habits.Repeat[1];
            repeatArr[0] = doVar == null ? app.personal.habits.Repeat.NONE : doVar.repeat;
            final int[] iArr = new int[1];
            iArr[0] = doVar == null ? 1 : doVar.every;
            final int[] iArr2 = new int[1];
            iArr2[0] = (doVar == null || doVar.dayMask == 0) ? app.personal.habits.Habit.bit(localDate.getDayOfWeek()) : doVar.dayMask;
            final long[] jArr = new long[1];
            jArr[0] = (doVar == null || doVar.monthDays == 0) ? 1 << localDate.getDayOfMonth() : doVar.monthDays;
            final boolean[] zArr = new boolean[1];
            zArr[0] = doVar != null && doVar.fromCompletion;
            final java.time.LocalDate[] localDateArr = new java.time.LocalDate[1];
            localDateArr[0] = doVar == null ? localDate : doVar.due;
            final int[] iArr3 = new int[1];
            iArr3[0] = doVar == null ? -1 : doVar.time;
            final int[] iArr4 = new int[1];
            iArr4[0] = doVar == null ? 0 : doVar.dice;
            final int[] iArr5 = new int[1];
            iArr5[0] = doVar == null ? 0 : doVar.nag;
            final java.util.ArrayList arrayList = new java.util.ArrayList();
            if (doVar != null) {
                java.util.Iterator<app.personal.habits.Todo.Sub> it2 = doVar.subtasks.iterator();
                while (it2.hasNext()) {
                    app.personal.habits.Todo.Sub next2 = it2.next();
                    arrayList.add(new app.personal.habits.Todo.Sub(next2.text, next2.done));
                }
            }
            android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            scrollView.addView(vbox);
            final android.widget.EditText editText = new android.widget.EditText(mainActivity);
            editText.setHint("Task, e.g. Mop the floors");
            editText.setSingleLine(true);
            editText.setInputType(16385);
            if (doVar != null) {
                editText.setText(doVar.title);
            }
            vbox.addView(editText);
            final boolean[] zArr2 = new boolean[1];
            zArr2[0] = doVar != null && doVar.flagged;
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
            final android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Pal.PERI);
            hbox.addView(chip);
            final boolean[] zArr3 = new boolean[1];
            zArr3[0] = doVar == null ? z : doVar.quest;
            final android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Glass.ACCENT);
            hbox.addView(chip2, app.personal.habits.U.margins(-2, -2, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0, 0));
            vbox.addView(hbox);
            final android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Side quest: no due date and never overdue. It sits in Anytime as something to do whenever you're up for it, and stays after you check it off, so you can do it again.", 12.0f, -4273445, false);
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text);
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.1
                @Override // java.lang.Runnable
                public void run() {
                    chip.setText(zArr2[0] ? "\ue004  Flagged" : "\ue004  Flag it");
                    app.personal.habits.U.styleChip(mainActivity, theme, chip, zArr2[0], app.personal.habits.Pal.PERI);
                }
            };
            runnable.run();
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.2
                @Override // java.lang.Runnable
                public void run() {
                    zArr2[0] = !zArr2[0];
                    runnable.run();
                }
            });
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "List"));
            final android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
            vbox.addView(scroller(mainActivity, hbox2));
            final android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
            vbox.addView(vbox2);
            vbox2.addView(app.personal.habits.U.label(mainActivity, theme, "Repeat"));
            android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(mainActivity);
            vbox2.addView(scroller(mainActivity, hbox3));
            final android.widget.TextView[] textViewArr = new android.widget.TextView[OPTS.length];
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= OPTS.length) {
                    break;
                }
                textViewArr[i2] = app.personal.habits.U.chip(mainActivity, theme, LABELS[i2], false, app.personal.habits.Glass.ACCENT);
                hbox3.addView(textViewArr[i2], app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
                i = i2 + 1;
            }
            final boolean[] zArr4 = new boolean[1];
            zArr4[0] = doVar == null ? true : doVar.roll;
            final android.widget.TextView chip3 = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Glass.ACCENT);
            android.widget.LinearLayout hbox4 = app.personal.habits.U.hbox(mainActivity);
            hbox4.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            hbox4.addView(chip3);
            vbox2.addView(hbox4);
            final android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox2.addView(text2);
            final android.widget.LinearLayout hbox5 = app.personal.habits.U.hbox(mainActivity);
            hbox5.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            hbox5.addView(app.personal.habits.U.text(mainActivity, "Every", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "", 15.0f, app.personal.habits.Pal.TEXT, false);
            hbox5.addView(app.personal.habits.U.stepper(mainActivity, theme, iArr[0], 1, 365, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.TodoEditor.3
                @Override // app.personal.habits.U.IntCb
                public void set(int i3) {
                    iArr[0] = i3;
                    text3.setText(app.personal.habits.TodoEditor.unit(repeatArr[0], i3));
                }
            }));
            text3.setPadding(app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0, 0);
            hbox5.addView(text3, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 64.0f), -2));
            vbox2.addView(hbox5);
            android.widget.LinearLayout hbox6 = app.personal.habits.U.hbox(mainActivity);
            hbox6.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            final android.widget.TextView chip4 = app.personal.habits.U.chip(mainActivity, theme, "On a fixed schedule", false, app.personal.habits.Glass.ACCENT);
            final android.widget.TextView chip5 = app.personal.habits.U.chip(mainActivity, theme, "After I finish it", false, app.personal.habits.Glass.ACCENT);
            hbox6.addView(chip4, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
            hbox6.addView(chip5);
            final android.widget.HorizontalScrollView scroller = scroller(mainActivity, hbox6);
            vbox2.addView(scroller);
            final android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text4.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox2.addView(text4);
            final android.widget.LinearLayout hbox7 = app.personal.habits.U.hbox(mainActivity);
            hbox7.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            final android.widget.TextView[] textViewArr2 = new android.widget.TextView[7];
            for (int i3 = 0; i3 < 7; i3++) {
                android.widget.TextView text5 = app.personal.habits.U.text(mainActivity, app.personal.habits.U.short2(app.personal.habits.Habit.dayName(dayOfWeek.plus(i3))), 13.0f, app.personal.habits.Pal.TEXT, true);
                text5.setGravity(17);
                textViewArr2[i3] = text5;
                android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 38.0f));
                lp.weight = 1.0f;
                lp.setMargins(app.personal.habits.U.dp(mainActivity, 2.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f), 0);
                hbox7.addView(text5, lp);
            }
            vbox2.addView(hbox7);
            final android.widget.LinearLayout vbox3 = app.personal.habits.U.vbox(mainActivity);
            vbox3.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            final android.widget.TextView[] textViewArr3 = new android.widget.TextView[32];
            android.widget.LinearLayout linearLayout = null;
            int i4 = 1;
            while (true) {
                int i5 = i4;
                if (i5 > 32) {
                    break;
                }
                if ((i5 - 1) % 7 == 0) {
                    android.widget.LinearLayout hbox8 = app.personal.habits.U.hbox(mainActivity);
                    vbox3.addView(hbox8, app.personal.habits.U.margins(-1, -2, 0, 0, 0, app.personal.habits.U.dp(mainActivity, 4.0f)));
                    linearLayout = hbox8;
                }
                int i6 = i5 == 32 ? 0 : i5;
                android.widget.TextView text6 = app.personal.habits.U.text(mainActivity, i5 == 32 ? "Last" : java.lang.String.valueOf(i5), 13.0f, app.personal.habits.Pal.TEXT, true);
                text6.setGravity(17);
                textViewArr3[i6] = text6;
                android.widget.LinearLayout.LayoutParams lp2 = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 34.0f));
                lp2.weight = 1.0f;
                lp2.setMargins(app.personal.habits.U.dp(mainActivity, 2.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f), 0);
                linearLayout.addView(text6, lp2);
                i4 = i5 + 1;
            }
            for (int i7 = 0; i7 < 3; i7++) {
                android.widget.LinearLayout.LayoutParams lp3 = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 34.0f));
                lp3.weight = 1.0f;
                lp3.setMargins(app.personal.habits.U.dp(mainActivity, 2.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f), 0);
                linearLayout.addView(new android.view.View(mainActivity), lp3);
            }
            vbox2.addView(vbox3);
            final android.widget.TextView label = app.personal.habits.U.label(mainActivity, theme, "Due");
            vbox2.addView(label);
            android.widget.LinearLayout hbox9 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chip6 = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Glass.ACCENT);
            final android.widget.TextView text7 = app.personal.habits.U.text(mainActivity, "Clear", 14.0f, -4273445, true);
            text7.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            hbox9.addView(chip6);
            hbox9.addView(text7);
            vbox2.addView(hbox9);
            vbox2.addView(app.personal.habits.U.label(mainActivity, theme, "Reminder"));
            android.widget.LinearLayout hbox10 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chip7 = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Glass.ACCENT);
            final android.widget.TextView text8 = app.personal.habits.U.text(mainActivity, "Clear", 14.0f, -4273445, true);
            text8.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            hbox10.addView(chip7);
            hbox10.addView(text8);
            vbox2.addView(hbox10);
            final android.widget.TextView text9 = app.personal.habits.U.text(mainActivity, "Keep reminding until it's done", 13.0f, -4273445, false);
            text9.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, app.personal.habits.U.dp(mainActivity, 6.0f));
            vbox2.addView(text9);
            android.widget.LinearLayout hbox11 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView[] textViewArr4 = new android.widget.TextView[NAG.length];
            int i8 = 0;
            while (true) {
                int i9 = i8;
                if (i9 >= NAG.length) {
                    break;
                }
                if (NAG[i9] == 0) {
                    str5 = "Off";
                } else {
                    str5 = NAG[i9] == 60 ? "Every hour" : "Every " + NAG[i9] + "m";
                }
                textViewArr4[i9] = app.personal.habits.U.chip(mainActivity, theme, str5, false, app.personal.habits.Glass.ACCENT);
                hbox11.addView(textViewArr4[i9], app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
                i8 = i9 + 1;
            }
            final android.widget.HorizontalScrollView scroller2 = scroller(mainActivity, hbox11);
            vbox2.addView(scroller2);
            final android.widget.LinearLayout vbox4 = app.personal.habits.U.vbox(mainActivity);
            vbox4.addView(app.personal.habits.U.label(mainActivity, theme, "Dice roll"));
            final android.widget.TextView chip8 = app.personal.habits.U.chip(mainActivity, theme, "", false, app.personal.habits.Glass.ACCENT);
            android.widget.LinearLayout hbox12 = app.personal.habits.U.hbox(mainActivity);
            hbox12.addView(chip8);
            vbox4.addView(hbox12);
            final android.widget.TextView text10 = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text10.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox4.addView(text10);
            vbox.addView(vbox4);
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Steps"));
            final android.widget.LinearLayout vbox5 = app.personal.habits.U.vbox(mainActivity);
            vbox.addView(vbox5);
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Notes"));
            final android.widget.EditText editText2 = new android.widget.EditText(mainActivity);
            editText2.setHint("Optional");
            editText2.setInputType(147457);
            editText2.setMinLines(2);
            editText2.setGravity(8388659);
            if (doVar != null) {
                editText2.setText(doVar.notes);
            }
            vbox.addView(editText2);
            if (doVar != null && doVar.doneCount > 0) {
                android.widget.TextView text11 = app.personal.habits.U.text(mainActivity, "Done " + doVar.doneCount + (doVar.doneCount == 1 ? " time" : " times") + (doVar.lastDone != null ? " · last " + app.personal.habits.U.date(doVar.lastDone, localDate).toLowerCase() : ""), 13.0f, -4273445, false);
                text11.setPadding(0, app.personal.habits.U.dp(mainActivity, 14.0f), 0, 0);
                vbox.addView(text11);
            }
            final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
            runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.4
                @Override // java.lang.Runnable
                public void run() {
                    vbox5.removeAllViews();
                    java.util.Iterator it3 = new java.util.ArrayList(arrayList).iterator();
                    while (it3.hasNext()) {
                        final app.personal.habits.Todo.Sub sub = (app.personal.habits.Todo.Sub) it3.next();
                        android.widget.LinearLayout hbox13 = app.personal.habits.U.hbox(mainActivity);
                        android.widget.ImageView view2 = app.personal.habits.Ico.view(mainActivity, sub.done ? "square-check" : "square", sub.done ? app.personal.habits.Glass.ACCENT : -4273445, 20);
                        app.personal.habits.U.tap(view2, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.4.1
                            @Override // java.lang.Runnable
                            public void run() {
                                sub.done = !sub.done;
                                runnableArr[0].run();
                            }
                        });
                        hbox13.addView(view2);
                        android.widget.EditText editText3 = new android.widget.EditText(mainActivity);
                        editText3.setText(sub.text);
                        editText3.setSingleLine(true);
                        editText3.setTextSize(15.0f);
                        editText3.setInputType(16385);
                        editText3.addTextChangedListener(new android.text.TextWatcher() { // from class: app.personal.habits.TodoEditor.4.2
                            @Override // android.text.TextWatcher
                            public void beforeTextChanged(java.lang.CharSequence charSequence, int i10, int i11, int i12) {
                            }

                            @Override // android.text.TextWatcher
                            public void onTextChanged(java.lang.CharSequence charSequence, int i10, int i11, int i12) {
                            }

                            @Override // android.text.TextWatcher
                            public void afterTextChanged(android.text.Editable editable) {
                                sub.text = editable.toString();
                            }
                        });
                        android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
                        weight.leftMargin = app.personal.habits.U.dp(mainActivity, 8.0f);
                        hbox13.addView(editText3, weight);
                        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "x", -4273445, 32, false);
                        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.4.3
                            @Override // java.lang.Runnable
                            public void run() {
                                arrayList.remove(sub);
                                runnableArr[0].run();
                            }
                        });
                        hbox13.addView(iconButton);
                        vbox5.addView(hbox13);
                    }
                    android.widget.LinearLayout hbox14 = app.personal.habits.U.hbox(mainActivity);
                    hbox14.addView(app.personal.habits.Ico.view(mainActivity, "plus", app.personal.habits.Glass.ACCENT, 20));
                    final android.widget.EditText editText4 = new android.widget.EditText(mainActivity);
                    editText4.setHint("Add a step");
                    editText4.setSingleLine(true);
                    editText4.setTextSize(15.0f);
                    editText4.setImeOptions(5);
                    editText4.setInputType(16385);
                    android.widget.LinearLayout.LayoutParams weight2 = app.personal.habits.U.weight(1.0f);
                    weight2.leftMargin = app.personal.habits.U.dp(mainActivity, 8.0f);
                    hbox14.addView(editText4, weight2);
                    editText4.setOnEditorActionListener(new android.widget.TextView.OnEditorActionListener() { // from class: app.personal.habits.TodoEditor.4.4
                        @Override // android.widget.TextView.OnEditorActionListener
                        public boolean onEditorAction(android.widget.TextView textView, int i10, android.view.KeyEvent keyEvent) {
                            java.lang.String trim = editText4.getText().toString().trim();
                            if (trim.isEmpty()) {
                                return false;
                            }
                            arrayList.add(new app.personal.habits.Todo.Sub(trim, false));
                            runnableArr[0].run();
                            final android.view.View childAt = vbox5.getChildAt(vbox5.getChildCount() - 1);
                            childAt.post(new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.4.4.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    ((android.widget.LinearLayout) childAt).getChildAt(1).requestFocus();
                                }
                            });
                            return true;
                        }
                    });
                    vbox5.addView(hbox14);
                }
            };
            runnableArr[0].run();
            final java.lang.Runnable[] runnableArr2 = {r4};
            final java.lang.Runnable runnable2 = new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.5
                @Override // java.lang.Runnable
                public void run() {
                    java.lang.String str7;
                    java.lang.String str8;
                    app.personal.habits.TodoList list = app.personal.habits.Store.Data.this.list(strArr[0]);
                    boolean z2 = list != null && list.checklist();
                    chip2.setText(zArr3[0] ? "\ue005  Side quest" : "\ue005  Make it a side quest");
                    app.personal.habits.U.styleChip(mainActivity, theme, chip2, zArr3[0], app.personal.habits.Glass.ACCENT);
                    chip2.setVisibility(z2 ? 8 : 0);
                    text.setVisibility((!zArr3[0] || z2) ? 8 : 0);
                    hbox2.removeAllViews();
                    java.util.Iterator<app.personal.habits.TodoList> it3 = app.personal.habits.Store.Data.this.lists.iterator();
                    while (it3.hasNext()) {
                        final app.personal.habits.TodoList next3 = it3.next();
                        android.widget.TextView chip9 = app.personal.habits.U.chip(mainActivity, theme, next3.name, next3.id.equals(strArr[0]), next3.color);
                        app.personal.habits.U.tap(chip9, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.5.1
                            @Override // java.lang.Runnable
                            public void run() {
                                strArr[0] = next3.id;
                                runnableArr2[0].run();
                            }
                        });
                        hbox2.addView(chip9, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
                    }
                    vbox2.setVisibility((z2 || zArr3[0]) ? 8 : 0);
                    app.personal.habits.Repeat repeat = repeatArr[0];
                    for (int i10 = 0; i10 < app.personal.habits.TodoEditor.OPTS.length; i10++) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr[i10], app.personal.habits.TodoEditor.OPTS[i10] == repeat, app.personal.habits.Glass.ACCENT);
                    }
                    chip3.setText(zArr4[0] ? "\ue00b  Don't pile up" : "Don't pile up");
                    app.personal.habits.U.styleChip(mainActivity, theme, chip3, zArr4[0], app.personal.habits.Glass.ACCENT);
                    chip3.setVisibility(repeat == app.personal.habits.Repeat.NONE ? 8 : 0);
                    text2.setVisibility(repeat == app.personal.habits.Repeat.NONE ? 8 : 0);
                    text2.setText(zArr4[0] ? "If you miss it, it quietly moves to today instead of showing as overdue." : "If you miss it, it stays overdue until you do it.");
                    hbox5.setVisibility(repeat.interval() ? 0 : 8);
                    scroller.setVisibility(repeat.interval() ? 0 : 8);
                    text4.setVisibility(repeat.interval() ? 0 : 8);
                    text3.setText(app.personal.habits.TodoEditor.unit(repeat, iArr[0]));
                    app.personal.habits.U.styleChip(mainActivity, theme, chip4, !zArr[0], app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(mainActivity, theme, chip5, zArr[0], app.personal.habits.Glass.ACCENT);
                    android.widget.TextView textView = text4;
                    if (zArr[0]) {
                        str7 = "Comes back " + iArr[0] + " " + app.personal.habits.TodoEditor.unit(repeat, iArr[0]) + " after you check it off.";
                    } else {
                        str7 = "Stays on schedule even if you finish it late or early.";
                    }
                    textView.setText(str7);
                    hbox7.setVisibility(repeat == app.personal.habits.Repeat.WEEKDAYS ? 0 : 8);
                    vbox3.setVisibility(repeat == app.personal.habits.Repeat.MONTH_DAYS ? 0 : 8);
                    for (int i11 = 0; i11 < 7; i11++) {
                        app.personal.habits.TodoEditor.styleCell(mainActivity, textViewArr2[i11], (iArr2[0] & app.personal.habits.Habit.bit(dayOfWeek.plus((long) i11))) != 0, 19.0f);
                    }
                    for (int i12 = 0; i12 < 32; i12++) {
                        app.personal.habits.TodoEditor.styleCell(mainActivity, textViewArr3[i12], ((jArr[0] >> i12) & 1) != 0, 17.0f);
                    }
                    if (repeat == app.personal.habits.Repeat.NONE) {
                        label.setText("DUE");
                        chip6.setText(localDateArr[0] == null ? "No date" : app.personal.habits.U.date(localDateArr[0], localDate));
                        text7.setVisibility(localDateArr[0] == null ? 8 : 0);
                    } else {
                        if (localDateArr[0] == null) {
                            localDateArr[0] = localDate;
                        }
                        label.setText(repeat.interval() ? "NEXT DUE" : "STARTING");
                        app.personal.habits.Todo todo = new app.personal.habits.Todo();
                        todo.repeat = repeat;
                        todo.dayMask = iArr2[0];
                        todo.monthDays = jArr[0];
                        java.time.LocalDate firstOnOrAfter = todo.firstOnOrAfter(localDateArr[0]);
                        android.widget.TextView textView2 = chip6;
                        if (repeat.interval()) {
                            firstOnOrAfter = localDateArr[0];
                        }
                        textView2.setText(app.personal.habits.U.date(firstOnOrAfter, localDate));
                        text7.setVisibility(8);
                    }
                    chip7.setText(iArr3[0] < 0 ? "No reminder" : "\ue002 " + app.personal.habits.U.time(mainActivity, iArr3[0]));
                    text8.setVisibility(iArr3[0] < 0 ? 8 : 0);
                    text9.setVisibility(iArr3[0] < 0 ? 8 : 0);
                    scroller2.setVisibility(iArr3[0] < 0 ? 8 : 0);
                    for (int i13 = 0; i13 < app.personal.habits.TodoEditor.NAG.length; i13++) {
                        app.personal.habits.U.styleChip(mainActivity, theme, textViewArr4[i13], iArr5[0] == app.personal.habits.TodoEditor.NAG[i13], app.personal.habits.Glass.ACCENT);
                    }
                    boolean inDice = app.personal.habits.Habit.inDice(iArr4[0], iArr3[0] >= 0 && !zArr3[0]);
                    chip8.setText(inDice ? "\ue00b  In “Pick one for me”" : "In “Pick one for me”");
                    app.personal.habits.U.styleChip(mainActivity, theme, chip8, inDice, app.personal.habits.Glass.ACCENT);
                    android.widget.TextView textView3 = text10;
                    if (iArr4[0] != 0 || inDice) {
                        str8 = inDice ? "The dice can pick this when you can't decide what to do next." : "The dice will never pick this.";
                    } else {
                        str8 = "Left out because it has a set time. Tap to include it anyway.";
                    }
                    textView3.setText(str8);
                    vbox4.setVisibility(z2 ? 8 : 0);
                }
            };
            app.personal.habits.U.tap(chip3, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.6
                @Override // java.lang.Runnable
                public void run() {
                    zArr4[0] = !zArr4[0];
                    runnable2.run();
                }
            });
            app.personal.habits.U.tap(chip8, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.7
                @Override // java.lang.Runnable
                public void run() {
                    iArr4[0] = app.personal.habits.Habit.inDice(iArr4[0], iArr3[0] >= 0 && !zArr3[0]) ? 2 : 1;
                    runnable2.run();
                }
            });
            app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.8
                @Override // java.lang.Runnable
                public void run() {
                    zArr3[0] = !zArr3[0];
                    runnable2.run();
                }
            });
            for (int i10 = 0; i10 < OPTS.length; i10++) {
                final app.personal.habits.Repeat repeat = OPTS[i10];
                app.personal.habits.U.tap(textViewArr[i10], new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.9
                    @Override // java.lang.Runnable
                    public void run() {
                        repeatArr[0] = repeat;
                        runnable2.run();
                    }
                });
            }
            app.personal.habits.U.tap(chip4, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.10
                @Override // java.lang.Runnable
                public void run() {
                    zArr[0] = false;
                    runnable2.run();
                }
            });
            app.personal.habits.U.tap(chip5, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.11
                @Override // java.lang.Runnable
                public void run() {
                    zArr[0] = true;
                    runnable2.run();
                }
            });
            for (int i11 = 0; i11 < 7; i11++) {
                final int bit = app.personal.habits.Habit.bit(dayOfWeek.plus(i11));
                app.personal.habits.U.tap(textViewArr2[i11], new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.12
                    @Override // java.lang.Runnable
                    public void run() {
                        int[] iArr6 = iArr2;
                        iArr6[0] = iArr6[0] ^ bit;
                        runnable2.run();
                    }
                });
            }
            for (int i12 = 0; i12 < 32; i12++) {
                final long j = 1 << i12;
                app.personal.habits.U.tap(textViewArr3[i12], new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.13
                    @Override // java.lang.Runnable
                    public void run() {
                        long[] jArr2 = jArr;
                        jArr2[0] = jArr2[0] ^ j;
                        runnable2.run();
                    }
                });
            }
            for (int i13 = 0; i13 < NAG.length; i13++) {
                final int i14 = NAG[i13];
                app.personal.habits.U.tap(textViewArr4[i13], new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.14
                    @Override // java.lang.Runnable
                    public void run() {
                        iArr5[0] = i14;
                        runnable2.run();
                    }
                });
            }
            app.personal.habits.U.tap(chip6, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.15
                @Override // java.lang.Runnable
                public void run() {
                    java.time.LocalDate localDate2 = localDateArr[0] != null ? localDateArr[0] : localDate;
                    new android.app.DatePickerDialog(mainActivity, new android.app.DatePickerDialog.OnDateSetListener() { // from class: app.personal.habits.TodoEditor.15.1
                        @Override // android.app.DatePickerDialog.OnDateSetListener
                        public void onDateSet(android.widget.DatePicker datePicker, int i15, int i16, int i17) {
                            localDateArr[0] = java.time.LocalDate.of(i15, i16 + 1, i17);
                            runnable2.run();
                        }
                    }, localDate2.getYear(), localDate2.getMonthValue() - 1, localDate2.getDayOfMonth()).show();
                }
            });
            app.personal.habits.U.tap(text7, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.16
                @Override // java.lang.Runnable
                public void run() {
                    localDateArr[0] = null;
                    runnable2.run();
                }
            });
            app.personal.habits.U.tap(chip7, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.17
                @Override // java.lang.Runnable
                public void run() {
                    int i15 = iArr3[0] < 0 ? 540 : iArr3[0];
                    new android.app.TimePickerDialog(mainActivity, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: app.personal.habits.TodoEditor.17.1
                        @Override // android.app.TimePickerDialog.OnTimeSetListener
                        public void onTimeSet(android.widget.TimePicker timePicker, int i16, int i17) {
                            iArr3[0] = (i16 * 60) + i17;
                            runnable2.run();
                        }
                    }, i15 / 60, i15 % 60, android.text.format.DateFormat.is24HourFormat(mainActivity)).show();
                }
            });
            app.personal.habits.U.tap(text8, new java.lang.Runnable() { // from class: app.personal.habits.TodoEditor.18
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = -1;
                    runnable2.run();
                }
            });
            runnable2.run();
            android.app.AlertDialog.Builder dialog = app.personal.habits.U.dialog(mainActivity);
            if (doVar == null) {
                str4 = z ? "New side quest" : "New task";
            } else {
                str4 = "Edit task";
            }
            android.app.AlertDialog.Builder negativeButton = dialog.setTitle(str4).setView(scrollView).setPositiveButton(doVar == null ? "Add" : "Save", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null);
            if (doVar != null) {
                final app.personal.habits.Todo todo = doVar;
                negativeButton.setNeutralButton("Delete", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.TodoEditor.19
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(android.content.DialogInterface dialogInterface, int i15) {
                        app.personal.habits.TodoPage.delete(app.personal.habits.MainActivity.this, todo);
                    }
                });
            }
            final android.app.AlertDialog create = negativeButton.create();
            if (doVar == null && create.getWindow() != null) {
                create.getWindow().setSoftInputMode(4);
            }
            create.show();
            create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.TodoEditor.20
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view2) {
                    java.lang.String trim = editText.getText().toString().trim();
                    if (trim.isEmpty()) {
                        mainActivity.toast("Give it a name");
                        return;
                    }
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(mainActivity);
                    app.personal.habits.TodoList list = load.list(strArr[0]);
                    boolean z2 = list != null && list.checklist();
                    boolean z3 = zArr3[0] && !z2;
                    app.personal.habits.Repeat repeat2 = (z2 || z3) ? app.personal.habits.Repeat.NONE : repeatArr[0];
                    if (repeat2 == app.personal.habits.Repeat.WEEKDAYS && iArr2[0] == 0) {
                        mainActivity.toast("Pick at least one day");
                        return;
                    }
                    if (repeat2 == app.personal.habits.Repeat.MONTH_DAYS && jArr[0] == 0) {
                        mainActivity.toast("Pick at least one date");
                        return;
                    }
                    app.personal.habits.Todo todo2 = doVar == null ? new app.personal.habits.Todo() : load.todo(doVar.id);
                    if (todo2 == null) {
                        create.dismiss();
                        return;
                    }
                    if (doVar == null) {
                        todo2.id = app.personal.habits.Store.newId();
                        todo2.order = load.nextOrder(strArr[0]);
                        load.todos.add(todo2);
                    }
                    todo2.title = trim;
                    todo2.flagged = zArr2[0];
                    if (doVar != null && !strArr[0].equals(doVar.listId)) {
                        todo2.order = load.nextOrder(strArr[0]);
                    }
                    todo2.notes = editText2.getText().toString().trim();
                    todo2.listId = strArr[0];
                    todo2.repeat = repeat2;
                    todo2.every = iArr[0];
                    todo2.dayMask = repeat2 == app.personal.habits.Repeat.WEEKDAYS ? iArr2[0] : 0;
                    todo2.monthDays = repeat2 == app.personal.habits.Repeat.MONTH_DAYS ? jArr[0] : 0L;
                    todo2.fromCompletion = repeat2.interval() && zArr[0];
                    todo2.quest = z3;
                    todo2.roll = zArr4[0] && repeat2 != app.personal.habits.Repeat.NONE;
                    todo2.dice = iArr4[0];
                    todo2.time = (z2 || z3) ? -1 : iArr3[0];
                    todo2.nag = todo2.time >= 0 ? iArr5[0] : 0;
                    todo2.snoozeUntil = 0L;
                    todo2.subtasks.clear();
                    java.util.Iterator it3 = arrayList.iterator();
                    while (it3.hasNext()) {
                        app.personal.habits.Todo.Sub sub = (app.personal.habits.Todo.Sub) it3.next();
                        if (!sub.text.trim().isEmpty()) {
                            todo2.subtasks.add(new app.personal.habits.Todo.Sub(sub.text.trim(), sub.done));
                        }
                    }
                    if (z2 || z3) {
                        todo2.due = null;
                    } else {
                        java.time.LocalDate localDate2 = localDateArr[0];
                        if (repeat2 != app.personal.habits.Repeat.NONE && localDate2 == null) {
                            localDate2 = localDate;
                        }
                        if (repeat2.calendar()) {
                            localDate2 = todo2.firstOnOrAfter(localDate2);
                        }
                        todo2.due = localDate2;
                    }
                    app.personal.habits.Store.save(mainActivity, load);
                    create.dismiss();
                    if (todo2.time >= 0) {
                        mainActivity.askNotificationPermission();
                    }
                    mainActivity.changed();
                }
            });
        }
    }
}
