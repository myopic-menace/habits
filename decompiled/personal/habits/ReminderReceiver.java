package app.personal.habits;

/* loaded from: classes.dex */
public class ReminderReceiver extends android.content.BroadcastReceiver {
    static final java.lang.String ACTION_HABIT_DONE = "app.personal.habits.N_HABIT_DONE";
    static final java.lang.String ACTION_TIMER_STOP = "app.personal.habits.N_TIMER_STOP";
    static final java.lang.String ACTION_TODO_DONE = "app.personal.habits.N_TODO_DONE";
    static final java.lang.String ACTION_TODO_SNOOZE = "app.personal.habits.N_TODO_SNOOZE";
    static final java.lang.String ACTION_TODO_TOMORROW = "app.personal.habits.N_TODO_TOMORROW";
    static final java.lang.String EXTRA_ID = "item_id";

    @Override // android.content.BroadcastReceiver
    public void onReceive(android.content.Context context, android.content.Intent intent) {
        java.lang.String stringExtra;
        android.app.NotificationManager notificationManager;
        java.time.LocalDate localDate;
        java.lang.String action = intent.getAction();
        if (action != null) {
            stringExtra = intent.getStringExtra(EXTRA_ID);
            notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
            localDate = app.personal.habits.Clock.today();
            switch (action) {
                case "app.personal.habits.ALARM":
                    app.personal.habits.Scheduler.onAlarm(context);
                    final boolean due = app.personal.habits.AutoBackup.due(context);
                    final boolean z = app.personal.habits.Obsidian.folder(context) != null && java.lang.System.currentTimeMillis() - app.personal.habits.Obsidian.lastExport(context) > 3600000;
                    if (due || z) {
                        final android.content.BroadcastReceiver.PendingResult goAsync = goAsync();
                        final android.content.Context applicationContext = context.getApplicationContext();
                        new java.lang.Thread(new java.lang.Runnable() { // from class: app.personal.habits.ReminderReceiver.1
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    if (due) {
                                        app.personal.habits.AutoBackup.backupSync(applicationContext);
                                    }
                                    if (z) {
                                        app.personal.habits.Obsidian.exportSync(applicationContext);
                                    }
                                } finally {
                                    goAsync.finish();
                                }
                            }
                        }, "auto-backup").start();
                        return;
                    }
                    return;
                case "app.personal.habits.N_HABIT_DONE":
                    if (stringExtra != null) {
                        app.personal.habits.Habit habit = app.personal.habits.Store.view(context).habit(stringExtra);
                        if (habit != null && (habit.kind == 2 || !habit.complete(localDate) || habit.kind == 1)) {
                            app.personal.habits.Actions.tapHabit(context, stringExtra, localDate);
                        }
                        notificationManager.cancel(app.personal.habits.Scheduler.habitNotifId(stringExtra));
                        break;
                    } else {
                        return;
                    }
                    break;
                case "app.personal.habits.FOCUS_ALARM":
                    app.personal.habits.Focus.onAlarm(context);
                    app.personal.habits.Widgets.refreshAll(context);
                    return;
                case "app.personal.habits.N_FOCUS_SKIP":
                    app.personal.habits.Focus.skip(context);
                    return;
                case "app.personal.habits.N_FOCUS_STOP":
                    app.personal.habits.Focus.stop(context);
                    return;
                case "app.personal.habits.N_TIMER_STOP":
                    if (stringExtra != null) {
                        app.personal.habits.Actions.stopTimer(context, stringExtra);
                        break;
                    } else {
                        return;
                    }
                case "app.personal.habits.N_TODO_DONE":
                    if (stringExtra != null) {
                        app.personal.habits.Actions.completeTodo(context, stringExtra, localDate);
                        notificationManager.cancel(app.personal.habits.Scheduler.todoNotifId(stringExtra));
                        break;
                    } else {
                        return;
                    }
                case "app.personal.habits.N_TODO_SNOOZE":
                    if (stringExtra != null) {
                        app.personal.habits.Actions.snoozeTodo(context, stringExtra, java.lang.System.currentTimeMillis() + 3600000);
                        notificationManager.cancel(app.personal.habits.Scheduler.todoNotifId(stringExtra));
                        break;
                    } else {
                        return;
                    }
                case "app.personal.habits.N_TODO_TOMORROW":
                    if (stringExtra != null) {
                        app.personal.habits.Actions.moveTodo(context, stringExtra, localDate.plusDays(1L));
                        notificationManager.cancel(app.personal.habits.Scheduler.todoNotifId(stringExtra));
                        break;
                    } else {
                        return;
                    }
                default:
                    java.util.Iterator<app.personal.habits.Habit> it = app.personal.habits.Store.view(context).habits.iterator();
                    while (it.hasNext()) {
                        app.personal.habits.Habit next = it.next();
                        if (next.timerStart > 0) {
                            app.personal.habits.Scheduler.timerNotification(context, next, true);
                        }
                    }
                    app.personal.habits.Focus.restore(context);
                    break;
            }
            app.personal.habits.Actions.changed(context);
            app.personal.habits.Store.flush();
        }
    }
}
