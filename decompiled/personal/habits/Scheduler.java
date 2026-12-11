package app.personal.habits;

/* loaded from: classes.dex */
final class Scheduler {
    static final java.lang.String ACTION_ALARM = "app.personal.habits.ALARM";
    static final java.lang.String CHANNEL = "reminders";
    private static final long MAX_CATCH_UP = 21600000;
    private static final int MAX_NAGS = 16;
    static final java.lang.String TIMER_CHANNEL = "timers";

    private Scheduler() {
    }

    private static int lm(int i) {
        return i < app.personal.habits.Clock.dayStart ? i + 1440 : i;
    }

    private static long at(java.time.LocalDate localDate, int i) {
        return atRaw(localDate, lm(i));
    }

    private static long atRaw(java.time.LocalDate localDate, int i) {
        return localDate.atStartOfDay(java.time.ZoneId.systemDefault()).plusMinutes(i).toInstant().toEpochMilli();
    }

    static long todoAt(app.personal.habits.Todo todo) {
        if (todo.snoozeUntil > 0) {
            return todo.snoozeUntil;
        }
        if (todo.due == null || todo.time < 0) {
            return -1L;
        }
        return at(todo.due, todo.time);
    }

    static void ensureChannel(android.content.Context context) {
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
        if (notificationManager.getNotificationChannel(CHANNEL) == null) {
            android.app.NotificationChannel notificationChannel = new android.app.NotificationChannel(CHANNEL, "Reminders", 4);
            notificationChannel.setDescription("Habit and to-do reminders");
            notificationManager.createNotificationChannel(notificationChannel);
        }
        if (notificationManager.getNotificationChannel(TIMER_CHANNEL) == null) {
            android.app.NotificationChannel notificationChannel2 = new android.app.NotificationChannel(TIMER_CHANNEL, "Running timers", 2);
            notificationChannel2.setDescription("Shows while a habit timer is running");
            notificationManager.createNotificationChannel(notificationChannel2);
        }
    }

    private static final class HabitEvent {
        final long at;
        final int index;

        HabitEvent(long j, int i) {
            this.at = j;
            this.index = i;
        }
    }

    private static java.util.List<app.personal.habits.Scheduler.HabitEvent> habitEvents(app.personal.habits.Habit habit, java.time.LocalDate localDate) {
        int i;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (habit.avoid || habit.reminders.isEmpty()) {
            return arrayList;
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        java.util.Iterator<java.lang.Integer> it = habit.reminders.iterator();
        while (it.hasNext()) {
            arrayList2.add(java.lang.Integer.valueOf(lm(it.next().intValue())));
        }
        java.util.Collections.sort(arrayList2);
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= arrayList2.size()) {
                return arrayList;
            }
            int intValue = ((java.lang.Integer) arrayList2.get(i3)).intValue();
            arrayList.add(new app.personal.habits.Scheduler.HabitEvent(atRaw(localDate, intValue), i3));
            if (habit.nag > 0) {
                int intValue2 = i3 + 1 < arrayList2.size() ? ((java.lang.Integer) arrayList2.get(i3 + 1)).intValue() : app.personal.habits.Clock.dayStart + 1440;
                for (int i4 = 1; i4 <= MAX_NAGS && (i = (habit.nag * i4) + intValue) < intValue2; i4++) {
                    arrayList.add(new app.personal.habits.Scheduler.HabitEvent(atRaw(localDate, i), i3));
                }
            }
            i2 = i3 + 1;
        }
    }

    private static boolean satisfied(app.personal.habits.Habit habit, java.time.LocalDate localDate, int i, app.personal.habits.Habit.Env env) {
        if (habit.weekly()) {
            return habit.weekProgress(localDate, env) >= 0.9999d || habit.value(localDate) > 0.0d;
        }
        double dayTarget = habit.dayTarget();
        int max = java.lang.Math.max(1, habit.reminders.size());
        return habit.value(localDate) >= (habit.kind == 0 ? java.lang.Math.ceil((dayTarget * ((double) (i + 1))) / ((double) max)) : (dayTarget * ((double) (i + 1))) / ((double) max)) - 1.0E-9d;
    }

    private static java.util.List<java.lang.Long> todoEvents(app.personal.habits.Todo todo) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        long j = todoAt(todo);
        if (j >= 0) {
            arrayList.add(java.lang.Long.valueOf(j));
            if (todo.nag > 0) {
                long atRaw = atRaw(app.personal.habits.Clock.dateOf(j).plusDays(1L), app.personal.habits.Clock.dayStart);
                for (int i = 1; i <= MAX_NAGS; i++) {
                    long j2 = (todo.nag * i * 60000) + j;
                    if (j2 >= atRaw) {
                        break;
                    }
                    arrayList.add(java.lang.Long.valueOf(j2));
                }
            }
        }
        return arrayList;
    }

    static void reschedule(android.content.Context context) {
        android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(context);
        long currentTimeMillis = java.lang.System.currentTimeMillis();
        long j = prefs.getLong("lastCheck", 0L);
        if (j == 0) {
            prefs.edit().putLong("lastCheck", currentTimeMillis).apply();
            j = currentTimeMillis;
        }
        long max = java.lang.Math.max(currentTimeMillis, j);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        app.personal.habits.Habit.Env env = view.env();
        long atRaw = atRaw(app.personal.habits.Clock.dateOf(currentTimeMillis).plusDays(1L), app.personal.habits.Clock.dayStart) + 30000;
        java.time.LocalDate dateOf = app.personal.habits.Clock.dateOf(max);
        java.util.Iterator<app.personal.habits.Habit> it = view.habits.iterator();
        long j2 = atRaw;
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < 8) {
                    java.time.LocalDate plusDays = dateOf.plusDays(i2);
                    if (next.scheduled(plusDays) && !next.excused(plusDays, env)) {
                        for (app.personal.habits.Scheduler.HabitEvent habitEvent : habitEvents(next, plusDays)) {
                            if (habitEvent.at > max && habitEvent.at < j2) {
                                j2 = habitEvent.at;
                            }
                        }
                    }
                    i = i2 + 1;
                }
            }
        }
        java.util.Iterator<app.personal.habits.Todo> it2 = view.todos.iterator();
        while (it2.hasNext()) {
            java.util.Iterator<java.lang.Long> it3 = todoEvents(it2.next()).iterator();
            while (it3.hasNext()) {
                long longValue = it3.next().longValue();
                if (longValue > max && longValue < j2) {
                    j2 = longValue;
                }
            }
        }
        int i3 = 0;
        long j3 = j2;
        while (i3 < 2) {
            int i4 = 0;
            long j4 = j3;
            while (i4 < 2) {
                int i5 = i4 == 0 ? view.morningAt : view.eveningAt;
                if (i5 >= 0) {
                    long at = at(dateOf.plusDays(i3), i5);
                    if (at > max && at < j4) {
                        j4 = at;
                    }
                }
                i4++;
            }
            i3++;
            j3 = j4;
        }
        android.app.AlarmManager alarmManager = (android.app.AlarmManager) context.getSystemService(android.app.AlarmManager.class);
        android.app.PendingIntent broadcast = android.app.PendingIntent.getBroadcast(context, 1, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.ReminderReceiver.class).setAction(ACTION_ALARM), 201326592);
        try {
            if (android.os.Build.VERSION.SDK_INT < 31 || alarmManager.canScheduleExactAlarms()) {
                alarmManager.setExactAndAllowWhileIdle(0, j3, broadcast);
            } else {
                alarmManager.setAndAllowWhileIdle(0, j3, broadcast);
            }
        } catch (java.lang.SecurityException e) {
            alarmManager.setAndAllowWhileIdle(0, j3, broadcast);
        }
    }

    static void onAlarm(android.content.Context context) {
        boolean z;
        app.personal.habits.Actions.daily(context);
        android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(context);
        long currentTimeMillis = java.lang.System.currentTimeMillis();
        long max = java.lang.Math.max(prefs.getLong("lastCheck", currentTimeMillis), currentTimeMillis - MAX_CATCH_UP);
        long j = currentTimeMillis + 60000;
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        app.personal.habits.Habit.Env env = view.env();
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
        if (notificationManager.areNotificationsEnabled()) {
            ensureChannel(context);
            java.time.LocalDate dateOf = app.personal.habits.Clock.dateOf(max);
            java.time.LocalDate dateOf2 = app.personal.habits.Clock.dateOf(j);
            java.util.Iterator<app.personal.habits.Habit> it = view.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                for (java.time.LocalDate localDate = dateOf; !localDate.isAfter(dateOf2); localDate = localDate.plusDays(1L)) {
                    if (next.scheduled(localDate) && !next.excused(localDate, env)) {
                        boolean z2 = false;
                        for (app.personal.habits.Scheduler.HabitEvent habitEvent : habitEvents(next, localDate)) {
                            if (habitEvent.at > max && habitEvent.at <= j) {
                                z2 = !satisfied(next, localDate, habitEvent.index, env) ? true : z2;
                            }
                        }
                        if (z2) {
                            postHabit(context, notificationManager, next, localDate, env);
                        }
                    }
                }
            }
            java.util.Iterator<app.personal.habits.Todo> it2 = view.todos.iterator();
            while (it2.hasNext()) {
                app.personal.habits.Todo next2 = it2.next();
                if (!next2.checked) {
                    boolean z3 = false;
                    java.util.Iterator<java.lang.Long> it3 = todoEvents(next2).iterator();
                    while (true) {
                        z = z3;
                        if (!it3.hasNext()) {
                            break;
                        }
                        long longValue = it3.next().longValue();
                        if (longValue > max && longValue <= j) {
                            z = true;
                        }
                        z3 = z;
                    }
                    if (z && (next2.due == null || !next2.due.isAfter(app.personal.habits.Clock.dateOf(j)) || next2.snoozeUntil > 0)) {
                        postTodo(context, notificationManager, view, next2);
                    }
                }
            }
        }
        if (notificationManager.areNotificationsEnabled()) {
            java.time.LocalDate dateOf3 = app.personal.habits.Clock.dateOf(max);
            while (true) {
                java.time.LocalDate localDate2 = dateOf3;
                if (localDate2.isAfter(app.personal.habits.Clock.dateOf(j))) {
                    break;
                }
                app.personal.habits.Mind.Day day = view.journal.get(localDate2);
                if (view.morningAt >= 0) {
                    long at = at(localDate2, view.morningAt);
                    if (at > max && at <= j && (day == null || !day.morningDone())) {
                        postJournal(context, notificationManager, true, app.personal.habits.Mind.prompt(app.personal.habits.Mind.GRATITUDE, "morning", localDate2, 0));
                    }
                }
                if (view.eveningAt >= 0) {
                    long at2 = at(localDate2, view.eveningAt);
                    if (at2 > max && at2 <= j && (day == null || !day.evening)) {
                        postJournal(context, notificationManager, false, "Food, body, good things, people. Fill in what you feel like.");
                    }
                }
                dateOf3 = localDate2.plusDays(1L);
            }
        }
        prefs.edit().putLong("lastCheck", j).apply();
        app.personal.habits.Widgets.refreshAll(context);
        reschedule(context);
    }

    private static void postJournal(android.content.Context context, android.app.NotificationManager notificationManager, boolean z, java.lang.String str) {
        android.app.PendingIntent activity = android.app.PendingIntent.getActivity(context, z ? 7101 : 7102, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra("journal", z ? "@morning" : "@evening").addFlags(335544320), 201326592);
        notificationManager.notify(z ? 7101 : 7102, new android.app.Notification.Builder(context, CHANNEL).setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(z ? app.personal.habits.Glass.ACCENT : app.personal.habits.Pal.VIOLET).setContentTitle(z ? "Morning gratitude" : "Evening wind-down").setContentText(str).setStyle(new android.app.Notification.BigTextStyle().bigText(str)).setCategory("reminder").setAutoCancel(true).setContentIntent(activity).addAction(button(context, z ? "Write" : "Start", activity)).build());
    }

    static int habitNotifId(java.lang.String str) {
        return ("h" + str).hashCode();
    }

    static int todoNotifId(java.lang.String str) {
        return ("t" + str).hashCode();
    }

    static int timerNotifId(java.lang.String str) {
        return ("timer" + str).hashCode();
    }

    static android.app.PendingIntent action(android.content.Context context, java.lang.String str, java.lang.String str2) {
        return android.app.PendingIntent.getBroadcast(context, (str + str2).hashCode(), new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.ReminderReceiver.class).setAction(str).putExtra("item_id", str2), 201326592);
    }

    static android.app.PendingIntent open(android.content.Context context, int i, java.lang.String str) {
        return android.app.PendingIntent.getActivity(context, ("open" + str).hashCode(), new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra("tab", i).addFlags(335544320), 201326592);
    }

    static android.app.Notification.Action button(android.content.Context context, java.lang.String str, android.app.PendingIntent pendingIntent) {
        return new android.app.Notification.Action.Builder(android.graphics.drawable.Icon.createWithResource(context, app.personal.habits.R.drawable.ic_stat), str, pendingIntent).build();
    }

    private static void postHabit(android.content.Context context, android.app.NotificationManager notificationManager, app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        java.lang.String str;
        java.lang.String str2;
        android.app.PendingIntent pendingIntent;
        java.lang.String str3 = (habit.emoji.isEmpty() ? "" : habit.emoji + " ") + habit.name;
        if (habit.sched == 2) {
            str = habit.doneInWeek(app.personal.habits.Habit.weekOf(localDate, env)) + " of " + habit.perWeek + " days this week so far";
        } else if (habit.sched == 3) {
            str = habit.fmt(habit.weekSum(app.personal.habits.Habit.weekOf(localDate, env))) + " of " + habit.fmt(habit.goal) + " this week so far";
        } else if (habit.kind != 0) {
            str = habit.fmt(habit.value(localDate)) + " of " + habit.fmt(habit.goal) + " today";
        } else {
            str = habit.dayTarget() > 1.0d ? habit.count(localDate) + " of " + ((int) habit.dayTarget()) + " done today" : "Not done yet today";
        }
        if (habit.kind == 2) {
            str2 = habit.timerStart > 0 ? "Stop timer" : "Start timer";
        } else {
            str2 = habit.kind == 1 ? "+" + habit.fmt(habit.step) : habit.dayTarget() > 1.0d ? "+1" : "Done";
        }
        android.app.PendingIntent open = open(context, 1, "h" + habit.id);
        android.app.PendingIntent action = action(context, "app.personal.habits.N_HABIT_DONE", habit.id);
        boolean z = habit.breath && habit.kind == 2 && habit.timerStart == 0;
        if (habit.journal || z) {
            android.app.PendingIntent activity = android.app.PendingIntent.getActivity(context, ("write" + habit.id).hashCode(), new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra(habit.journal ? "journal" : "breathe", habit.id).addFlags(335544320), 201326592);
            str2 = habit.journal ? "Write" : "Breathe";
            if (habit.journal) {
                str = app.personal.habits.Mind.prompt(app.personal.habits.Mind.pack(habit.pack), habit.id, localDate, 0);
                if (str.isEmpty()) {
                    str = "A few lines is plenty";
                }
                pendingIntent = activity;
                open = activity;
            } else {
                pendingIntent = activity;
                open = activity;
            }
        } else {
            pendingIntent = action;
        }
        notificationManager.notify(habitNotifId(habit.id), new android.app.Notification.Builder(context, CHANNEL).setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(habit.color).setContentTitle(str3).setContentText(str).setCategory("reminder").setAutoCancel(true).setContentIntent(open).addAction(button(context, str2, pendingIntent)).build());
    }

    private static void postTodo(android.content.Context context, android.app.NotificationManager notificationManager, app.personal.habits.Store.Data data, app.personal.habits.Todo todo) {
        app.personal.habits.TodoList listOf = data.listOf(todo);
        java.lang.String str = todo.notes.isEmpty() ? listOf.name : todo.notes;
        if (!todo.subtasks.isEmpty()) {
            str = todo.subsDone() + "/" + todo.subtasks.size() + " steps · " + str;
        }
        if (todo.due != null && todo.due.isBefore(app.personal.habits.Clock.today())) {
            str = "Overdue since " + todo.due.format(java.time.format.DateTimeFormatter.ofPattern("EEE, MMM d")) + " · " + str;
        }
        notificationManager.notify(todoNotifId(todo.id), new android.app.Notification.Builder(context, CHANNEL).setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(listOf.color).setContentTitle(todo.title).setContentText(str).setCategory("reminder").setAutoCancel(true).setContentIntent(open(context, 2, "t" + todo.id)).addAction(button(context, "Done", action(context, "app.personal.habits.N_TODO_DONE", todo.id))).addAction(button(context, "Snooze 1 hr", action(context, "app.personal.habits.N_TODO_SNOOZE", todo.id))).addAction(button(context, "Tomorrow", action(context, "app.personal.habits.N_TODO_TOMORROW", todo.id))).build());
    }

    static void timerNotification(android.content.Context context, app.personal.habits.Habit habit, boolean z) {
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
        if (!z) {
            notificationManager.cancel(timerNotifId(habit.id));
        } else if (notificationManager.areNotificationsEnabled()) {
            ensureChannel(context);
            notificationManager.notify(timerNotifId(habit.id), new android.app.Notification.Builder(context, TIMER_CHANNEL).setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(habit.color).setContentTitle((habit.emoji.isEmpty() ? "" : habit.emoji + " ") + habit.name).setContentText("Timer running · goal " + habit.goalText()).setUsesChronometer(true).setWhen(habit.timerStart).setShowWhen(true).setOngoing(true).setCategory("stopwatch").setContentIntent(open(context, 1, "timer" + habit.id)).addAction(button(context, "Stop", action(context, "app.personal.habits.N_TIMER_STOP", habit.id))).build());
        }
    }
}
