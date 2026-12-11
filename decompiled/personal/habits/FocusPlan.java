package app.personal.habits;

/* loaded from: classes.dex */
final class FocusPlan {
    static final int BREAK = 1;
    static final int BREAK_ENDED = 2;
    static final int FINISHED = 3;
    static final int FOCUS = 0;
    static final int FOCUS_ENDED = 1;
    static final long LATE_MS = 120000;
    static final int NONE = 0;
    long phaseStart;
    int rounds;
    boolean running;
    int focus = 25;
    int brk = 5;
    int phase = 0;
    int round = 1;

    FocusPlan() {
    }

    static app.personal.habits.FocusPlan start(int i, int i2, int i3, long j) {
        app.personal.habits.FocusPlan focusPlan = new app.personal.habits.FocusPlan();
        focusPlan.focus = java.lang.Math.max(1, i);
        focusPlan.brk = java.lang.Math.max(0, i2);
        focusPlan.rounds = java.lang.Math.max(0, i3);
        focusPlan.running = true;
        focusPlan.phaseStart = j;
        return focusPlan;
    }

    long phaseMs() {
        return (this.phase == 0 ? this.focus : this.brk) * 60000;
    }

    long phaseEnd() {
        return this.phaseStart + phaseMs();
    }

    int advance(long j) {
        int i = 0;
        int i2 = 0;
        while (this.running && j >= phaseEnd()) {
            int i3 = i + 1;
            if (i >= 500) {
                break;
            }
            long phaseEnd = phaseEnd();
            i2 = step();
            if (j - phaseEnd > LATE_MS) {
                phaseEnd = j;
            }
            this.phaseStart = phaseEnd;
            i = i3;
        }
        return i2;
    }

    int skip(long j) {
        if (!this.running) {
            return 0;
        }
        int step = step();
        this.phaseStart = j;
        return step;
    }

    private int step() {
        if (this.phase == 0 && this.brk > 0) {
            this.phase = 1;
            return 1;
        }
        boolean z = this.phase == 1;
        this.phase = 0;
        this.round++;
        if (this.rounds <= 0 || this.round <= this.rounds) {
            return z ? 2 : 1;
        }
        this.running = false;
        this.round = this.rounds;
        return 3;
    }

    java.lang.String save() {
        return this.focus + "|" + this.brk + "|" + this.rounds + "|" + (this.running ? 1 : 0) + "|" + this.phase + "|" + this.round + "|" + this.phaseStart;
    }

    static app.personal.habits.FocusPlan load(java.lang.String str) {
        app.personal.habits.FocusPlan focusPlan = new app.personal.habits.FocusPlan();
        if (str != null && !str.isEmpty()) {
            try {
                java.lang.String[] split = str.split("\\|");
                focusPlan.focus = java.lang.Math.max(1, java.lang.Integer.parseInt(split[0]));
                focusPlan.brk = java.lang.Math.max(0, java.lang.Integer.parseInt(split[1]));
                focusPlan.rounds = java.lang.Math.max(0, java.lang.Integer.parseInt(split[2]));
                focusPlan.running = split[3].equals("1");
                focusPlan.phase = java.lang.Integer.parseInt(split[4]) != 1 ? 0 : 1;
                focusPlan.round = java.lang.Math.max(1, java.lang.Integer.parseInt(split[5]));
                focusPlan.phaseStart = java.lang.Long.parseLong(split[6]);
            } catch (java.lang.RuntimeException e) {
                focusPlan.running = false;
            }
        }
        return focusPlan;
    }

    java.lang.String title() {
        java.lang.String str;
        if (this.brk == 0) {
            return "Every " + this.focus + " min" + (this.rounds > 0 ? " · " + this.round + " of " + this.rounds : "");
        }
        if (this.rounds > 0) {
            str = " · round " + this.round + " of " + this.rounds;
        } else {
            str = this.round > 1 ? " · round " + this.round : "";
        }
        return (this.phase == 0 ? "Focus" : "Break") + str;
    }

    static java.lang.String describe(int i, int i2) {
        return i2 == 0 ? "a nudge every " + i + " min" : i + " min focus, " + i2 + " min break";
    }
}
