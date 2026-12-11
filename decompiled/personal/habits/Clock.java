package app.personal.habits;

/* loaded from: classes.dex */
public final class Clock {
    public static volatile int dayStart = 180;

    private Clock() {
    }

    public static java.time.LocalDate today() {
        return dateOf(java.lang.System.currentTimeMillis());
    }

    public static java.time.LocalDate dateOf(long j) {
        return java.time.Instant.ofEpochMilli(j).atZone(java.time.ZoneId.systemDefault()).minusMinutes(dayStart).toLocalDate();
    }

    public static int minutesIntoDay() {
        java.time.ZonedDateTime now = java.time.ZonedDateTime.now();
        int minute = (now.getMinute() + (now.getHour() * 60)) - dayStart;
        return minute < 0 ? minute + 1440 : minute;
    }

    public static int hour() {
        return java.time.ZonedDateTime.now().getHour();
    }

    public static boolean evening() {
        int hour = hour();
        return hour >= 18 || hour * 60 < dayStart;
    }
}
