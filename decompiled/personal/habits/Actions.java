package app.personal.habits;

/* loaded from: classes.dex */
final class Actions {
    private Actions() {
    }

    static java.time.LocalDate dateOf(long j) {
        return app.personal.habits.Clock.dateOf(j);
    }

    static void applyLive(app.personal.habits.Store.Data data) {
        long currentTimeMillis = java.lang.System.currentTimeMillis();
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (next.kind == 2 && next.timerStart > 0 && currentTimeMillis > next.timerStart) {
                next.setLive(dateOf(next.timerStart), (currentTimeMillis - next.timerStart) / 60000.0d);
            } else {
                next.setLive(null, 0.0d);
            }
        }
    }

    static boolean tapHabit(android.content.Context context, java.lang.String str, java.time.LocalDate localDate) {
        boolean z;
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit == null) {
                z = false;
            } else if (habit.journal) {
                z = false;
            } else if (!habit.avoid && habit.kind == 2) {
                toggleTimer(context, load, habit);
                z = true;
            } else {
                double value = habit.value(localDate);
                if (habit.avoid) {
                    if (habit.limit == 0) {
                        habit.setValue(localDate, value >= 1.0d ? 0.0d : 1.0d);
                    } else if (value <= habit.limit) {
                        habit.setValue(localDate, value + 1.0d);
                    } else {
                        z = false;
                    }
                    app.personal.habits.Auto.applyTags(load, localDate);
                    app.personal.habits.Store.save(context, load);
                    z = true;
                } else {
                    if (habit.kind == 1) {
                        habit.setValue(localDate, value + habit.step);
                    } else {
                        double dayTarget = habit.dayTarget();
                        if (dayTarget <= 1.0d) {
                            habit.setValue(localDate, value >= 1.0d ? 0.0d : 1.0d);
                        } else if (value < dayTarget) {
                            habit.setValue(localDate, value + 1.0d);
                        } else {
                            z = false;
                        }
                    }
                    app.personal.habits.Auto.applyTags(load, localDate);
                    app.personal.habits.Store.save(context, load);
                    z = true;
                }
            }
        }
        return z;
    }

    private static void toggleTimer(android.content.Context context, app.personal.habits.Store.Data data, app.personal.habits.Habit habit) {
        long currentTimeMillis = java.lang.System.currentTimeMillis();
        if (habit.timerStart > 0) {
            java.time.LocalDate dateOf = dateOf(habit.timerStart);
            double max = java.lang.Math.max(0.0d, (currentTimeMillis - habit.timerStart) / 60000.0d);
            habit.timerStart = 0L;
            if (max >= 0.25d) {
                habit.addRaw(dateOf, max);
            }
            app.personal.habits.Store.save(context, data);
            app.personal.habits.Scheduler.timerNotification(context, habit, false);
            return;
        }
        habit.timerStart = currentTimeMillis;
        app.personal.habits.Store.save(context, data);
        app.personal.habits.Scheduler.timerNotification(context, habit, true);
    }

    static void stopTimer(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit != null && habit.timerStart > 0) {
                toggleTimer(context, load, habit);
            }
        }
    }

    static void setHabitValue(android.content.Context context, java.lang.String str, java.time.LocalDate localDate, double d) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit != null) {
                habit.setValue(localDate, java.lang.Math.max(0.0d, d));
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void addHabitValue(android.content.Context context, java.lang.String str, java.time.LocalDate localDate, double d) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit != null) {
                habit.setValue(localDate, java.lang.Math.max(0.0d, habit.value(localDate) + d));
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void toggleSkip(android.content.Context context, java.lang.String str, java.time.LocalDate localDate) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit != null) {
                habit.toggleSkip(localDate);
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static java.time.LocalDate completeTodo(android.content.Context context, java.lang.String str, java.time.LocalDate localDate) {
        java.time.LocalDate localDate2;
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar == null) {
                return null;
            }
            app.personal.habits.TodoList listOf = load.listOf(doVar);
            if (!listOf.checklist()) {
                load.log.add(new app.personal.habits.Mind.Done(localDate, doVar.title, listOf.name));
            }
            if (doVar.quest) {
                doVar.todayCount = localDate.equals(doVar.lastDone) ? doVar.todayCount + 1 : 1;
                doVar.lastDone = localDate;
                doVar.doneCount++;
                java.util.Iterator<app.personal.habits.Todo.Sub> it = doVar.subtasks.iterator();
                while (it.hasNext()) {
                    it.next().done = false;
                }
                localDate2 = null;
            } else if (listOf.checklist()) {
                doVar.checked = true;
                doVar.lastDone = localDate;
                doVar.doneCount++;
                localDate2 = null;
            } else {
                java.time.LocalDate nextDue = doVar.nextDue(localDate);
                if (nextDue == null) {
                    load.todos.remove(doVar);
                    localDate2 = nextDue;
                } else {
                    doVar.due = nextDue;
                    doVar.lastDone = localDate;
                    doVar.doneCount++;
                    doVar.snoozeUntil = 0L;
                    java.util.Iterator<app.personal.habits.Todo.Sub> it2 = doVar.subtasks.iterator();
                    while (it2.hasNext()) {
                        it2.next().done = false;
                    }
                    localDate2 = nextDue;
                }
            }
            app.personal.habits.Auto.applyTags(load, localDate);
            app.personal.habits.Store.save(context, load);
            return localDate2;
        }
    }

    static void unquest(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            java.time.LocalDate localDate = app.personal.habits.Clock.today();
            if (doVar != null && doVar.questToday(localDate) != 0) {
                doVar.todayCount--;
                doVar.doneCount = java.lang.Math.max(0, doVar.doneCount - 1);
                int size = load.log.size() - 1;
                while (true) {
                    if (size < 0) {
                        break;
                    }
                    app.personal.habits.Mind.Done done = load.log.get(size);
                    if (!localDate.equals(done.date) || !done.title.equals(doVar.title)) {
                        size--;
                    } else {
                        load.log.remove(size);
                        break;
                    }
                }
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void uncheck(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar != null) {
                doVar.checked = false;
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void toggleSub(android.content.Context context, java.lang.String str, int i) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar != null && i >= 0 && i < doVar.subtasks.size()) {
                app.personal.habits.Todo.Sub sub = doVar.subtasks.get(i);
                sub.done = !sub.done;
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void saveEntry(android.content.Context context, java.lang.String str, java.time.LocalDate localDate, app.personal.habits.Mind.Entry entry) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Habit habit = load.habit(str);
            if (habit != null) {
                if (entry == null || entry.isEmpty()) {
                    habit.entries.remove(localDate);
                } else {
                    habit.entries.put(localDate, entry.copy());
                }
                habit.setValue(localDate, entry != null && entry.filled() >= java.lang.Math.max(1, habit.lines) ? java.lang.Math.max(1.0d, habit.dayTarget()) : 0.0d);
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static java.util.List<java.lang.String> saveDay(android.content.Context context, java.time.LocalDate localDate, app.personal.habits.Mind.Day day, java.util.Map<java.lang.String, java.util.ArrayList<java.lang.String>> map, boolean z) {
        java.util.List<java.lang.String> arrayList;
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            if (day == null || day.isEmpty()) {
                load.journal.remove(localDate);
            } else {
                load.journal.put(localDate, day.copy());
            }
            if (map != null) {
                for (java.util.Map.Entry<java.lang.String, java.util.ArrayList<java.lang.String>> entry : map.entrySet()) {
                    load.chips.put(entry.getKey(), new java.util.ArrayList<>(entry.getValue()));
                }
            }
            arrayList = (!z || day == null) ? new java.util.ArrayList<>() : app.personal.habits.Auto.pushToHabits(load, day, localDate);
            app.personal.habits.Auto.applyTags(load, localDate);
            app.personal.habits.Store.save(context, load);
        }
        return arrayList;
    }

    static void saveDay(android.content.Context context, java.time.LocalDate localDate, app.personal.habits.Mind.Day day, java.util.Map<java.lang.String, java.util.ArrayList<java.lang.String>> map) {
        saveDay(context, localDate, day, map, false);
    }

    static void daily(android.content.Context context) {
        synchronized (app.personal.habits.Store.class) {
            java.time.LocalDate localDate = app.personal.habits.Clock.today();
            app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
            boolean z = false;
            java.util.Iterator<app.personal.habits.Todo> it = view.todos.iterator();
            while (it.hasNext()) {
                app.personal.habits.Todo next = it.next();
                z = (!next.roll || next.due == null || !next.due.isBefore(localDate) || next.repeat == app.personal.habits.Repeat.NONE) ? z : true;
            }
            if (view.moods.containsKey(localDate) || view.moods.containsKey(localDate.minusDays(1L))) {
                z = true;
            }
            if (z) {
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
                if (app.personal.habits.Auto.daily(load, localDate)) {
                    app.personal.habits.Store.save(context, load);
                }
            }
        }
    }

    static void setDrills(android.content.Context context, java.util.List<java.time.LocalDate[]> list) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            load.drills.clear();
            for (java.time.LocalDate[] localDateArr : list) {
                load.drills.add(new java.time.LocalDate[]{localDateArr[0], localDateArr[1]});
            }
            app.personal.habits.Store.save(context, load);
        }
    }

    static void setDayStart(android.content.Context context, int i) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            load.dayStart = i;
            app.personal.habits.Store.save(context, load);
        }
    }

    static void setJournalTimes(android.content.Context context, int i, int i2) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            load.morningAt = i;
            load.eveningAt = i2;
            app.personal.habits.Store.save(context, load);
        }
    }

    static void setMood(android.content.Context context, java.time.LocalDate localDate, app.personal.habits.Mind.Mood mood) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            if (mood == null) {
                load.moods.remove(localDate);
            } else {
                load.moods.put(localDate, mood.copy());
                app.personal.habits.Auto.applyTags(load, localDate);
            }
            app.personal.habits.Store.save(context, load);
        }
    }

    static void addWin(android.content.Context context, java.lang.String str, java.time.LocalDate localDate) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Mind.Win win = new app.personal.habits.Mind.Win();
            win.id = app.personal.habits.Store.newId();
            win.date = localDate;
            win.text = str;
            load.wins.add(win);
            app.personal.habits.Store.save(context, load);
        }
    }

    static void deleteWin(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            java.util.Iterator<app.personal.habits.Mind.Win> it = load.wins.iterator();
            while (it.hasNext()) {
                if (it.next().id.equals(str)) {
                    it.remove();
                }
            }
            app.personal.habits.Store.save(context, load);
        }
    }

    static void setLowDay(android.content.Context context, java.time.LocalDate localDate, boolean z) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            if (z) {
                load.lowDays.add(localDate);
            } else {
                load.lowDays.remove(localDate);
            }
            app.personal.habits.Store.save(context, load);
        }
    }

    static void addMoodTag(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            if (!load.moodTags.contains(str)) {
                load.moodTags.add(str);
            }
            app.personal.habits.Store.save(context, load);
        }
    }

    static void toggleFlag(android.content.Context context, java.lang.String str) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar != null) {
                doVar.flagged = !doVar.flagged;
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void moveTodo(android.content.Context context, java.lang.String str, java.time.LocalDate localDate) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar != null) {
                doVar.due = localDate;
                doVar.snoozeUntil = 0L;
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void snoozeTodo(android.content.Context context, java.lang.String str, long j) {
        synchronized (app.personal.habits.Store.class) {
            app.personal.habits.Store.Data load = app.personal.habits.Store.load(context);
            app.personal.habits.Todo doVar = load.todo(str);
            if (doVar != null) {
                doVar.snoozeUntil = j;
                app.personal.habits.Store.save(context, load);
            }
        }
    }

    static void changed(android.content.Context context) {
        app.personal.habits.Widgets.refreshAll(context);
        app.personal.habits.Scheduler.reschedule(context);
    }
}
