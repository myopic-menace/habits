package app.personal.habits;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.time.ZoneId;
import java.time.ZonedDateTime;

/** What day it is. A day runs from dayStart (minutes after midnight, 3 AM at first) to dayStart the next morning. */
public final class Clock {
    public static volatile int dayStart = 180;

    private Clock() {}

    public static LocalDate today() { return dateOf(System.currentTimeMillis()); }

    /** Counted on the wall clock, so the day starts at the same hour on the mornings the clocks change. */
    public static LocalDate dateOf(long ms) {
        return LocalDateTime.ofInstant(Instant.ofEpochMilli(ms), ZoneId.systemDefault()).minusMinutes(dayStart).toLocalDate();
    }

    static YearMonth month() { return YearMonth.from(today()); }

    public static int hour() { return ZonedDateTime.now().getHour(); }

    /** Six in the evening up to the start of the next day. */
    public static boolean evening() {
        int h = hour();
        return h >= 18 || h * 60 < dayStart;
    }
}
