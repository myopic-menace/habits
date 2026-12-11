package app.personal.habits;

/**
 * Breathing rhythms (pure Java, tested). The standard styles are set by breaths per minute: each style keeps its
 * shape (how a breath splits into in, hold and out) and the rate sets how long one breath takes.
 * Custom is set in seconds for each part.
 */
final class BreathPlan {
    static final int CALM = 0, BOX = 1, FOUR_SEVEN_EIGHT = 2, SIGH = 3, CUSTOM = 4;
    static final String[] NAMES = {"Calm", "Box", "4-7-8", "Sigh", "Custom"};

    /** Shape of one breath: in, hold, out, hold after (any units; only the proportions matter). */
    static final float[][] SHAPE = {{4, 0, 6, 0}, {1, 1, 1, 1}, {4, 7, 8, 0}, {2.5f, 1.2f, 6.5f, 0}, {5, 0, 5, 0}};
    /** Default, lowest and highest breaths per minute for the standard styles. */
    static final float[] RATE = {6f, 4f, 3f, 6f, 6f};
    static final float[] RATE_MIN = {4f, 2f, 2f, 4f, 2f};
    static final float[] RATE_MAX = {10f, 8f, 5f, 10f, 15f};
    static final float RATE_STEP = 0.5f;

    /** One line under the style chips. */
    static final String[] NOTES = {
            "Best for HRV and a lower heart rate. Slow and even, a longer breath out.",
            "Steady and focusing, for staying calm under pressure.",
            "Good for falling asleep. Long hold, longer breath out.",
            "The fastest reset when you're stressed: two breaths in, one long sigh out.",
            "Your own rhythm, set in seconds."};

    /** When to use each one (the guide). */
    static final String[] BEST_FOR = {
            "Raising HRV and lowering your heart rate. About 6 breaths a minute is the pace with the most research behind it, "
                    + "and the longer breath out slows your heart further. Breathe through your nose, gently. "
                    + "10 to 20 minutes a day, any time of day. If your watch shows HRV live, try 5.5 or 6.5 and keep whichever reads highest.",
            "Focus and composure: before a meeting, a hard conversation or a test, or when you need to stay sharp. "
                    + "Equal in, hold, out, hold. It steadies you without making you sleepy. 3 to 5 minutes.",
            "Winding down and falling asleep. The long hold and slow breath out are deeply relaxing. "
                    + "Start with a few minutes; stop if you feel light-headed. Best in bed or right before.",
            "A quick reset when you're stressed, anxious or wound up. A short double breath in and a long sigh out "
                    + "calms you within a few breaths. Even 1 to 5 minutes helps. Works any time.",
            "When you want a rhythm none of the others give you. Set each part in seconds."};

    private BreathPlan() {}

    /** Seconds for in, hold, out, hold after, for a standard style at a given rate. */
    static float[] secondsAt(int style, float bpm) {
        float[] s = SHAPE[style];
        float sum = s[0] + s[1] + s[2] + s[3];
        float cycle = 60f / Math.max(0.5f, bpm);
        float[] o = new float[4];
        for (int i = 0; i < 4; i++) o[i] = s[i] / sum * cycle;
        return o;
    }

    /** Breaths per minute for custom seconds. */
    static float rateOf(int[] secs) {
        return 60f / Math.max(1, secs[0] + secs[1] + secs[2] + secs[3]);
    }

    static float clampRate(int style, float bpm) {
        float r = Math.round(bpm / RATE_STEP) * RATE_STEP;
        return Math.max(RATE_MIN[style], Math.min(RATE_MAX[style], r));
    }

    /** "6", "5.5". */
    static String rate(float bpm) {
        return bpm == Math.round(bpm) ? String.valueOf(Math.round(bpm)) : String.format(java.util.Locale.US, "%.1f", bpm);
    }

    /** "In 4 · out 6" with one decimal where needed. */
    static String describe(float[] s) {
        StringBuilder b = new StringBuilder("In " + sec(s[0]));
        if (s[1] > 0.05f) b.append(" · hold ").append(sec(s[1]));
        b.append(" · out ").append(sec(s[2]));
        if (s[3] > 0.05f) b.append(" · hold ").append(sec(s[3]));
        return b.toString();
    }

    static String sec(float v) {
        float r = Math.round(v * 10) / 10f;
        return r == Math.round(r) ? String.valueOf(Math.round(r)) : String.format(java.util.Locale.US, "%.1f", r);
    }
}
