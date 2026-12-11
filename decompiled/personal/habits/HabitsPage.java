package app.personal.habits;

/* loaded from: classes.dex */
final class HabitsPage {
    static final java.lang.String[] TOD_ICONS = {"clock", "sunrise", "sun", "moon"};
    private final app.personal.habits.MainActivity a;

    HabitsPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    private int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        boolean z;
        int i;
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.Habit.Env env = data.env();
        if (data.onVacation()) {
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.setPadding(dp(16.0f), dp(12.0f), dp(8.0f), dp(12.0f));
            hbox.setBackground(app.personal.habits.Glass.selected(this.a, app.personal.habits.Glass.ACCENT, 20.0f));
            hbox.addView(app.personal.habits.Ico.view(this.a, "beach", app.personal.habits.Glass.ACCENT, 20));
            android.widget.TextView text = app.personal.habits.U.text(this.a, "Vacation mode is on. Streaks are paused.", 14.0f, app.personal.habits.Pal.TEXT, false);
            text.setPadding(dp(10.0f), 0, 0, 0);
            hbox.addView(text, app.personal.habits.U.weight(1.0f));
            android.widget.TextView text2 = app.personal.habits.U.text(this.a, "END", 13.0f, app.personal.habits.Glass.ACCENT, true);
            text2.setLetterSpacing(0.08f);
            text2.setPadding(dp(12.0f), dp(6.0f), dp(12.0f), dp(6.0f));
            app.personal.habits.U.tap(text2, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.HabitsPage.this.a);
                    load.setVacation(false, app.personal.habits.Clock.today());
                    app.personal.habits.Store.save(app.personal.habits.HabitsPage.this.a, load);
                    app.personal.habits.HabitsPage.this.a.changed();
                }
            });
            hbox.addView(text2);
            linearLayout.addView(hbox, app.personal.habits.U.margins(-1, -2, 0, dp(4.0f), 0, dp(6.0f)));
        }
        if (data.habits.isEmpty()) {
            android.widget.TextView text3 = app.personal.habits.U.text(this.a, "No habits yet.\n\nTap + to add one: something to do every day or a few times a week, an amount (water, push-ups), time spent (reading), or something to avoid, which counts up on its own.", 15.0f, -4273445, false);
            text3.setLineSpacing(0.0f, 1.15f);
            text3.setPadding(dp(4.0f), dp(24.0f), dp(4.0f), 0);
            linearLayout.addView(text3);
            return;
        }
        if (this.a.reorder) {
            android.widget.TextView text4 = app.personal.habits.U.text(this.a, "Drag the handles to reorder. Widgets and Today follow this order.", 13.0f, -4273445, false);
            text4.setPadding(dp(4.0f), dp(4.0f), 0, dp(10.0f));
            linearLayout.addView(text4);
            app.personal.habits.DragList dragList = new app.personal.habits.DragList(this.a);
            java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                android.view.View[] reorderRow = reorderRow(next, data);
                dragList.add(reorderRow[0], reorderRow[1], next.id, cardLp());
            }
            dragList.setOnReorder(new app.personal.habits.DragList.OnReorder() { // from class: app.personal.habits.HabitsPage.2
                @Override // app.personal.habits.DragList.OnReorder
                public void onReorder(java.util.List<java.lang.String> list) {
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.HabitsPage.this.a);
                    java.util.ArrayList arrayList = new java.util.ArrayList();
                    java.util.Iterator<java.lang.String> it2 = list.iterator();
                    while (it2.hasNext()) {
                        app.personal.habits.Habit habit = load.habit(it2.next());
                        if (habit != null) {
                            arrayList.add(habit);
                        }
                    }
                    java.util.Iterator<app.personal.habits.Habit> it3 = load.habits.iterator();
                    while (it3.hasNext()) {
                        app.personal.habits.Habit next2 = it3.next();
                        if (!arrayList.contains(next2)) {
                            arrayList.add(next2);
                        }
                    }
                    load.habits.clear();
                    load.habits.addAll(arrayList);
                    app.personal.habits.Store.save(app.personal.habits.HabitsPage.this.a, load);
                    app.personal.habits.Actions.changed(app.personal.habits.HabitsPage.this.a);
                }
            });
            linearLayout.addView(dragList);
            return;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (int i2 = 0; i2 < 4; i2++) {
            arrayList.add(new java.util.ArrayList());
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        boolean z2 = false;
        java.util.Iterator<app.personal.habits.Habit> it2 = data.habits.iterator();
        while (true) {
            z = z2;
            if (!it2.hasNext()) {
                break;
            }
            app.personal.habits.Habit next2 = it2.next();
            if (next2.scheduled(localDate)) {
                ((java.util.List) arrayList.get(java.lang.Math.max(0, java.lang.Math.min(3, next2.tod)))).add(next2);
            } else {
                arrayList2.add(next2);
            }
            z2 = next2.tod != 0 ? true : z;
        }
        for (int i3 : new int[]{1, 2, 3, 0}) {
            java.util.List list = (java.util.List) arrayList.get(i3);
            if (!list.isEmpty()) {
                if (z) {
                    int i4 = 0;
                    java.util.Iterator it3 = list.iterator();
                    while (true) {
                        i = i4;
                        if (!it3.hasNext()) {
                            break;
                        } else {
                            i4 = ((app.personal.habits.Habit) it3.next()).complete(localDate) ? i + 1 : i;
                        }
                    }
                    linearLayout.addView(app.personal.habits.U.header(this.a, TOD_ICONS[i3], app.personal.habits.Habit.todName(i3), i + "/" + list.size(), app.personal.habits.Glass.ACCENT));
                }
                java.util.Iterator it4 = list.iterator();
                while (it4.hasNext()) {
                    linearLayout.addView(card((app.personal.habits.Habit) it4.next(), localDate, env, false), cardLp());
                }
            }
        }
        if (!arrayList2.isEmpty()) {
            linearLayout.addView(app.personal.habits.U.header(this.a, "calendar", "Not today", null, -4273445));
            java.util.Iterator it5 = arrayList2.iterator();
            while (it5.hasNext()) {
                linearLayout.addView(card((app.personal.habits.Habit) it5.next(), localDate, env, true), cardLp());
            }
        }
        android.widget.TextView text5 = app.personal.habits.U.text(this.a, "Tap a ring to check in · tap a habit for stats · long-press for more", 12.0f, -4273445, false);
        text5.setGravity(17);
        text5.setPadding(0, dp(12.0f), 0, 0);
        linearLayout.addView(text5);
    }

    private android.widget.LinearLayout.LayoutParams cardLp() {
        return app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(10.0f));
    }

    static java.lang.String status(app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        java.lang.String str;
        if (env.vacation(localDate)) {
            str = "On vacation";
        } else if (habit.skips.contains(localDate)) {
            str = "Skipped today";
        } else if (!habit.essential && env.lowDay(localDate)) {
            str = "Paused · low day";
        } else if (habit.avoid) {
            int count = habit.count(localDate);
            if (habit.slipped(localDate)) {
                str = habit.limit == 0 ? "Slipped today" : count + " today · over your " + habit.limit;
            } else {
                str = habit.limit > 0 ? count + " of " + habit.limit + " allowed today" : "Clean today";
            }
        } else if (habit.sched == 2) {
            str = habit.doneInWeek(app.personal.habits.Habit.weekOf(localDate, env)) + " of " + habit.perWeek + " days this week";
        } else if (habit.sched == 3) {
            str = habit.fmt(habit.weekSum(app.personal.habits.Habit.weekOf(localDate, env))) + " of " + habit.fmt(habit.goal) + " this week";
        } else if (!habit.scheduled(localDate)) {
            str = "Not scheduled today";
        } else if (habit.journal) {
            app.personal.habits.Mind.Entry entry = habit.entries.get(localDate);
            str = habit.complete(localDate) ? "Written today" : (entry == null || entry.isEmpty()) ? "Not written yet" : entry.filled() + " of " + habit.lines + " lines today";
        } else if (habit.kind != 0) {
            str = habit.fmt(habit.value(localDate)) + " of " + habit.fmt(habit.goal) + " today";
        } else if (habit.dayTarget() > 1.0d) {
            str = habit.count(localDate) + " of " + ((int) habit.dayTarget()) + " today";
        } else {
            str = habit.complete(localDate) ? "Done today" : "Not done yet";
        }
        if (habit.timerStart > 0) {
            str = "\ue006 Timing · " + str;
        }
        int streak = habit.streak(localDate, env);
        return streak > 0 ? str + "  ·  \ue001 " + streak + " " + habit.unit(streak) : str;
    }

    static boolean tap(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.Habit habit, app.personal.habits.Ring.RingView ringView, android.widget.TextView textView, android.widget.LinearLayout linearLayout) {
        java.lang.String str;
        final java.time.LocalDate localDate = app.personal.habits.Clock.today();
        if (habit.journal) {
            app.personal.habits.JournalDialog.show(mainActivity, habit.id, localDate);
            return false;
        }
        if (habit.breath && habit.kind == 2 && habit.timerStart == 0) {
            app.personal.habits.Breathe.show(mainActivity, habit.id);
            return false;
        }
        if (habit.avoid) {
            if (habit.limit > 0 && habit.count(localDate) > habit.limit) {
                mainActivity.toast("Already over today's allowance. Long-press to adjust.");
                return false;
            }
            if (habit.limit == 0) {
                str = (habit.slipped(localDate) ? "Slip removed · " : "Slip logged · ") + habit.name;
            } else {
                str = "Logged " + (habit.count(localDate) + 1) + " today · " + habit.name;
            }
            mainActivity.undoable(str, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.3
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.tapHabit(app.personal.habits.MainActivity.this, habit.id, localDate);
                }
            });
            return true;
        }
        if (habit.kind == 2) {
            if (habit.timerStart == 0) {
                mainActivity.askNotificationPermission();
            }
            app.personal.habits.Actions.tapHabit(mainActivity, habit.id, localDate);
            ringView.performHapticFeedback(16);
            mainActivity.changed();
            return true;
        }
        if (!app.personal.habits.Actions.tapHabit(mainActivity, habit.id, localDate)) {
            mainActivity.toast("Goal reached for today. Long-press to adjust.");
            return false;
        }
        ringView.performHapticFeedback(16);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.Actions.applyLive(view);
        app.personal.habits.Habit habit2 = view.habit(habit.id);
        if (habit2 == null) {
            return true;
        }
        app.personal.habits.Habit.Env env = view.env();
        ringView.animateTo(app.personal.habits.Ring.Look.of(habit2, localDate, env));
        if (textView != null) {
            textView.setText(status(habit2, localDate, env));
        }
        if (linearLayout != null) {
            bindDots(mainActivity, linearLayout, habit2, localDate, env);
        }
        app.personal.habits.Actions.changed(mainActivity);
        return true;
    }

    private android.view.View card(final app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env, boolean z) {
        final android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setPadding(dp(14.0f), dp(14.0f), dp(14.0f), dp(14.0f));
        hbox.setBackground(app.personal.habits.Glass.card(this.a));
        if (z) {
            hbox.setAlpha(0.55f);
        }
        final app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(this.a);
        ringView.set(app.personal.habits.Ring.Look.of(habit, localDate, env));
        ringView.setContentDescription("Check in " + habit.name);
        hbox.addView(ringView, app.personal.habits.U.lp(dp(54.0f), dp(54.0f)));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(14.0f), 0, 0, 0);
        android.widget.TextView text = app.personal.habits.U.text(this.a, habit.name, 17.0f, app.personal.habits.Pal.TEXT, true);
        text.setSingleLine(true);
        text.setEllipsize(android.text.TextUtils.TruncateAt.END);
        vbox.addView(text);
        final android.widget.TextView text2 = app.personal.habits.U.text(this.a, status(habit, localDate, env), 13.0f, -4273445, false);
        text2.setPadding(0, dp(2.0f), 0, 0);
        vbox.addView(text2);
        final android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(this.a);
        hbox2.setPadding(0, dp(8.0f), 0, 0);
        bindDots(this.a, hbox2, habit, localDate, env);
        vbox.addView(hbox2);
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        if (habit.kind == 2 && !habit.avoid) {
            hbox.addView(app.personal.habits.Ico.view(this.a, habit.timerStart > 0 ? "player-stop" : "player-play", habit.color, 22));
        }
        app.personal.habits.U.tap(ringView, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.4
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.tap(app.personal.habits.HabitsPage.this.a, habit, ringView, text2, hbox2);
            }
        });
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.5
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.this.a.detailId = habit.id;
                app.personal.habits.HabitsPage.this.a.render();
            }
        });
        app.personal.habits.U.hold(hbox, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.6
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.menu(app.personal.habits.HabitsPage.this.a, hbox, habit);
            }
        });
        if (habit.timerStart > 0) {
            this.a.addTicker(new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.7
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.Data view = app.personal.habits.Store.view(app.personal.habits.HabitsPage.this.a);
                    app.personal.habits.Actions.applyLive(view);
                    app.personal.habits.Habit habit2 = view.habit(habit.id);
                    if (habit2 != null) {
                        java.time.LocalDate localDate2 = app.personal.habits.Clock.today();
                        ringView.set(app.personal.habits.Ring.Look.of(habit2, localDate2, view.env()));
                        text2.setText(app.personal.habits.HabitsPage.status(habit2, localDate2, view.env()));
                    }
                }
            });
        }
        return hbox;
    }

    static void bindDots(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        linearLayout.removeAllViews();
        java.time.LocalDate floor = habit.floor(localDate);
        for (int i = 6; i >= 0; i--) {
            java.time.LocalDate minusDays = localDate.minusDays(i);
            android.view.View view = new android.view.View(mainActivity);
            android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
            gradientDrawable.setShape(1);
            if (minusDays.isBefore(floor)) {
                gradientDrawable.setColor(0);
                gradientDrawable.setStroke(app.personal.habits.U.dp(mainActivity, 1.0f), 785641463);
            } else if (habit.avoid && habit.slipped(minusDays)) {
                gradientDrawable.setColor(app.personal.habits.Pal.ROSE);
            } else if (habit.excused(minusDays, env)) {
                gradientDrawable.setColor(0);
                gradientDrawable.setStroke(app.personal.habits.U.dp(mainActivity, 1.0f), -4273445);
            } else if (habit.complete(minusDays)) {
                gradientDrawable.setColor(habit.color);
            } else if (habit.value(minusDays) > 0.0d) {
                gradientDrawable.setColor(app.personal.habits.Ring.alpha(habit.color, 102));
            } else if (!habit.scheduled(minusDays)) {
                gradientDrawable.setColor(0);
                gradientDrawable.setStroke(app.personal.habits.U.dp(mainActivity, 1.0f), 785641463);
            } else {
                gradientDrawable.setColor(785641463);
            }
            view.setBackground(gradientDrawable);
            android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 9.0f), app.personal.habits.U.dp(mainActivity, 9.0f));
            lp.rightMargin = app.personal.habits.U.dp(mainActivity, 5.0f);
            linearLayout.addView(view, lp);
        }
    }

    static void menu(final app.personal.habits.MainActivity mainActivity, android.view.View view, final app.personal.habits.Habit habit) {
        final java.time.LocalDate localDate = app.personal.habits.Clock.today();
        android.widget.PopupMenu popupMenu = new android.widget.PopupMenu(mainActivity, view);
        android.view.Menu menu = popupMenu.getMenu();
        if (habit.journal) {
            menu.add(0, 9, 0, habit.entries.containsKey(localDate) ? "Edit today's entry" : "Write today's entry");
        } else if (habit.avoid) {
            menu.add(0, 1, 0, "Log a slip");
            if (habit.count(localDate) > 0) {
                menu.add(0, 2, 1, "Remove a slip");
            }
        } else if (habit.kind == 2) {
            if (habit.breath && habit.timerStart == 0) {
                menu.add(0, 10, 0, "Breathe now");
            }
            menu.add(0, 7, 0, habit.timerStart > 0 ? "Stop timer" : "Start timer");
            menu.add(0, 8, 1, "Add time…");
        } else if (habit.kind == 1) {
            menu.add(0, 8, 0, "Log amount…");
            if (habit.value(localDate) > 0.0d) {
                menu.add(0, 2, 1, "−" + habit.fmt(habit.step) + " today");
            }
        } else {
            if (habit.dayTarget() > 1.0d && habit.count(localDate) < habit.dayTarget()) {
                menu.add(0, 1, 0, "+1 today");
            }
            if (habit.count(localDate) > 0) {
                menu.add(0, 2, 1, habit.dayTarget() > 1.0d ? "−1 today" : "Uncheck today");
            }
        }
        menu.add(0, 3, 2, habit.skips.contains(localDate) ? "Unskip today" : "Skip today (keeps streak)");
        menu.add(0, 4, 3, "Stats & history");
        menu.add(0, 5, 4, "Edit");
        menu.add(0, 6, 5, "Delete");
        popupMenu.setOnMenuItemClickListener(new android.widget.PopupMenu.OnMenuItemClickListener() { // from class: app.personal.habits.HabitsPage.8
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Code restructure failed: missing block: B:3:0x0008, code lost:
            
                return true;
             */
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public boolean onMenuItemClick(android.view.MenuItem r8) {
                /*
                    r7 = this;
                    r6 = 1
                    int r0 = r8.getItemId()
                    switch(r0) {
                        case 1: goto L1f;
                        case 2: goto L32;
                        case 3: goto L57;
                        case 4: goto L68;
                        case 5: goto L76;
                        case 6: goto L80;
                        case 7: goto L88;
                        case 8: goto L9a;
                        case 9: goto L9;
                        case 10: goto L15;
                        default: goto L8;
                    }
                L8:
                    return r6
                L9:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    java.time.LocalDate r2 = r3
                    app.personal.habits.JournalDialog.show(r0, r1, r2)
                    goto L8
                L15:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    app.personal.habits.Breathe.show(r0, r1)
                    goto L8
                L1f:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    java.time.LocalDate r2 = r3
                    r4 = 4607182418800017408(0x3ff0000000000000, double:1.0)
                    app.personal.habits.Actions.addHabitValue(r0, r1, r2, r4)
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    r0.changed()
                    goto L8
                L32:
                    app.personal.habits.MainActivity r2 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r0 = r2
                    java.lang.String r3 = r0.id
                    java.time.LocalDate r4 = r3
                    app.personal.habits.Habit r0 = r2
                    int r0 = r0.kind
                    if (r0 != r6) goto L54
                    app.personal.habits.Habit r0 = r2
                    boolean r0 = r0.avoid
                    if (r0 != 0) goto L54
                    app.personal.habits.Habit r0 = r2
                    double r0 = r0.step
                    double r0 = -r0
                L4b:
                    app.personal.habits.Actions.addHabitValue(r2, r3, r4, r0)
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    r0.changed()
                    goto L8
                L54:
                    r0 = -4616189618054758400(0xbff0000000000000, double:-1.0)
                    goto L4b
                L57:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    java.time.LocalDate r2 = r3
                    app.personal.habits.Actions.toggleSkip(r0, r1, r2)
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    r0.changed()
                    goto L8
                L68:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    r0.detailId = r1
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    r0.render()
                    goto L8
                L76:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    app.personal.habits.HabitEditor.show(r0, r1)
                    goto L8
                L80:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    app.personal.habits.HabitsPage.confirmDelete(r0, r1)
                    goto L8
                L88:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    java.time.LocalDate r2 = r3
                    app.personal.habits.Actions.tapHabit(r0, r1, r2)
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    r0.changed()
                    goto L8
                L9a:
                    app.personal.habits.MainActivity r0 = app.personal.habits.MainActivity.this
                    app.personal.habits.Habit r1 = r2
                    java.lang.String r1 = r1.id
                    java.time.LocalDate r2 = r3
                    app.personal.habits.LogDialog.show(r0, r1, r2)
                    goto L8
                */
                throw new UnsupportedOperationException("Method not decompiled: app.personal.habits.HabitsPage.AnonymousClass8.onMenuItemClick(android.view.MenuItem):boolean");
            }
        });
        popupMenu.show();
    }

    static void confirmDelete(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.Habit habit) {
        mainActivity.undoable("Deleted · " + habit.name, new java.lang.Runnable() { // from class: app.personal.habits.HabitsPage.9
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.MainActivity.this);
                app.personal.habits.Habit habit2 = load.habit(habit.id);
                if (habit2 != null) {
                    if (habit2.timerStart > 0) {
                        app.personal.habits.Scheduler.timerNotification(app.personal.habits.MainActivity.this, habit2, false);
                    }
                    load.habits.remove(habit2);
                }
                app.personal.habits.Store.save(app.personal.habits.MainActivity.this, load);
                if (habit.id.equals(app.personal.habits.MainActivity.this.detailId)) {
                    app.personal.habits.MainActivity.this.detailId = null;
                }
            }
        });
    }

    private android.view.View[] reorderRow(app.personal.habits.Habit habit, app.personal.habits.Store.Data data) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setPadding(dp(14.0f), dp(10.0f), dp(6.0f), dp(10.0f));
        hbox.setBackground(app.personal.habits.Glass.card(this.a));
        app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(this.a);
        app.personal.habits.Ring.Look of = app.personal.habits.Ring.Look.of(habit, app.personal.habits.Clock.today(), data.env());
        of.done = false;
        of.slipped = false;
        of.running = false;
        of.progress = 0.0f;
        ringView.set(of);
        hbox.addView(ringView, app.personal.habits.U.lp(dp(36.0f), dp(36.0f)));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(12.0f), 0, 0, 0);
        vbox.addView(app.personal.habits.U.text(this.a, habit.name, 16.0f, app.personal.habits.Pal.TEXT, true));
        vbox.addView(app.personal.habits.U.text(this.a, app.personal.habits.Habit.todName(habit.tod) + " · " + habit.scheduleText(data.weekStart), 12.0f, -4273445, false));
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        android.widget.ImageView view = app.personal.habits.Ico.view(this.a, "grip-vertical", -4273445, 24);
        view.setLayoutParams(app.personal.habits.U.lp(dp(44.0f), dp(44.0f)));
        view.setPadding(dp(10.0f), dp(10.0f), dp(10.0f), dp(10.0f));
        hbox.addView(view);
        return new android.view.View[]{hbox, view};
    }
}
