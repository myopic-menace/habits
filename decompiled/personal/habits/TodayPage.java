package app.personal.habits;

/* loaded from: classes.dex */
final class TodayPage {
    private final app.personal.habits.MainActivity a;

    TodayPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    private int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        java.lang.String str;
        int i;
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.Habit.Env env = data.env();
        linearLayout.addView(app.personal.habits.QuickAddBar.make(this.a, null, false), app.personal.habits.U.margins(-1, -2, 0, dp(2.0f), 0, dp(4.0f)));
        android.view.View banner = app.personal.habits.Focus.banner(this.a);
        if (banner != null) {
            linearLayout.addView(banner, app.personal.habits.U.margins(-1, -2, 0, dp(4.0f), 0, dp(4.0f)));
        }
        boolean contains = data.lowDays.contains(localDate);
        android.view.View backupWarning = backupWarning(data, localDate);
        if (backupWarning != null) {
            linearLayout.addView(backupWarning, app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        if (!data.moods.containsKey(localDate)) {
            linearLayout.addView(app.personal.habits.MindPage.moodCard(this.a, data, localDate, false), app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        android.view.View view = app.personal.habits.JournalSheets.todayCard(this.a, data, localDate, false);
        if (view != null) {
            linearLayout.addView(view, app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        if (contains) {
            linearLayout.addView(app.personal.habits.MindPage.lowBanner(this.a, data), app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        android.view.View reviewTeaser = reviewTeaser(data, localDate);
        if (reviewTeaser != null) {
            linearLayout.addView(reviewTeaser, app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int i2 = 0;
        for (int i3 : new int[]{1, 2, 3, 0}) {
            java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                if (next.scheduled(localDate) && next.tod == i3) {
                    if (!contains || next.essential) {
                        arrayList.add(next);
                    } else {
                        i2++;
                    }
                }
                i2 = i2;
            }
        }
        boolean z = false;
        java.util.Iterator<app.personal.habits.Todo> it2 = data.todos.iterator();
        while (it2.hasNext()) {
            z = it2.next().quest ? true : z;
        }
        if (!arrayList.isEmpty()) {
            int i4 = 0;
            java.util.Iterator<app.personal.habits.Habit> it3 = arrayList.iterator();
            while (true) {
                i = i4;
                if (!it3.hasNext()) {
                    break;
                } else {
                    i4 = it3.next().complete(localDate) ? i + 1 : i;
                }
            }
            linearLayout.addView(app.personal.habits.U.header(this.a, "flame", "Habits", i + "/" + arrayList.size(), app.personal.habits.Glass.ACCENT));
            linearLayout.addView(grid(arrayList, localDate, env));
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        java.util.ArrayList arrayList3 = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it4 = data.todos.iterator();
        int i5 = i2;
        while (it4.hasNext()) {
            app.personal.habits.Todo next2 = it4.next();
            if (!data.listOf(next2).checklist()) {
                if (contains && !next2.flagged) {
                    if (next2.isDue(localDate)) {
                        i5++;
                    }
                } else if (next2.isDue(localDate)) {
                    arrayList2.add(next2);
                } else if (next2.due != null && !next2.due.isAfter(localDate.plusDays(3L))) {
                    arrayList3.add(next2);
                }
            }
        }
        java.util.Collections.sort(arrayList2, app.personal.habits.TodoPage.ORDER);
        java.util.Collections.sort(arrayList3, app.personal.habits.TodoPage.ORDER);
        boolean z2 = data.lists.size() > 1;
        linearLayout.addView(app.personal.habits.U.header(this.a, "checklist", "Tasks", arrayList2.isEmpty() ? null : java.lang.String.valueOf(arrayList2.size()), app.personal.habits.Glass.ACCENT));
        if (arrayList2.isEmpty()) {
            app.personal.habits.MainActivity mainActivity = this.a;
            if (data.todos.isEmpty()) {
                str = "No tasks yet. Type one above.";
            } else if (contains) {
                str = "Nothing essential due. Rest counts too.";
            } else {
                str = !z ? "Nothing due. Enjoy the day." : "Nothing due. Up for a side quest? Tap the dice or check Anytime in To-do.";
            }
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, str, 15.0f, -4273445, false);
            text.setPadding(dp(4.0f), dp(2.0f), 0, dp(6.0f));
            linearLayout.addView(text);
        }
        java.util.Iterator it5 = arrayList2.iterator();
        while (it5.hasNext()) {
            linearLayout.addView(app.personal.habits.TodoPage.row(this.a, (app.personal.habits.Todo) it5.next(), data, localDate, z2), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
        }
        if (!arrayList3.isEmpty()) {
            linearLayout.addView(app.personal.habits.U.header(this.a, "calendar", "Coming up", null, -4273445));
            java.util.Iterator it6 = arrayList3.iterator();
            while (it6.hasNext()) {
                linearLayout.addView(app.personal.habits.TodoPage.row(this.a, (app.personal.habits.Todo) it6.next(), data, localDate, z2), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
            }
        }
        if (contains && i5 > 0) {
            android.widget.TextView text2 = app.personal.habits.U.text(this.a, i5 + (i5 == 1 ? " thing is" : " things are") + " paused for today. That's okay.", 13.0f, -4273445, false);
            text2.setGravity(17);
            text2.setPadding(dp(8.0f), dp(14.0f), dp(8.0f), 0);
            linearLayout.addView(text2);
        }
        if (arrayList.isEmpty() && data.habits.isEmpty()) {
            android.widget.TextView text3 = app.personal.habits.U.text(this.a, "Add habits from the Habits tab. They'll show up here as rings you can tap.", 13.0f, -4273445, false);
            text3.setGravity(17);
            text3.setPadding(dp(8.0f), dp(18.0f), dp(8.0f), 0);
            linearLayout.addView(text3);
        }
    }

    private android.view.View backupWarning(app.personal.habits.Store.Data data, final java.time.LocalDate localDate) {
        java.lang.String str;
        final android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(this.a);
        if (localDate.toString().equals(prefs.getString("backupNagHidden", ""))) {
            return null;
        }
        if (app.personal.habits.AutoBackup.folder(this.a) == null) {
            if (data.journal.size() + data.moods.size() < 5) {
                return null;
            }
            str = "Nothing is backed up. Uninstalling or losing the phone would lose your journal and history.";
        } else {
            long lastBackup = app.personal.habits.AutoBackup.lastBackup(this.a);
            if (lastBackup != 0 && app.personal.habits.Clock.dateOf(lastBackup).isAfter(localDate.minusDays(3L))) {
                return null;
            }
            java.lang.String lastError = app.personal.habits.AutoBackup.lastError(this.a);
            str = (lastBackup == 0 ? "Auto-backup hasn't run yet." : "Last backup was " + app.personal.habits.U.date(app.personal.habits.Clock.dateOf(lastBackup), localDate).toLowerCase() + ".") + (lastError != null ? " " + lastError : "");
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setBackground(app.personal.habits.Glass.selected(this.a, app.personal.habits.Pal.ROSE, 18.0f));
        hbox.setPadding(dp(14.0f), dp(10.0f), dp(6.0f), dp(10.0f));
        hbox.addView(app.personal.habits.Ico.view(this.a, "cloud-upload", app.personal.habits.Pal.ROSE, 20));
        android.widget.TextView text = app.personal.habits.U.text(this.a, str + "  Tap to set it up.", 13.0f, app.personal.habits.Pal.TEXT, false);
        text.setPadding(dp(12.0f), 0, dp(6.0f), 0);
        text.setLineSpacing(0.0f, 1.1f);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this.a, "x", -4273445, 32, false);
        iconButton.setContentDescription("Hide for today");
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.1
            @Override // java.lang.Runnable
            public void run() {
                prefs.edit().putString("backupNagHidden", localDate.toString()).apply();
                app.personal.habits.TodayPage.this.a.render();
            }
        });
        hbox.addView(iconButton);
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.2
            @Override // java.lang.Runnable
            public void run() {
                if (app.personal.habits.AutoBackup.folder(app.personal.habits.TodayPage.this.a) == null) {
                    app.personal.habits.TodayPage.this.a.onMenu(13);
                } else {
                    app.personal.habits.TodayPage.this.a.onMenu(11);
                }
            }
        });
        return hbox;
    }

    private android.view.View reviewTeaser(app.personal.habits.Store.Data data, final java.time.LocalDate localDate) {
        if (app.personal.habits.Review.reviewTime(data, localDate) && !localDate.toString().equals(app.personal.habits.Store.prefs(this.a).getString("reviewSeen", ""))) {
            java.util.List<app.personal.habits.Review.Line> week = app.personal.habits.Review.week(data, localDate.getDayOfWeek() == data.weekStart ? localDate.minusDays(1L) : localDate);
            if (week.size() < 2) {
                return null;
            }
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.setBackground(app.personal.habits.Glass.card(this.a, 18.0f));
            hbox.setPadding(dp(14.0f), dp(12.0f), dp(10.0f), dp(12.0f));
            hbox.addView(app.personal.habits.Ico.view(this.a, "calendar-stats", app.personal.habits.Glass.ACCENT, 20));
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setPadding(dp(12.0f), 0, 0, 0);
            vbox.addView(app.personal.habits.U.text(this.a, "Your week in review", 15.0f, app.personal.habits.Pal.TEXT, true));
            android.widget.TextView text = app.personal.habits.U.text(this.a, week.get(0).toString(), 12.5f, -4273445, false);
            text.setSingleLine(true);
            text.setEllipsize(android.text.TextUtils.TruncateAt.END);
            vbox.addView(text);
            hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
            hbox.addView(app.personal.habits.Ico.view(this.a, "chevron-right", 1727067386, 18));
            app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.3
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.prefs(app.personal.habits.TodayPage.this.a).edit().putString("reviewSeen", localDate.toString()).apply();
                    app.personal.habits.TodayPage.this.a.openTab(3);
                }
            });
            return hbox;
        }
        return null;
    }

    private android.view.View grid(java.util.List<app.personal.habits.Habit> list, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        android.widget.LinearLayout linearLayout;
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setBackground(app.personal.habits.Glass.card(this.a));
        vbox.setPadding(dp(8.0f), dp(14.0f), dp(8.0f), dp(8.0f));
        android.widget.LinearLayout linearLayout2 = null;
        int i = 0;
        while (i < list.size()) {
            if (i % 4 == 0) {
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
                hbox.setGravity(48);
                vbox.addView(hbox, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
                linearLayout = hbox;
            } else {
                linearLayout = linearLayout2;
            }
            linearLayout.addView(ringCell(list.get(i), localDate, env), app.personal.habits.U.weight(1.0f));
            i++;
            linearLayout2 = linearLayout;
        }
        int size = (4 - (list.size() % 4)) % 4;
        for (int i2 = 0; i2 < size; i2++) {
            linearLayout2.addView(new android.view.View(this.a), app.personal.habits.U.weight(1.0f));
        }
        return vbox;
    }

    private android.view.View ringCell(final app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setGravity(1);
        final app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(this.a);
        ringView.set(app.personal.habits.Ring.Look.of(habit, localDate, env));
        ringView.setContentDescription(habit.name + ", " + app.personal.habits.Glyph.plain(app.personal.habits.HabitsPage.status(habit, localDate, env)) + ". Tap to check in.");
        vbox.addView(ringView, app.personal.habits.U.lp(dp(52.0f), dp(52.0f)));
        android.widget.TextView text = app.personal.habits.U.text(this.a, habit.name, 12.0f, app.personal.habits.Pal.TEXT, false);
        text.setGravity(17);
        text.setSingleLine(true);
        text.setEllipsize(android.text.TextUtils.TruncateAt.END);
        text.setPadding(dp(2.0f), dp(6.0f), dp(2.0f), 0);
        vbox.addView(text, app.personal.habits.U.lp(-1, -2));
        final android.widget.TextView text2 = app.personal.habits.U.text(this.a, small(habit, localDate, env), 11.0f, -4273445, false);
        text2.setGravity(17);
        text2.setSingleLine(true);
        vbox.addView(text2, app.personal.habits.U.lp(-1, -2));
        app.personal.habits.U.tap(ringView, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.4
            @Override // java.lang.Runnable
            public void run() {
                if (app.personal.habits.HabitsPage.tap(app.personal.habits.TodayPage.this.a, habit, ringView, null, null)) {
                    app.personal.habits.Store.Data view = app.personal.habits.Store.view(app.personal.habits.TodayPage.this.a);
                    app.personal.habits.Actions.applyLive(view);
                    app.personal.habits.Habit habit2 = view.habit(habit.id);
                    if (habit2 != null) {
                        text2.setText(app.personal.habits.TodayPage.small(habit2, app.personal.habits.Clock.today(), view.env()));
                    }
                }
            }
        });
        app.personal.habits.U.tap(vbox, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.5
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodayPage.this.a.detailId = habit.id;
                app.personal.habits.TodayPage.this.a.render();
            }
        });
        app.personal.habits.U.hold(vbox, new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.6
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.HabitsPage.menu(app.personal.habits.TodayPage.this.a, ringView, habit);
            }
        });
        if (habit.timerStart > 0) {
            this.a.addTicker(new java.lang.Runnable() { // from class: app.personal.habits.TodayPage.7
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.Data view = app.personal.habits.Store.view(app.personal.habits.TodayPage.this.a);
                    app.personal.habits.Actions.applyLive(view);
                    app.personal.habits.Habit habit2 = view.habit(habit.id);
                    if (habit2 != null) {
                        ringView.set(app.personal.habits.Ring.Look.of(habit2, app.personal.habits.Clock.today(), view.env()));
                        text2.setText(app.personal.habits.TodayPage.small(habit2, app.personal.habits.Clock.today(), view.env()));
                    }
                }
            });
        }
        return vbox;
    }

    static java.lang.String small(app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        if (habit.timerStart > 0) {
            return "\ue006 " + app.personal.habits.Habit.minutes(habit.value(app.personal.habits.Actions.dateOf(habit.timerStart)));
        }
        if (habit.avoid) {
            if (habit.slipped(localDate)) {
                return "slipped";
            }
            int streak = habit.streak(localDate, env);
            return streak > 0 ? "\ue001 " + streak : "clean";
        }
        if (habit.sched == 3) {
            return habit.fmt(habit.weekSum(app.personal.habits.Habit.weekOf(localDate, env))) + "/" + habit.fmt(habit.goal);
        }
        if (habit.sched == 2) {
            return habit.doneInWeek(app.personal.habits.Habit.weekOf(localDate, env)) + "/" + habit.perWeek + " wk";
        }
        if (habit.kind != 0) {
            return app.personal.habits.Habit.num(habit.value(localDate)) + "/" + habit.fmt(habit.goal);
        }
        if (habit.dayTarget() > 1.0d) {
            return habit.count(localDate) + "/" + ((int) habit.dayTarget());
        }
        int streak2 = habit.streak(localDate, env);
        return streak2 > 0 ? "\ue001 " + streak2 : "";
    }
}
