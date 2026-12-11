package app.personal.habits;

/* loaded from: classes.dex */
final class HabitDetailPage {
    private final app.personal.habits.MainActivity a;
    private java.time.YearMonth month = java.time.YearMonth.now();
    private java.lang.String shownFor;

    HabitDetailPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data, final app.personal.habits.Habit habit) {
        java.lang.String str;
        java.lang.String str2;
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.Habit.Env env = data.env();
        if (!habit.id.equals(this.shownFor)) {
            this.shownFor = habit.id;
            this.month = java.time.YearMonth.now();
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setPadding(dp(16.0f), dp(16.0f), dp(16.0f), dp(16.0f));
        hbox.setBackground(app.personal.habits.Glass.card(this.a));
        final app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(this.a);
        ringView.set(app.personal.habits.Ring.Look.of(habit, localDate, env));
        hbox.addView(ringView, app.personal.habits.U.lp(dp(68.0f), dp(68.0f)));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(16.0f), 0, 0, 0);
        final android.widget.TextView text = app.personal.habits.U.text(this.a, app.personal.habits.HabitsPage.status(habit, localDate, env), 14.0f, app.personal.habits.Pal.TEXT, false);
        vbox.addView(text);
        java.lang.String str3 = app.personal.habits.Habit.todName(habit.tod);
        if (habit.reminders.isEmpty()) {
            str = str3;
        } else {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= habit.reminders.size()) {
                    break;
                }
                if (i2 > 0) {
                    sb.append(", ");
                }
                sb.append(app.personal.habits.U.time(this.a, habit.reminders.get(i2).intValue()));
                i = i2 + 1;
            }
            str = str3 + "  ·  \ue002 " + ((java.lang.Object) sb) + (habit.nag > 0 ? " (repeats every " + habit.nag + "m)" : "");
        }
        android.widget.TextView text2 = app.personal.habits.U.text(this.a, str, 12.0f, -4273445, false);
        text2.setPadding(0, dp(4.0f), 0, 0);
        vbox.addView(text2);
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        app.personal.habits.U.tap(ringView, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.1
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.tap(app.personal.habits.HabitDetailPage.this.a, habit, ringView, text, null);
            }
        });
        linearLayout.addView(hbox, app.personal.habits.U.margins(-1, -2, 0, dp(4.0f), 0, dp(10.0f)));
        if (habit.timerStart > 0) {
            this.a.addTicker(new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.2
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.Data view = app.personal.habits.Store.view(app.personal.habits.HabitDetailPage.this.a);
                    app.personal.habits.Actions.applyLive(view);
                    app.personal.habits.Habit habit2 = view.habit(habit.id);
                    if (habit2 != null) {
                        ringView.set(app.personal.habits.Ring.Look.of(habit2, app.personal.habits.Clock.today(), view.env()));
                        text.setText(app.personal.habits.HabitsPage.status(habit2, app.personal.habits.Clock.today(), view.env()));
                    }
                }
            });
        }
        int streak = habit.streak(localDate, env);
        int best = habit.best(localDate, env);
        int rate = habit.rate(localDate, env);
        android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(this.a);
        android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(this.a);
        hbox2.addView(tile("Current streak", streak + " " + habit.unit(streak), habit.color), tileLp(true));
        hbox2.addView(tile("Best streak", best + " " + habit.unit(best), habit.color), tileLp(false));
        hbox3.addView(tile(habit.weekly() ? "Last 12 weeks" : "Last 30 days", rate < 0 ? "–" : rate + "%", habit.color), tileLp(true));
        if (habit.kind == 0 || habit.avoid) {
            hbox3.addView(tile(habit.avoid ? "Days clean" : "Days done", java.lang.String.valueOf(habit.daysDone(localDate)), habit.color), tileLp(false));
        } else {
            hbox3.addView(tile("Total", habit.fmt(habit.total()), habit.color), tileLp(false));
        }
        linearLayout.addView(hbox2, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(10.0f)));
        linearLayout.addView(hbox3, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(12.0f)));
        android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(this.a);
        vbox2.setPadding(dp(12.0f), dp(12.0f), dp(12.0f), dp(14.0f));
        vbox2.setBackground(app.personal.habits.Glass.card(this.a));
        android.widget.LinearLayout hbox4 = app.personal.habits.U.hbox(this.a);
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this.a, "chevron-left", app.personal.habits.Pal.TEXT, 36, false);
        final boolean isBefore = this.month.isBefore(java.time.YearMonth.now());
        android.widget.ImageView iconButton2 = app.personal.habits.U.iconButton(this.a, "chevron-right", isBefore ? app.personal.habits.Pal.TEXT : 1727067386, 36, false);
        android.widget.TextView text3 = app.personal.habits.U.text(this.a, this.month.format(java.time.format.DateTimeFormatter.ofPattern("MMMM yyyy")).toUpperCase(), 12.0f, app.personal.habits.Glass.ACCENT, true);
        text3.setLetterSpacing(0.08f);
        text3.setGravity(17);
        hbox4.addView(iconButton);
        hbox4.addView(text3, app.personal.habits.U.weight(1.0f));
        hbox4.addView(iconButton2);
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.3
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitDetailPage.this.month = app.personal.habits.HabitDetailPage.this.month.minusMonths(1L);
                app.personal.habits.HabitDetailPage.this.a.render();
            }
        });
        app.personal.habits.U.tap(iconButton2, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.4
            @Override // java.lang.Runnable
            public void run() {
                if (isBefore) {
                    app.personal.habits.HabitDetailPage.this.month = app.personal.habits.HabitDetailPage.this.month.plusMonths(1L);
                    app.personal.habits.HabitDetailPage.this.a.render();
                }
            }
        });
        vbox2.addView(hbox4, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
        android.widget.LinearLayout hbox5 = app.personal.habits.U.hbox(this.a);
        for (int i3 = 0; i3 < 7; i3++) {
            android.widget.TextView text4 = app.personal.habits.U.text(this.a, app.personal.habits.U.short1(app.personal.habits.Habit.dayName(data.weekStart.plus(i3))), 12.0f, -4273445, true);
            text4.setGravity(17);
            hbox5.addView(text4, app.personal.habits.U.weight(1.0f));
        }
        vbox2.addView(hbox5, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(4.0f)));
        java.time.LocalDate weekOf = app.personal.habits.Habit.weekOf(this.month.atDay(1), env);
        java.time.LocalDate floor = habit.floor(localDate);
        while (!weekOf.isAfter(this.month.atEndOfMonth())) {
            android.widget.LinearLayout hbox6 = app.personal.habits.U.hbox(this.a);
            int i4 = 0;
            while (true) {
                int i5 = i4;
                if (i5 < 7) {
                    hbox6.addView(dayCell(habit, weekOf, localDate, floor, env), new android.widget.LinearLayout.LayoutParams(0, dp(44.0f), 1.0f));
                    weekOf = weekOf.plusDays(1L);
                    i4 = i5 + 1;
                }
            }
            vbox2.addView(hbox6);
        }
        if (habit.journal) {
            str2 = "Tap a day to read or write that entry · long-press to skip";
        } else if (habit.avoid) {
            str2 = "Tap a day to log or clear a slip · long-press to skip";
        } else if (habit.kind == 0) {
            str2 = "Tap a day to change it · long-press to skip it";
        } else {
            str2 = "Tap a day to enter " + (habit.kind == 2 ? "time" : "an amount") + " · long-press to skip";
        }
        android.widget.TextView text5 = app.personal.habits.U.text(this.a, str2, 12.0f, -4273445, false);
        text5.setGravity(17);
        text5.setPadding(0, dp(10.0f), 0, 0);
        vbox2.addView(text5);
        linearLayout.addView(vbox2, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(16.0f)));
        android.widget.LinearLayout hbox7 = app.personal.habits.U.hbox(this.a);
        hbox7.setGravity(17);
        if (habit.journal) {
            android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, habit.entries.containsKey(localDate) ? "Edit today" : "Write today", true, habit.color);
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.5
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalDialog.show(app.personal.habits.HabitDetailPage.this.a, habit.id, app.personal.habits.Clock.today());
                }
            });
            hbox7.addView(chip, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        }
        if (habit.breath && habit.kind == 2 && habit.timerStart == 0) {
            android.widget.TextView chip2 = app.personal.habits.U.chip(this.a, this.a.th, "Breathe now", true, habit.color);
            app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.6
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Breathe.show(app.personal.habits.HabitDetailPage.this.a, habit.id);
                }
            });
            hbox7.addView(chip2, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        }
        if (habit.kind == 2 && !habit.avoid) {
            android.widget.TextView chip3 = app.personal.habits.U.chip(this.a, this.a.th, habit.timerStart > 0 ? "Stop timer" : "Start timer", true, habit.color);
            app.personal.habits.U.tap(chip3, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.7
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.tapHabit(app.personal.habits.HabitDetailPage.this.a, habit.id, app.personal.habits.Clock.today());
                    app.personal.habits.HabitDetailPage.this.a.changed();
                }
            });
            hbox7.addView(chip3, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        }
        if (habit.kind != 0 && !habit.avoid) {
            android.widget.TextView chip4 = app.personal.habits.U.chip(this.a, this.a.th, habit.kind == 2 ? "Add time" : "Log", false, app.personal.habits.Glass.ACCENT);
            app.personal.habits.U.tap(chip4, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.8
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.LogDialog.show(app.personal.habits.HabitDetailPage.this.a, habit.id, app.personal.habits.Clock.today());
                }
            });
            hbox7.addView(chip4, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        }
        android.widget.TextView chip5 = app.personal.habits.U.chip(this.a, this.a.th, habit.skips.contains(localDate) ? "Unskip today" : "Skip today", false, app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip5, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.9
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Actions.toggleSkip(app.personal.habits.HabitDetailPage.this.a, habit.id, app.personal.habits.Clock.today());
                app.personal.habits.HabitDetailPage.this.a.changed();
            }
        });
        android.widget.TextView chip6 = app.personal.habits.U.chip(this.a, this.a.th, "Delete", false, app.personal.habits.Glass.ACCENT);
        chip6.setTextColor(app.personal.habits.Pal.ROSE);
        app.personal.habits.U.tap(chip6, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.10
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.confirmDelete(app.personal.habits.HabitDetailPage.this.a, habit);
            }
        });
        hbox7.addView(chip5, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        hbox7.addView(chip6, app.personal.habits.U.margins(-2, -2, dp(4.0f), 0, dp(4.0f), 0));
        linearLayout.addView(hbox7);
        if (habit.journal) {
            entries(linearLayout, habit, localDate);
        }
    }

    private void entries(android.widget.LinearLayout linearLayout, final app.personal.habits.Habit habit, final java.time.LocalDate localDate) {
        linearLayout.addView(app.personal.habits.U.header(this.a, "notebook", "Entries", habit.entries.isEmpty() ? null : java.lang.String.valueOf(habit.entries.size()), app.personal.habits.U.lighten(habit.color)));
        if (habit.entries.isEmpty()) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, "Nothing written yet. Entries you write show up here to look back on.", 14.0f, -4273445, false);
            text.setPadding(dp(4.0f), 0, 0, dp(8.0f));
            linearLayout.addView(text);
            return;
        }
        final java.util.ArrayList arrayList = new java.util.ArrayList(habit.entries.descendingKeySet());
        final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        linearLayout.addView(vbox);
        final int[] iArr = {0};
        final android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, "Show more", false, app.personal.habits.Glass.ACCENT);
        java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.11
            @Override // java.lang.Runnable
            public void run() {
                int min = java.lang.Math.min(arrayList.size(), iArr[0] + 30);
                for (int i = iArr[0]; i < min; i++) {
                    vbox.addView(app.personal.habits.HabitDetailPage.this.entryCard(habit, (java.time.LocalDate) arrayList.get(i), localDate), app.personal.habits.U.margins(-1, -2, 0, 0, 0, app.personal.habits.HabitDetailPage.this.dp(8.0f)));
                }
                iArr[0] = min;
                chip.setVisibility(min >= arrayList.size() ? 8 : 0);
            }
        };
        app.personal.habits.U.tap(chip, runnable);
        runnable.run();
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setGravity(17);
        hbox.addView(chip);
        linearLayout.addView(hbox);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public android.view.View entryCard(final app.personal.habits.Habit habit, final java.time.LocalDate localDate, java.time.LocalDate localDate2) {
        app.personal.habits.Mind.Entry entry = habit.entries.get(localDate);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setBackground(app.personal.habits.Glass.card(this.a, 18.0f));
        vbox.setPadding(dp(14.0f), dp(12.0f), dp(14.0f), dp(12.0f));
        android.widget.TextView text = app.personal.habits.U.text(this.a, app.personal.habits.U.date(localDate, localDate2).toUpperCase(), 11.0f, app.personal.habits.U.lighten(habit.color), true);
        text.setLetterSpacing(0.08f);
        vbox.addView(text);
        if (!entry.prompt.isEmpty() && app.personal.habits.Mind.pack(habit.pack).prompts.length > 1) {
            android.widget.TextView text2 = app.personal.habits.U.text(this.a, entry.prompt, 12.5f, -4273445, false);
            text2.setPadding(0, dp(2.0f), 0, 0);
            vbox.addView(text2);
        }
        app.personal.habits.Mind.pack(habit.pack);
        for (int i = 0; i < entry.lines.size(); i++) {
            java.lang.String str = entry.lines.get(i);
            if (!str.trim().isEmpty()) {
                android.widget.TextView text3 = app.personal.habits.U.text(this.a, (entry.lines.size() > 1 ? "• " : "") + str, 15.0f, app.personal.habits.Pal.TEXT, false);
                text3.setLineSpacing(0.0f, 1.1f);
                text3.setPadding(0, dp(4.0f), 0, 0);
                vbox.addView(text3);
            }
        }
        app.personal.habits.U.tap(vbox, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.12
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.JournalDialog.show(app.personal.habits.HabitDetailPage.this.a, habit.id, localDate);
            }
        });
        return vbox;
    }

    private android.widget.LinearLayout.LayoutParams tileLp(boolean z) {
        android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
        if (z) {
            weight.rightMargin = dp(5.0f);
        } else {
            weight.leftMargin = dp(5.0f);
        }
        return weight;
    }

    private android.view.View tile(java.lang.String str, java.lang.String str2, int i) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(14.0f), dp(12.0f), dp(14.0f), dp(12.0f));
        vbox.setBackground(app.personal.habits.Glass.card(this.a, 18.0f));
        android.widget.TextView text = app.personal.habits.U.text(this.a, str2, 24.0f, app.personal.habits.U.lighten(i), false);
        text.setTypeface(app.personal.habits.U.light());
        vbox.addView(text);
        android.widget.TextView text2 = app.personal.habits.U.text(this.a, str.toUpperCase(), 10.5f, -4273445, true);
        text2.setLetterSpacing(0.08f);
        vbox.addView(text2);
        return vbox;
    }

    private android.view.View dayCell(final app.personal.habits.Habit habit, final java.time.LocalDate localDate, java.time.LocalDate localDate2, java.time.LocalDate localDate3, app.personal.habits.Habit.Env env) {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        if (localDate.getMonthValue() == this.month.getMonthValue()) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, java.lang.String.valueOf(localDate.getDayOfMonth()), 13.0f, app.personal.habits.Pal.TEXT, false);
            text.setGravity(17);
            android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(0);
            boolean isAfter = localDate.isAfter(localDate2);
            boolean isBefore = localDate.isBefore(localDate3);
            if (isAfter || isBefore) {
                text.setTextColor(1441854714);
            } else if (habit.avoid && habit.slipped(localDate)) {
                gradientDrawable.setColor(app.personal.habits.Ring.alpha(app.personal.habits.Pal.ROSE, 85));
                gradientDrawable.setStroke(dp(1.5f), app.personal.habits.Pal.ROSE);
            } else if (habit.excused(localDate, env)) {
                gradientDrawable.setStroke(dp(1.5f), -4273445, dp(3.0f), dp(3.0f));
                text.setTextColor(-4273445);
            } else if (habit.complete(localDate)) {
                gradientDrawable.setColor(habit.color);
                text.setTextColor(app.personal.habits.Pal.INK);
            } else if (habit.value(localDate) > 0.0d) {
                gradientDrawable.setColor(app.personal.habits.Ring.alpha(habit.color, 85));
            } else if (!habit.scheduled(localDate)) {
                text.setTextColor(1441854714);
            }
            if (localDate.equals(localDate2) && !habit.complete(localDate)) {
                gradientDrawable.setStroke(dp(2.0f), habit.color);
            }
            text.setBackground(gradientDrawable);
            frameLayout.addView(text, new android.widget.FrameLayout.LayoutParams(dp(36.0f), dp(36.0f), 17));
            if (!isAfter) {
                app.personal.habits.U.tap(frameLayout, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.13
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Habit habit2 = app.personal.habits.Store.view(app.personal.habits.HabitDetailPage.this.a).habit(habit.id);
                        if (habit2 != null) {
                            if (habit2.journal) {
                                app.personal.habits.JournalDialog.show(app.personal.habits.HabitDetailPage.this.a, habit.id, localDate);
                                return;
                            }
                            if (!habit2.avoid && habit2.kind != 0) {
                                app.personal.habits.LogDialog.show(app.personal.habits.HabitDetailPage.this.a, habit.id, localDate);
                                return;
                            }
                            int max = habit2.avoid ? habit2.limit + 1 : (int) java.lang.Math.max(1.0d, habit2.dayTarget());
                            app.personal.habits.Actions.setHabitValue(app.personal.habits.HabitDetailPage.this.a, habit.id, localDate, habit2.count(localDate) + 1 > max ? 0 : r1);
                            app.personal.habits.HabitDetailPage.this.a.changed();
                        }
                    }
                });
                app.personal.habits.U.hold(frameLayout, new java.lang.Runnable() { // from class: app.personal.habits.HabitDetailPage.14
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Actions.toggleSkip(app.personal.habits.HabitDetailPage.this.a, habit.id, localDate);
                        app.personal.habits.HabitDetailPage.this.a.changed();
                    }
                });
            }
        }
        return frameLayout;
    }
}
