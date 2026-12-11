package app.personal.habits;

/* loaded from: classes.dex */
final class Roll {
    private static final java.util.Random RND = new java.util.Random();
    private static java.lang.String lastPick;

    private Roll() {
    }

    static final class Pick {
        app.personal.habits.Habit h;
        app.personal.habits.Todo t;

        Pick() {
        }

        java.lang.String key() {
            return this.h != null ? "h" + this.h.id : "t" + this.t.id;
        }
    }

    static java.util.List<app.personal.habits.Roll.Pick> candidates(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        app.personal.habits.Habit.Env env = data.env();
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (app.personal.habits.Auto.rollable(next, localDate, env)) {
                app.personal.habits.Roll.Pick pick = new app.personal.habits.Roll.Pick();
                pick.h = next;
                arrayList.add(pick);
            }
        }
        java.util.Iterator<app.personal.habits.Todo> it2 = data.todos.iterator();
        while (it2.hasNext()) {
            app.personal.habits.Todo next2 = it2.next();
            if (app.personal.habits.Auto.rollable(data, next2, localDate)) {
                app.personal.habits.Roll.Pick pick2 = new app.personal.habits.Roll.Pick();
                pick2.t = next2;
                arrayList.add(pick2);
            }
        }
        return arrayList;
    }

    static void show(final app.personal.habits.MainActivity mainActivity) {
        final java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.Actions.applyLive(view);
        final java.util.List<app.personal.habits.Roll.Pick> candidates = candidates(view, localDate);
        if (candidates.isEmpty()) {
            mainActivity.toast("Nothing to pick from. Add a side quest task, like a Duolingo lesson.");
            return;
        }
        final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setGravity(1);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 6.0f));
        final app.personal.habits.Roll.Pick[] pickArr = {pick(candidates, null)};
        bind(mainActivity, vbox, view, pickArr[0], localDate);
        final android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setView(vbox).setPositiveButton("Done", (android.content.DialogInterface.OnClickListener) null).setNeutralButton(candidates.size() > 1 ? "Another" : null, (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Not now", (android.content.DialogInterface.OnClickListener) null).create();
        create.show();
        create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.Roll.1
            @Override // android.view.View.OnClickListener
            public void onClick(android.view.View view2) {
                create.dismiss();
                app.personal.habits.Roll.done(mainActivity, pickArr[0], localDate);
            }
        });
        if (candidates.size() > 1) {
            create.getButton(-3).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.Roll.2
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view2) {
                    pickArr[0] = app.personal.habits.Roll.pick(candidates, pickArr[0]);
                    view2.performHapticFeedback(4);
                    app.personal.habits.Roll.bind(mainActivity, vbox, app.personal.habits.Store.view(mainActivity), pickArr[0], localDate);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static app.personal.habits.Roll.Pick pick(java.util.List<app.personal.habits.Roll.Pick> list, app.personal.habits.Roll.Pick pick) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (app.personal.habits.Roll.Pick pick2 : list) {
            if (pick == null || !pick2.key().equals(pick.key())) {
                if (pick != null || list.size() <= 1 || !pick2.key().equals(lastPick)) {
                    arrayList.add(pick2);
                }
            }
        }
        if (!arrayList.isEmpty()) {
            list = arrayList;
        }
        app.personal.habits.Roll.Pick pick3 = list.get(RND.nextInt(list.size()));
        lastPick = pick3.key();
        return pick3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void bind(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data, app.personal.habits.Roll.Pick pick, java.time.LocalDate localDate) {
        java.lang.String str;
        java.lang.String str2;
        java.lang.String str3;
        int i;
        java.lang.String str4;
        linearLayout.removeAllViews();
        app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(mainActivity);
        if (pick.h != null) {
            app.personal.habits.Habit habit = data.habit(pick.h.id);
            if (habit == null) {
                habit = pick.h;
            }
            int i2 = habit.color;
            app.personal.habits.Ring.Look of = app.personal.habits.Ring.Look.of(habit, localDate, data.env());
            of.done = false;
            of.badge = 0;
            ringView.set(of);
            str2 = app.personal.habits.HabitsPage.status(habit, localDate, data.env());
            str3 = "HABIT";
            i = i2;
        } else {
            app.personal.habits.Todo todo = pick.t;
            app.personal.habits.TodoList listOf = data.listOf(todo);
            int lighten = listOf.checklist() ? app.personal.habits.U.lighten(listOf.color) : app.personal.habits.Glass.ACCENT;
            app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(lighten);
            if (todo.quest) {
                str = "sword";
            } else {
                str = todo.flagged ? "flag" : "checklist";
            }
            plain.icon = str;
            ringView.set(plain);
            if (todo.quest) {
                app.personal.habits.Todo doVar = data.todo(todo.id);
                int questToday = doVar == null ? 0 : doVar.questToday(localDate);
                if (questToday == 0) {
                    str4 = "Whenever you're up for it";
                } else {
                    str4 = questToday == 1 ? "Done once today" : "Done " + questToday + "× today";
                }
                str2 = str4;
                str3 = "SIDE QUEST";
                i = lighten;
            } else {
                java.lang.String str5 = "TASK · " + listOf.name.toUpperCase();
                str2 = todo.overdue(localDate) ? "Overdue · " + app.personal.habits.U.date(todo.due, localDate) : todo.due == null ? "Anytime" : "Due today";
                str3 = str5;
                i = lighten;
            }
        }
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, "HOW ABOUT…", 11.5f, -4273445, true);
        text.setLetterSpacing(0.1f);
        text.setGravity(17);
        linearLayout.addView(text, app.personal.habits.U.lp(-1, -2));
        linearLayout.addView(ringView, app.personal.habits.U.margins(app.personal.habits.U.dp(mainActivity, 76.0f), app.personal.habits.U.dp(mainActivity, 76.0f), 0, app.personal.habits.U.dp(mainActivity, 14.0f), 0, app.personal.habits.U.dp(mainActivity, 12.0f)));
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, str3, 11.5f, i, true);
        text2.setLetterSpacing(0.08f);
        text2.setGravity(17);
        linearLayout.addView(text2, app.personal.habits.U.lp(-1, -2));
        android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, pick.h != null ? pick.h.name : pick.t.title, 24.0f, app.personal.habits.Pal.TEXT, false);
        text3.setTypeface(app.personal.habits.U.light());
        text3.setGravity(17);
        text3.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, app.personal.habits.U.dp(mainActivity, 4.0f));
        linearLayout.addView(text3, app.personal.habits.U.lp(-1, -2));
        android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, str2, 13.0f, -4273445, false);
        text4.setGravity(17);
        linearLayout.addView(text4, app.personal.habits.U.lp(-1, -2));
        ringView.pop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void done(final app.personal.habits.MainActivity mainActivity, app.personal.habits.Roll.Pick pick, final java.time.LocalDate localDate) {
        if (pick.t != null) {
            app.personal.habits.TodoPage.complete(mainActivity, pick.t);
            return;
        }
        final app.personal.habits.Habit habit = pick.h;
        if (habit.journal) {
            app.personal.habits.JournalDialog.show(mainActivity, habit.id, localDate);
            return;
        }
        if (habit.breath && habit.kind == 2) {
            app.personal.habits.Breathe.show(mainActivity, habit.id);
            return;
        }
        if (habit.kind == 2) {
            mainActivity.askNotificationPermission();
            app.personal.habits.Actions.tapHabit(mainActivity, habit.id, localDate);
            mainActivity.changed();
            mainActivity.toast("Timer started · " + habit.name);
            return;
        }
        if (habit.kind == 1) {
            app.personal.habits.LogDialog.show(mainActivity, habit.id, localDate);
        } else {
            mainActivity.undoable("Done · " + habit.name, new java.lang.Runnable() { // from class: app.personal.habits.Roll.3
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.tapHabit(app.personal.habits.MainActivity.this, habit.id, localDate);
                }
            });
        }
    }
}
