package app.personal.habits;

/* loaded from: classes.dex */
public enum Repeat {
    NONE,
    DAYS,
    WEEKS,
    MONTHS,
    YEARS,
    WEEKDAYS,
    MONTH_DAYS,
    QUARTER,
    YEAR;

    public boolean interval() {
        return this == DAYS || this == WEEKS || this == MONTHS || this == YEARS;
    }

    public boolean calendar() {
        return this == WEEKDAYS || this == MONTH_DAYS || this == QUARTER || this == YEAR;
    }
}
