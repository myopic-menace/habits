package app.personal.habits;

import java.time.LocalDate;
import java.util.List;

/**
 * The one answer to "how many habits are there today, and how many are done". Every screen and widget asks here, so
 * they can't disagree. A habit that is skipped, paused for a low day, on vacation or already met for the week isn't
 * asked for today: it only counts if it was done anyway.
 */
final class Tally {
    int done, due;

    private Tally() {}

    static Tally of(List<Habit> habits, LocalDate day, Habit.Env env) {
        Tally t = new Tally();
        for (Habit h : habits) {
            if (!counts(h, day, env)) continue;
            t.due++;
            if (h.complete(day)) t.done++;
        }
        return t;
    }

    static boolean counts(Habit h, LocalDate day, Habit.Env env) {
        if (!h.scheduled(day)) return false;
        boolean did = h.complete(day) && !h.avoid;
        if (did) return true;
        if (h.excused(day, env)) return false;
        return !h.weekly() || h.weekProgress(day, env) < 0.9999;
    }

    int left() { return due - done; }

    /** "3/5", or nothing when no habit is asked for. */
    static String text(List<Habit> habits, LocalDate day, Habit.Env env) {
        Tally t = of(habits, day, env);
        return t.due == 0 ? "" : t.done + "/" + t.due;
    }
}
