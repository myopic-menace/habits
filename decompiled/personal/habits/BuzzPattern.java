package app.personal.habits;

/* loaded from: classes.dex */
final class BuzzPattern {
    static final int COUNT = 0;
    static final int DONE = 3;
    static final int FOLLOW = 3;
    static final int HOLD = 1;
    static final int IN = 0;
    static final java.lang.String[] NAMES = {"Count", "Three pulses", "Swell", "Follow the breath"};
    static final java.lang.String[] NOTES = {"In: one long buzz. Hold: two taps. Out: three slow pulses.", "In: three pulses that grow. Out: three that shrink. Hold: two taps.", "In: tap, then a swell. Out: a fade, then a tap. Hold: two taps.", "Buzzes the whole time: a hum that builds as you breathe in, slow fading pulses as you breathe out, still while you hold."};
    static final int OUT = 2;
    static final int PULSES = 1;
    static final int SWELL = 2;
    final int[] amps;
    final long[] times;

    private BuzzPattern(long[] jArr, int[] iArr) {
        this.times = jArr;
        this.amps = iArr;
    }

    static app.personal.habits.BuzzPattern of(int i, int i2, boolean z) {
        return of(2, i, i2, z, 4.0f);
    }

    static app.personal.habits.BuzzPattern of(int i, int i2, int i3, boolean z, float f) {
        float f2 = i3 >= 2 ? 1.0f : 0.55f;
        if (i2 == 3) {
            return p(z, f2, 0, 0, 140, 255, 120, 0, 140, 255, 120, 0, 140, 255);
        }
        if (i2 == 1 && i != 3) {
            return p(z, f2, 0, 0, 60, 255, 140, 0, 60, 255);
        }
        switch (i) {
            case 0:
                return i2 == 0 ? p(z, f2, 0, 0, 480, 255) : p(z, f2, 0, 0, 150, 255, 170, 0, 150, 255, 170, 0, 150, 255);
            case 1:
                return i2 == 0 ? p(z, f2, 0, 0, 110, 120, 200, 0, 170, 190, 200, 0, 260, 255) : p(z, f2, 0, 0, 260, 255, 200, 0, 170, 190, 200, 0, 110, 120);
            case 2:
            default:
                return i2 == 0 ? p(z, f2, 0, 0, 50, 170, 110, 0, 80, 60, 80, 110, 80, 170, 80, 220, 140, 255) : p(z, f2, 0, 0, 140, 255, 80, 220, 80, 170, 80, 110, 80, 60, 110, 0, 50, 170);
            case 3:
                return follow(i2, f2, z, f);
        }
    }

    private static app.personal.habits.BuzzPattern follow(int i, float f, boolean z, float f2) {
        long max = java.lang.Math.max(400, java.lang.Math.round(1000.0f * f2) - 150);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (i == 1) {
            arrayList.add(new long[]{60, 200});
        } else if (i == 0) {
            if (z) {
                int max2 = (int) java.lang.Math.max(2L, max / 200);
                for (int i2 = 0; i2 < max2; i2++) {
                    arrayList.add(new long[]{max / max2, java.lang.Math.round((215.0f * (i2 + 1)) / max2) + 40});
                }
            } else {
                for (long j = 0; j + 400 <= max; j += 400) {
                    arrayList.add(new long[]{300, 255});
                    arrayList.add(new long[]{100, 0});
                }
            }
        } else {
            int max3 = (int) java.lang.Math.max(1L, max / 550);
            for (int i3 = 0; i3 < max3; i3++) {
                arrayList.add(new long[]{170, z ? java.lang.Math.round(255.0f - ((175.0f * i3) / java.lang.Math.max(1, max3 - 1))) : 255});
                arrayList.add(new long[]{380, 0});
            }
        }
        int[] iArr = new int[arrayList.size() * 2];
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            iArr[i4 * 2] = (int) ((long[]) arrayList.get(i4))[0];
            iArr[(i4 * 2) + 1] = (int) ((long[]) arrayList.get(i4))[1];
        }
        int[] iArr2 = new int[iArr.length + 2];
        java.lang.System.arraycopy(iArr, 0, iArr2, 2, iArr.length);
        return p(z, f, iArr2);
    }

    private static app.personal.habits.BuzzPattern p(boolean z, float f, int... iArr) {
        int length = iArr.length / 2;
        long[] jArr = new long[length];
        int[] iArr2 = new int[length];
        for (int i = 0; i < length; i++) {
            jArr[i] = iArr[i * 2];
            int i2 = iArr[(i * 2) + 1];
            iArr2[i] = i2 == 0 ? 0 : java.lang.Math.max(1, java.lang.Math.min(255, java.lang.Math.round(i2 * f)));
        }
        if (z) {
            return new app.personal.habits.BuzzPattern(jArr, iArr2);
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        boolean z2 = false;
        arrayList.add(0L);
        int i3 = 0;
        while (i3 < length) {
            boolean z3 = iArr2[i3] > 0;
            if (z3 == z2) {
                arrayList.set(arrayList.size() - 1, java.lang.Long.valueOf(((java.lang.Long) arrayList.get(arrayList.size() - 1)).longValue() + jArr[i3]));
                z3 = z2;
            } else {
                arrayList.add(java.lang.Long.valueOf(jArr[i3]));
            }
            i3++;
            z2 = z3;
        }
        long[] jArr2 = new long[arrayList.size()];
        int i4 = 0;
        while (true) {
            int i5 = i4;
            if (i5 >= jArr2.length) {
                return new app.personal.habits.BuzzPattern(jArr2, null);
            }
            jArr2[i5] = ((java.lang.Long) arrayList.get(i5)).longValue();
            i4 = i5 + 1;
        }
    }

    long total() {
        long j = 0;
        for (long j2 : this.times) {
            j += j2;
        }
        return j;
    }

    int pulses() {
        int i = 0;
        boolean z = false;
        int i2 = 0;
        while (i < this.times.length) {
            boolean z2 = this.amps != null ? this.amps[i] > 0 && this.times[i] > 0 : i % 2 == 1 && this.times[i] > 0;
            if (z2 && !z) {
                i2++;
            }
            i++;
            z = z2;
        }
        return i2;
    }
}
