package app.personal.habits;

/* loaded from: classes.dex */
public final class Habit {
    public static final int AFTERNOON = 2;
    public static final int AMOUNT = 1;
    public static final int ANYTIME = 0;
    public static final int CHECK = 0;
    private static final double EPS = 1.0E-9d;
    public static final int EVENING = 3;
    public static final int EVERY_DAY = 0;
    public static final int MORNING = 1;
    public static final int PER_WEEK = 2;
    public static final int TIMER = 2;
    public static final int WEEKDAYS = 1;
    public static final int WEEK_TOTAL = 3;
    public boolean avoid;
    public boolean breath;
    public int color;
    public java.time.LocalDate created;
    public int dice;
    public boolean drill;
    public boolean essential;
    public boolean gentle;
    public java.lang.String id;
    public boolean journal;
    private double live;
    private java.time.LocalDate liveDay;
    private java.time.LocalDate memoDay;
    private app.personal.habits.Habit.Env memoEnv;
    private int memoStreak;
    private int mod;
    public long timerStart;
    public java.lang.String name = "";
    public java.lang.String emoji = "";
    public java.lang.String icon = "";
    public int limit = 0;
    public int kind = 0;
    public int sched = 0;
    public int dayMask = 127;
    public int perWeek = 3;
    public int perDay = 1;
    public double goal = 1.0d;
    public java.lang.String unit = "";
    public double step = 1.0d;
    public int tod = 0;
    public int nag = 0;
    public final java.util.TreeMap<java.time.LocalDate, java.lang.Double> values = new java.util.TreeMap<>();
    public final java.util.TreeSet<java.time.LocalDate> skips = new java.util.TreeSet<>();
    public final java.util.ArrayList<java.lang.Integer> reminders = new java.util.ArrayList<>();
    public int lines = 3;
    public java.lang.String pack = "";
    public final java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Entry> entries = new java.util.TreeMap<>();
    public int pattern = 0;
    private int memoMod = -1;
    private int memoBest = -1;
    private int memoRate = -2;

    public interface Env {
        boolean drill(java.time.LocalDate localDate);

        boolean lowDay(java.time.LocalDate localDate);

        boolean vacation(java.time.LocalDate localDate);

        java.time.DayOfWeek weekStart();
    }

    public boolean inDice() {
        return inDice(this.dice, !this.reminders.isEmpty());
    }

    static boolean inDice(int i, boolean z) {
        if (i != 1) {
            return i == 0 && !z;
        }
        return true;
    }

    public app.personal.habits.Habit copy() {
        app.personal.habits.Habit habit = new app.personal.habits.Habit();
        habit.id = this.id;
        habit.name = this.name;
        habit.emoji = this.emoji;
        habit.icon = this.icon;
        habit.color = this.color;
        habit.avoid = this.avoid;
        habit.limit = this.limit;
        habit.kind = this.kind;
        habit.sched = this.sched;
        habit.dayMask = this.dayMask;
        habit.perWeek = this.perWeek;
        habit.perDay = this.perDay;
        habit.goal = this.goal;
        habit.unit = this.unit;
        habit.step = this.step;
        habit.tod = this.tod;
        habit.nag = this.nag;
        habit.values.putAll(this.values);
        habit.skips.addAll(this.skips);
        habit.reminders.addAll(this.reminders);
        habit.created = this.created;
        habit.timerStart = this.timerStart;
        habit.journal = this.journal;
        habit.lines = this.lines;
        habit.pack = this.pack;
        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Entry> entry : this.entries.entrySet()) {
            habit.entries.put(entry.getKey(), entry.getValue().copy());
        }
        habit.gentle = this.gentle;
        habit.essential = this.essential;
        habit.breath = this.breath;
        habit.pattern = this.pattern;
        habit.drill = this.drill;
        habit.dice = this.dice;
        return habit;
    }

    public void addRaw(java.time.LocalDate localDate, double d) {
        java.lang.Double d2 = this.values.get(localDate);
        this.values.put(localDate, java.lang.Double.valueOf((d2 == null ? 0.0d : d2.doubleValue()) + d));
        this.mod++;
    }

    public void setLive(java.time.LocalDate localDate, double d) {
        if (localDate == null) {
            d = 0.0d;
        }
        if (!java.util.Objects.equals(localDate, this.liveDay) || java.lang.Math.abs(d - this.live) >= 1.0E-6d) {
            this.liveDay = localDate;
            this.live = d;
            this.mod++;
        }
    }

    public void toggleSkip(java.time.LocalDate localDate) {
        if (!this.skips.remove(localDate)) {
            this.skips.add(localDate);
        }
        this.mod++;
    }

    public void clearValues() {
        this.values.clear();
        this.mod++;
    }

    private void memo(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        if (!localDate.equals(this.memoDay) || env != this.memoEnv || this.mod != this.memoMod) {
            this.memoDay = localDate;
            this.memoEnv = env;
            this.memoMod = this.mod;
            this.memoStreak = computeStreak(localDate, env);
            this.memoBest = -1;
            this.memoRate = -2;
        }
    }

    public static int bit(java.time.DayOfWeek dayOfWeek) {
        return 1 << (dayOfWeek.getValue() - 1);
    }

    public boolean weekly() {
        return !this.avoid && (this.sched == 2 || this.sched == 3);
    }

    public double dayTarget() {
        if (this.avoid) {
            return 0.0d;
        }
        if (this.kind == 0) {
            if (this.sched == 2) {
                return 1.0d;
            }
            return java.lang.Math.max(1, this.perDay);
        }
        if (this.sched != 3) {
            return java.lang.Math.max(EPS, this.goal);
        }
        return 0.0d;
    }

    public double value(java.time.LocalDate localDate) {
        java.lang.Double d = this.values.get(localDate);
        double doubleValue = d == null ? 0.0d : d.doubleValue();
        return (this.live <= 0.0d || !localDate.equals(this.liveDay)) ? doubleValue : doubleValue + this.live;
    }

    public int count(java.time.LocalDate localDate) {
        return (int) java.lang.Math.round(value(localDate));
    }

    public void setValue(java.time.LocalDate localDate, double d) {
        this.mod++;
        if (!this.avoid && this.kind == 0) {
            d = java.lang.Math.min(java.lang.Math.round(d), dayTarget());
        }
        if (this.avoid) {
            d = java.lang.Math.min(java.lang.Math.round(d), 99L);
        }
        if (d > EPS) {
            this.values.put(localDate, java.lang.Double.valueOf(d));
            if (!this.avoid) {
                this.skips.remove(localDate);
                return;
            }
            return;
        }
        this.values.remove(localDate);
    }

    public boolean slipped(java.time.LocalDate localDate) {
        return this.avoid && value(localDate) > ((double) this.limit) + EPS;
    }

    public boolean complete(java.time.LocalDate localDate) {
        return this.avoid ? value(localDate) <= ((double) this.limit) + EPS : this.sched == 3 ? value(localDate) > EPS : value(localDate) >= dayTarget() - EPS;
    }

    public boolean scheduled(java.time.LocalDate localDate) {
        return (!this.avoid && this.sched == 1 && (mask() & bit(localDate.getDayOfWeek())) == 0) ? false : true;
    }

    private int mask() {
        if (this.dayMask == 0) {
            return 127;
        }
        return this.dayMask;
    }

    public boolean excused(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        return this.skips.contains(localDate) || env.vacation(localDate) || (!this.essential && env.lowDay(localDate)) || (this.drill && env.drill(localDate));
    }

    public java.time.LocalDate floor(java.time.LocalDate localDate) {
        java.time.LocalDate localDate2 = this.created != null ? this.created : localDate;
        if (!this.values.isEmpty() && this.values.firstKey().isBefore(localDate2)) {
            localDate2 = this.values.firstKey();
        }
        return localDate2.isAfter(localDate) ? localDate : localDate2;
    }

    public static java.time.LocalDate weekOf(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        return localDate.with(java.time.temporal.TemporalAdjusters.previousOrSame(env.weekStart()));
    }

    public int doneInWeek(java.time.LocalDate localDate) {
        int i = 0;
        for (int i2 = 0; i2 < 7; i2++) {
            if (complete(localDate.plusDays(i2))) {
                i++;
            }
        }
        return i;
    }

    public double weekSum(java.time.LocalDate localDate) {
        double d = 0.0d;
        for (int i = 0; i < 7; i++) {
            d += value(localDate.plusDays(i));
        }
        return d;
    }

    public double weekProgress(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        return this.sched == 3 ? java.lang.Math.min(1.0d, weekSum(weekOf(localDate, env)) / java.lang.Math.max(EPS, this.goal)) : java.lang.Math.min(1.0d, doneInWeek(r0) / java.lang.Math.max(1, this.perWeek));
    }

    public double dayProgress(java.time.LocalDate localDate) {
        if (this.avoid) {
            return complete(localDate) ? 1.0d : 0.0d;
        }
        if (this.sched == 3) {
            return 0.0d;
        }
        return java.lang.Math.min(1.0d, value(localDate) / dayTarget());
    }

    int weekResult(java.time.LocalDate localDate, app.personal.habits.Habit.Env env, java.time.LocalDate localDate2) {
        int i = 0;
        for (int i2 = 0; i2 < 7; i2++) {
            java.time.LocalDate plusDays = localDate.plusDays(i2);
            if (plusDays.isBefore(localDate2) || excused(plusDays, env)) {
                i++;
            }
        }
        if (this.sched == 3) {
            double d = (this.goal * (7 - i)) / 7.0d;
            double weekSum = weekSum(localDate);
            if (d <= EPS) {
                return weekSum > EPS ? 1 : 0;
            }
            return weekSum < d - 1.0E-6d ? -1 : 1;
        }
        int max = java.lang.Math.max(0, java.lang.Math.min(this.perWeek, 7) - i);
        int doneInWeek = doneInWeek(localDate);
        return max == 0 ? doneInWeek <= 0 ? 0 : 1 : doneInWeek < max ? -1 : 1;
    }

    public int streak(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        memo(localDate, env);
        return this.memoStreak;
    }

    private int computeStreak(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        int i = 0;
        java.time.LocalDate floor = floor(localDate);
        if (weekly()) {
            java.time.LocalDate weekOf = weekOf(localDate, env);
            for (java.time.LocalDate localDate2 = weekOf; !localDate2.plusDays(6L).isBefore(floor); localDate2 = localDate2.minusWeeks(1L)) {
                int weekResult = weekResult(localDate2, env, floor);
                if (weekResult > 0) {
                    i++;
                } else if (weekResult < 0 && !localDate2.equals(weekOf)) {
                    return i;
                }
            }
            return i;
        }
        int i2 = 0;
        int i3 = 0;
        for (java.time.LocalDate localDate3 = localDate; !localDate3.isBefore(floor); localDate3 = localDate3.minusDays(1L)) {
            if (scheduled(localDate3) && !excused(localDate3, env)) {
                if (complete(localDate3)) {
                    i3++;
                    i2 = 0;
                } else {
                    if (localDate3.equals(localDate)) {
                        if (!this.avoid) {
                            continue;
                        }
                    }
                    if (!this.gentle || this.avoid || (i2 = i2 + 1) >= 3) {
                        break;
                    }
                }
            }
        }
        return i3;
    }

    public int best(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        memo(localDate, env);
        if (this.memoBest < 0) {
            this.memoBest = computeBest(localDate, env);
        }
        return this.memoBest;
    }

    private int computeBest(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        int i;
        java.time.LocalDate floor = floor(localDate);
        if (weekly()) {
            java.time.LocalDate weekOf = weekOf(localDate, env);
            int i2 = 0;
            int i3 = 0;
            for (java.time.LocalDate weekOf2 = weekOf(floor, env); !weekOf2.isAfter(weekOf); weekOf2 = weekOf2.plusWeeks(1L)) {
                int weekResult = weekResult(weekOf2, env, floor);
                if (weekResult > 0) {
                    i3++;
                    i2 = java.lang.Math.max(i2, i3);
                } else if (weekResult < 0 && !weekOf2.equals(weekOf)) {
                    i3 = 0;
                }
            }
            return i2;
        }
        java.time.LocalDate localDate2 = floor;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        while (!localDate2.isAfter(localDate)) {
            if (scheduled(localDate2)) {
                if (excused(localDate2, env)) {
                    i = i6;
                } else if (complete(localDate2)) {
                    int i7 = i6 + 1;
                    i5 = java.lang.Math.max(i5, i7);
                    i4 = 0;
                    i = i7;
                } else if (!localDate2.equals(localDate) || this.avoid) {
                    if (!this.gentle || this.avoid || (i4 = i4 + 1) >= 3) {
                        i4 = 0;
                        i = 0;
                    } else {
                        i = i6;
                    }
                }
                localDate2 = localDate2.plusDays(1L);
                i6 = i;
            }
            i = i6;
            localDate2 = localDate2.plusDays(1L);
            i6 = i;
        }
        return i5;
    }

    public int rate(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        memo(localDate, env);
        if (this.memoRate == -2) {
            this.memoRate = computeRate(localDate, env);
        }
        return this.memoRate;
    }

    private int computeRate(java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        int i;
        int i2;
        boolean complete;
        java.time.LocalDate floor = floor(localDate);
        if (weekly()) {
            java.time.LocalDate weekOf = weekOf(localDate, env);
            i = 0;
            i2 = 0;
            for (int i3 = 0; i3 < 12; i3++) {
                java.time.LocalDate minusWeeks = weekOf.minusWeeks(i3);
                if (minusWeeks.plusDays(6L).isBefore(floor)) {
                    break;
                }
                int weekResult = weekResult(minusWeeks, env, floor);
                if (weekResult != 0 && (weekResult >= 0 || i3 != 0)) {
                    i++;
                    if (weekResult > 0) {
                        i2++;
                    }
                }
            }
        } else {
            i = 0;
            i2 = 0;
            for (int i4 = 0; i4 < 30; i4++) {
                java.time.LocalDate minusDays = localDate.minusDays(i4);
                if (minusDays.isBefore(floor)) {
                    break;
                }
                if (scheduled(minusDays) && !excused(minusDays, env) && ((complete = complete(minusDays)) || i4 != 0 || this.avoid)) {
                    i++;
                    if (complete) {
                        i2++;
                    }
                }
            }
        }
        if (i == 0) {
            return -1;
        }
        return java.lang.Math.round((i2 * 100.0f) / i);
    }

    public int daysDone(java.time.LocalDate localDate) {
        int i = 0;
        if (this.avoid) {
            for (java.time.LocalDate floor = floor(localDate); !floor.isAfter(localDate); floor = floor.plusDays(1L)) {
                if (complete(floor)) {
                    i++;
                }
            }
        } else {
            for (java.time.LocalDate localDate2 : this.values.keySet()) {
                if (!localDate2.isAfter(localDate) && complete(localDate2)) {
                    i++;
                }
            }
        }
        return i;
    }

    public double total() {
        double d = 0.0d;
        java.util.Iterator<java.lang.Double> it = this.values.values().iterator();
        while (true) {
            double d2 = d;
            if (!it.hasNext()) {
                return d2;
            }
            d = it.next().doubleValue() + d2;
        }
    }

    public java.lang.String unit(int i) {
        return weekly() ? i == 1 ? "week" : "weeks" : i == 1 ? "day" : "days";
    }

    public static java.lang.String num(double d) {
        if (java.lang.Math.abs(d - java.lang.Math.round(d)) < 0.005d) {
            return java.lang.String.valueOf(java.lang.Math.round(d));
        }
        java.lang.String format = java.lang.String.format(java.util.Locale.US, "%.2f", java.lang.Double.valueOf(d));
        while (format.endsWith("0")) {
            format = format.substring(0, format.length() - 1);
        }
        return format;
    }

    public static java.lang.String minutes(double d) {
        long round = java.lang.Math.round(d);
        if (round < 60) {
            return round + "m";
        }
        long j = round / 60;
        long j2 = round % 60;
        return j2 == 0 ? j + "h" : j + "h " + j2 + "m";
    }

    public java.lang.String fmt(double d) {
        return this.kind == 2 ? minutes(d) : (this.kind != 1 || this.unit.isEmpty()) ? num(d) : num(d) + " " + this.unit;
    }

    public java.lang.String goalText() {
        if (this.journal) {
            return this.lines == 1 ? "Write a little" : "Write " + this.lines + " lines";
        }
        if (this.kind == 0) {
            return this.perDay + "× a day";
        }
        return fmt(this.goal) + (this.sched == 3 ? " a week" : " a day");
    }

    public java.lang.String scheduleText(java.time.DayOfWeek dayOfWeek) {
        java.lang.String daysText;
        if (this.avoid) {
            return this.limit == 0 ? "Avoid" : "Avoid · up to " + this.limit + " a day";
        }
        if (this.kind != 0) {
            java.lang.String goalText = goalText();
            return this.sched == 1 ? goalText + " · " + daysText(mask(), dayOfWeek) : goalText;
        }
        if (this.sched == 2) {
            daysText = this.perWeek + "× a week";
        } else {
            daysText = this.sched == 1 ? daysText(mask(), dayOfWeek) : "Every day";
        }
        if (this.sched != 2 && this.perDay > 1) {
            daysText = daysText + " · " + this.perDay + "× a day";
        }
        if (this.journal) {
            daysText = "Journal · " + daysText;
        }
        return this.gentle ? daysText + " · gentle" : daysText;
    }

    public static java.lang.String todName(int i) {
        switch (i) {
            case 1:
                return "Morning";
            case 2:
                return "Afternoon";
            case 3:
                return "Evening";
            default:
                return "Anytime";
        }
    }

    public static java.lang.String dayName(java.time.DayOfWeek dayOfWeek) {
        return dayOfWeek.getDisplayName(java.time.format.TextStyle.SHORT, java.util.Locale.getDefault());
    }

    public static java.lang.String daysText(int i, java.time.DayOfWeek dayOfWeek) {
        if (i == 127) {
            return "Every day";
        }
        if (i == 31) {
            return "Weekdays";
        }
        if (i == 96) {
            return "Weekends";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i2 = 0; i2 < 7; i2++) {
            java.time.DayOfWeek plus = dayOfWeek.plus(i2);
            if ((bit(plus) & i) != 0) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(dayName(plus));
            }
        }
        return sb.toString();
    }
}
