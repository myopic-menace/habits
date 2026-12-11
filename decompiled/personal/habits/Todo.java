package app.personal.habits;

/* loaded from: classes.dex */
public final class Todo {
    public boolean checked;
    public int dice;
    public int doneCount;
    public java.time.LocalDate due;
    public boolean flagged;
    public boolean fromCompletion;
    public java.lang.String id;
    public java.time.LocalDate lastDone;
    public java.lang.String listId;
    public int nag;
    public long order;
    public boolean quest;
    public boolean roll;
    public long snoozeUntil;
    public int todayCount;
    public java.lang.String title = "";
    public java.lang.String notes = "";
    public app.personal.habits.Repeat repeat = app.personal.habits.Repeat.NONE;
    public int every = 1;
    public int dayMask = 0;
    public long monthDays = 0;
    public int time = -1;
    public final java.util.ArrayList<app.personal.habits.Todo.Sub> subtasks = new java.util.ArrayList<>();

    public boolean inDice() {
        return app.personal.habits.Habit.inDice(this.dice, this.time >= 0);
    }

    public app.personal.habits.Todo copy() {
        app.personal.habits.Todo todo = new app.personal.habits.Todo();
        todo.id = this.id;
        todo.listId = this.listId;
        todo.title = this.title;
        todo.notes = this.notes;
        todo.repeat = this.repeat;
        todo.every = this.every;
        todo.dayMask = this.dayMask;
        todo.monthDays = this.monthDays;
        todo.fromCompletion = this.fromCompletion;
        todo.due = this.due;
        todo.time = this.time;
        todo.lastDone = this.lastDone;
        todo.doneCount = this.doneCount;
        todo.snoozeUntil = this.snoozeUntil;
        todo.nag = this.nag;
        todo.checked = this.checked;
        todo.flagged = this.flagged;
        todo.order = this.order;
        todo.quest = this.quest;
        todo.roll = this.roll;
        todo.dice = this.dice;
        todo.todayCount = this.todayCount;
        java.util.Iterator<app.personal.habits.Todo.Sub> it = this.subtasks.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo.Sub next = it.next();
            todo.subtasks.add(new app.personal.habits.Todo.Sub(next.text, next.done));
        }
        return todo;
    }

    public static final class Sub {
        public boolean done;
        public java.lang.String text;

        public Sub(java.lang.String str, boolean z) {
            this.text = str;
            this.done = z;
        }
    }

    public int subsDone() {
        int i = 0;
        java.util.Iterator<app.personal.habits.Todo.Sub> it = this.subtasks.iterator();
        while (true) {
            int i2 = i;
            if (!it.hasNext()) {
                return i2;
            }
            i = it.next().done ? i2 + 1 : i2;
        }
    }

    public int questToday(java.time.LocalDate localDate) {
        if (this.quest && localDate.equals(this.lastDone)) {
            return this.todayCount;
        }
        return 0;
    }

    public boolean overdue(java.time.LocalDate localDate) {
        return (this.quest || this.due == null || !this.due.isBefore(localDate)) ? false : true;
    }

    public boolean isDue(java.time.LocalDate localDate) {
        if (this.quest) {
            return false;
        }
        return this.due == null || !this.due.isAfter(localDate);
    }

    private int mask() {
        if (this.dayMask == 0) {
            return 127;
        }
        return this.dayMask;
    }

    private long days() {
        if (this.monthDays == 0) {
            return 2L;
        }
        return this.monthDays;
    }

    public boolean matches(java.time.LocalDate localDate) {
        switch (this.repeat) {
            case WEEKDAYS:
                if ((mask() & app.personal.habits.Habit.bit(localDate.getDayOfWeek())) == 0) {
                    break;
                }
                break;
            case MONTH_DAYS:
                long days = days();
                int dayOfMonth = localDate.getDayOfMonth();
                int lengthOfMonth = localDate.lengthOfMonth();
                if (((days >> dayOfMonth) & 1) == 0) {
                    if (dayOfMonth == lengthOfMonth) {
                        if ((days & 1) == 0) {
                            for (int i = lengthOfMonth + 1; i <= 31; i++) {
                                if (((days >> i) & 1) != 0) {
                                    break;
                                }
                            }
                        }
                    }
                    break;
                }
                break;
            case QUARTER:
                if (localDate.getDayOfMonth() != 1 || (localDate.getMonthValue() - 1) % 3 != 0) {
                    break;
                }
                break;
            case YEAR:
                if (localDate.getDayOfYear() != 1) {
                    break;
                }
                break;
        }
        return true;
    }

    public java.time.LocalDate firstOnOrAfter(java.time.LocalDate localDate) {
        if (this.repeat.calendar()) {
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < 800) {
                    java.time.LocalDate plusDays = localDate.plusDays(i2);
                    if (matches(plusDays)) {
                        return plusDays;
                    }
                    i = i2 + 1;
                } else {
                    return localDate;
                }
            }
        } else {
            return localDate;
        }
    }

    private java.time.LocalDate step(java.time.LocalDate localDate, long j) {
        long max = java.lang.Math.max(1, this.every) * j;
        switch (this.repeat) {
        }
        return localDate.plusDays(max);
    }

    public java.time.LocalDate nextDue(java.time.LocalDate localDate) {
        if (this.repeat == app.personal.habits.Repeat.NONE) {
            return null;
        }
        java.time.LocalDate localDate2 = (this.due == null || this.due.isBefore(localDate)) ? localDate : this.due;
        if (this.repeat.interval()) {
            if (this.fromCompletion || this.due == null) {
                return step(localDate, 1L);
            }
            for (long j = 1; j < 200000; j++) {
                java.time.LocalDate step = step(this.due, j);
                if (step.isAfter(localDate2)) {
                    return step;
                }
            }
            return step(localDate, 1L);
        }
        return firstOnOrAfter(localDate2.plusDays(1L));
    }

    public static java.lang.String ordinal(int i) {
        int i2 = i % 100;
        if (i2 >= 11 && i2 <= 13) {
            return i + "th";
        }
        switch (i % 10) {
        }
        return i + "th";
    }

    public static java.lang.String monthDaysText(long j) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i = 1; i <= 31; i++) {
            if (((j >> i) & 1) != 0) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(ordinal(i));
            }
        }
        if ((j & 1) != 0) {
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append("last day");
        }
        return sb.length() == 0 ? "1st" : sb.toString();
    }

    public java.lang.String repeatLabel(java.time.DayOfWeek dayOfWeek) {
        java.lang.String str;
        switch (this.repeat) {
            case WEEKDAYS:
                str = app.personal.habits.Habit.daysText(mask(), dayOfWeek);
                if (!str.equals("Every day")) {
                    if (!str.equals("Weekdays") && !str.equals("Weekends")) {
                        str = "Every " + str;
                        break;
                    }
                } else {
                    str = "Daily";
                    break;
                }
                break;
            case MONTH_DAYS:
                str = "Monthly on the " + monthDaysText(days());
                break;
            case QUARTER:
                str = "Start of each quarter";
                break;
            case YEAR:
                str = "Start of each year";
                break;
            case DAYS:
                if (this.every != 1) {
                    str = "Every " + this.every + " days";
                    break;
                } else {
                    str = "Daily";
                    break;
                }
            case WEEKS:
                if (this.every != 1) {
                    str = "Every " + this.every + " weeks";
                    break;
                } else {
                    str = "Weekly";
                    break;
                }
            case MONTHS:
                if (this.every != 1) {
                    str = "Every " + this.every + " months";
                    break;
                } else {
                    str = "Monthly";
                    break;
                }
            case YEARS:
                if (this.every != 1) {
                    str = "Every " + this.every + " years";
                    break;
                } else {
                    str = "Yearly";
                    break;
                }
            default:
                return "";
        }
        return (this.repeat.interval() && this.fromCompletion) ? str + " after done" : str;
    }
}
