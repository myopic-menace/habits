package app.personal.habits;

/* loaded from: classes.dex */
final class GlowArt {
    static final int BASE = -15986144;
    static final float CAP_FROM = 64.0f;
    private static final float SIGMA = 70.0f;
    static final double MAX_LUM = ((java.lang.Math.min(lumOf(app.personal.habits.Pal.AQUA), lumOf(-2695445)) / 7.1d) + 0.007042253521126762d) - 0.05d;
    private static final int[] BAND = {7332812, 9689594, 11782399, 11047918, 16095940};
    private static final float COS = (float) java.lang.Math.cos(java.lang.Math.toRadians(-5.0d));
    private static final float[] BAND_STOPS = {COS, 0.25f, 0.5f, 0.75f, 1.0f};
    private static final float SIN = (float) java.lang.Math.sin(java.lang.Math.toRadians(-5.0d));
    private static final int[] RIB = {6283472, 9425914, 10456304, 13073888};
    private static final float[] RIB_STOPS = {COS, 0.45f, 0.75f, 1.0f};
    static final float CAP_FULL = 92.0f;
    private static final float[][] PATHS = {new float[]{40.0f, 230.0f, 110.0f, 150.0f, 150.0f, 170.0f, 200.0f, 95.0f, 270.0f, 20.0f, 320.0f, -10.0f}, new float[]{90.0f, 240.0f, 150.0f, 175.0f, 190.0f, 185.0f, 235.0f, 115.0f, 290.0f, 45.0f, 330.0f, 25.0f}, new float[]{60.0f, 222.0f, 125.0f, 150.0f, 160.0f, 165.0f, 208.0f, CAP_FULL, 272.0f, 18.0f, 320.0f, -12.0f}, new float[]{100.0f, 236.0f, 158.0f, 170.0f, 196.0f, 180.0f, 240.0f, 112.0f, 292.0f, 40.0f, 330.0f, 20.0f}};
    private static final float[] WIDTH = {46.0f, 26.0f, 1.6f, 1.2f};
    private static final float[] BLUR = {16.0f, 16.0f, 2.0f, 2.0f};
    private static final float[] OPACITY = {0.85f, 0.6f, 0.55f, 0.4f};

    private GlowArt() {
    }

    static int[] render(int i, int i2, float f) {
        return render(i, i2, f, true);
    }

    static int[] render(int i, int i2, float f, boolean z) {
        float f2 = i / f;
        float f3 = i2 / f;
        int[] iArr = new int[i * i2];
        float[] fArr = new float[3];
        float[][] fArr2 = {new float[3], new float[3], new float[3]};
        app.personal.habits.GlowArt.Ribbon[] ribbons = z ? ribbons(false, f2, f3) : new app.personal.habits.GlowArt.Ribbon[0];
        app.personal.habits.GlowArt.Ribbon[] ribbons2 = z ? ribbons(true, f2, f3) : new app.personal.habits.GlowArt.Ribbon[0];
        java.util.Random random = new java.util.Random(11L);
        int i3 = 0;
        while (true) {
            int i4 = i3;
            if (i4 < i2) {
                float f4 = (i4 + 0.5f) / f;
                int i5 = 0;
                while (true) {
                    int i6 = i5;
                    if (i6 < i) {
                        color((i6 + 0.5f) / f, f4, f2, f3, ribbons, ribbons2, fArr, fArr2);
                        iArr[(i4 * i) + i6] = (q(fArr[0], random) << 16) | (-16777216) | (q(fArr[1], random) << 8) | q(fArr[2], random);
                        i5 = i6 + 1;
                    }
                }
                i3 = i4 + 1;
            } else {
                return iArr;
            }
        }
    }

    private static int q(float f, java.util.Random random) {
        int round = java.lang.Math.round((255.0f * f) + ((random.nextFloat() - 0.5f) * 0.9f));
        if (round < 0) {
            return 0;
        }
        if (round <= 255) {
            return round;
        }
        return 255;
    }

    static void color(float f, float f2, float f3, float f4, app.personal.habits.GlowArt.Ribbon[] ribbonArr, app.personal.habits.GlowArt.Ribbon[] ribbonArr2, float[] fArr, float[][] fArr2) {
        float ch = ch(BASE, 16);
        float ch2 = ch(BASE, 8);
        float ch3 = ch(BASE, 0);
        float radial = radial(f - f3, f2 - f4, 0.7f * f3, 0.4f * f4) * 0.3f;
        float f5 = ch + ((0.38431373f - ch) * radial);
        float f6 = ch2 + ((0.2901961f - ch2) * radial);
        float f7 = ch3 + (radial * (0.5254902f - ch3));
        float radial2 = radial(f, f2, 0.7f * f3, 0.4f * f4) * 0.3f;
        float f8 = f5 + ((0.28235295f - f5) * radial2);
        float f9 = f6 + ((0.47843137f - f6) * radial2);
        float f10 = f7 + (radial2 * (0.54901963f - f7));
        float[] fArr3 = fArr2[0];
        float band = band(f, f2, f3, f4, fArr3) * 0.25f;
        float f11 = f8 + (fArr3[0] * band * (1.0f - f8));
        float f12 = f9 + (fArr3[1] * band * (1.0f - f9));
        float f13 = f10 + (fArr3[2] * band * (1.0f - f10));
        float[] fArr4 = fArr2[1];
        float f14 = COS;
        float f15 = COS;
        float f16 = COS;
        if (layer(ribbonArr, f, f2, 0.55f, fArr4, fArr2[2])) {
            float f17 = fArr4[0];
            float f18 = fArr4[1];
            f16 = fArr4[2];
            f15 = f18;
            f14 = f17;
        }
        if (layer(ribbonArr2, f, f2, 0.45f, fArr4, fArr2[2])) {
            f14 += fArr4[0] * (1.0f - f14);
            f15 += fArr4[1] * (1.0f - f15);
            f16 += fArr4[2] * (1.0f - f16);
        }
        float f19 = 1.0f;
        float smooth = f2 <= CAP_FROM ? COS : f2 >= CAP_FULL ? 1.0f : smooth((f2 - CAP_FROM) / 28.0f);
        if (smooth > COS && (f14 > COS || f15 > COS || f16 > COS)) {
            double lumF = lumF(f11, f12, f13);
            double lumF2 = lumF(((1.0f - f11) * f14) + f11, ((1.0f - f12) * f15) + f12, ((1.0f - f13) * f16) + f13);
            if (lumF2 > lumF) {
                double max = java.lang.Math.max(MAX_LUM, MAX_LUM - lumF);
                double exp = lumF2 + (smooth * ((lumF + (max * (1.0d - java.lang.Math.exp((-(lumF2 - lumF)) / java.lang.Math.max(1.0E-6d, max))))) - lumF2));
                if (exp < lumF2) {
                    f19 = COS;
                    float f20 = 1.0f;
                    int i = 0;
                    while (true) {
                        int i2 = i;
                        if (i2 >= 14) {
                            break;
                        }
                        float f21 = (f19 + f20) / 2.0f;
                        if (lumF((f21 * f14 * (1.0f - f11)) + f11, (f21 * f15 * (1.0f - f12)) + f12, (f21 * f16 * (1.0f - f13)) + f13) > exp) {
                            f20 = f21;
                        } else {
                            f19 = f21;
                        }
                        i = i2 + 1;
                    }
                }
            }
        }
        fArr[0] = (f19 * f14 * (1.0f - f11)) + f11;
        fArr[1] = (f19 * f15 * (1.0f - f12)) + f12;
        fArr[2] = (f19 * f16 * (1.0f - f13)) + f13;
    }

    private static double lumOf(int i) {
        return lumF(((i >> 16) & 255) / 255.0f, ((i >> 8) & 255) / 255.0f, (i & 255) / 255.0f);
    }

    private static float smooth(float f) {
        return f * f * (3.0f - (2.0f * f));
    }

    private static double lin(double d) {
        return d <= 0.03928d ? d / 12.92d : java.lang.Math.pow((0.055d + d) / 1.055d, 2.4d);
    }

    static double lumF(float f, float f2, float f3) {
        return (0.2126d * lin(f)) + (0.7152d * lin(f2)) + (0.0722d * lin(f3));
    }

    private static float ch(int i, int i2) {
        return ((i >> i2) & 255) / 255.0f;
    }

    private static float radial(float f, float f2, float f3, float f4) {
        return java.lang.Math.max(COS, 1.0f - (((float) java.lang.Math.sqrt(((f / f3) * (f / f3)) + ((f2 / f4) * (f2 / f4)))) / 0.72f));
    }

    private static float band(float f, float f2, float f3, float f4, float[] fArr) {
        float f5 = f - (0.5f * f3);
        float f6 = f2 - (0.45f * f4);
        float f7 = (COS * f5) + (SIN * f6);
        float f8 = ((-f5) * SIN) + (f6 * COS);
        float f9 = 0.8f * f3;
        float cover = cover(java.lang.Math.abs(f8), 0.15f * f4 * ((float) java.lang.Math.sqrt(java.lang.Math.max(0.05f, 1.0f - ((f7 / f9) * (f7 / f9))))), SIGMA);
        float cover2 = cover(java.lang.Math.abs(f7), f9, SIGMA);
        grad(BAND, BAND_STOPS, java.lang.Math.max(COS, java.lang.Math.min(1.0f, (f7 + f9) / (f9 * 2.0f))), fArr);
        return cover * cover2;
    }

    static float cover(float f, float f2, float f3) {
        return phi((f2 - f) / f3) - phi(((-f2) - f) / f3);
    }

    private static float phi(float f) {
        return 0.5f * (1.0f + erf(f / 1.4142135f));
    }

    private static float erf(float f) {
        float f2 = f < COS ? -1.0f : 1.0f;
        float abs = 1.0f / ((0.3275911f * java.lang.Math.abs(f)) + 1.0f);
        return f2 * (1.0f - (((float) java.lang.Math.exp(r2 * (-r2))) * (abs * ((((((((1.0614054f * abs) - 1.4531521f) * abs) + 1.4214138f) * abs) - 0.28449672f) * abs) + 0.2548296f))));
    }

    private static void grad(int[] iArr, float[] fArr, float f, float[] fArr2) {
        int i = 0;
        while (i < fArr.length - 2 && f > fArr[i + 1]) {
            i++;
        }
        float max = java.lang.Math.max(COS, java.lang.Math.min(1.0f, (f - fArr[i]) / (fArr[i + 1] - fArr[i])));
        for (int i2 = 0; i2 < 3; i2++) {
            int i3 = 16 - (i2 * 8);
            float f2 = ((iArr[i] >> i3) & 255) / 255.0f;
            fArr2[i2] = (((((iArr[i + 1] >> i3) & 255) / 255.0f) - f2) * max) + f2;
        }
    }

    static final class Ribbon {
        float b;
        float blur;
        boolean flip;
        float l;
        float maxX;
        float maxY;
        float minX;
        float minY;
        float opacity;
        float[] pts;
        float r;
        float sx;
        float sy;
        float t;
        float width;
        float x0;
        float y0;

        Ribbon() {
        }
    }

    private static app.personal.habits.GlowArt.Ribbon[] ribbons(boolean z, float f, float f2) {
        float[] fArr;
        app.personal.habits.GlowArt.Ribbon[] ribbonArr = new app.personal.habits.GlowArt.Ribbon[PATHS.length];
        for (int i = 0; i < PATHS.length; i++) {
            float[] fArr2 = PATHS[i];
            app.personal.habits.GlowArt.Ribbon ribbon = new app.personal.habits.GlowArt.Ribbon();
            ribbon.pts = new float[98];
            float f3 = (2.0f * fArr2[6]) - fArr2[4];
            float f4 = (2.0f * fArr2[7]) - fArr2[5];
            int i2 = 0;
            int i3 = 0;
            while (i2 <= 48) {
                if (i2 <= 24) {
                    fArr = new float[]{fArr2[0], fArr2[1], fArr2[2], fArr2[3], fArr2[4], fArr2[5], fArr2[6], fArr2[7]};
                } else {
                    fArr = new float[]{fArr2[6], fArr2[7], f3, f4, fArr2[8], fArr2[9], fArr2[10], fArr2[11]};
                }
                float f5 = (i2 <= 24 ? i2 : i2 - 24) / 24;
                float f6 = 1.0f - f5;
                int i4 = i3 + 1;
                ribbon.pts[i3] = (f6 * f6 * f6 * fArr[0]) + (3.0f * f6 * f6 * f5 * fArr[2]) + (3.0f * f6 * f5 * f5 * fArr[4]) + (f5 * f5 * f5 * fArr[6]);
                i3 = i4 + 1;
                ribbon.pts[i4] = (f5 * f5 * f5 * fArr[7]) + (f6 * 3.0f * f5 * f5 * fArr[5]) + (f6 * f6 * f6 * fArr[1]) + (3.0f * f6 * f6 * f5 * fArr[3]);
                i2++;
            }
            ribbon.minY = Float.MAX_VALUE;
            ribbon.minX = Float.MAX_VALUE;
            ribbon.maxY = -3.4028235E38f;
            ribbon.maxX = -3.4028235E38f;
            for (int i5 = 0; i5 < ribbon.pts.length; i5 += 2) {
                ribbon.minX = java.lang.Math.min(ribbon.minX, ribbon.pts[i5]);
                ribbon.maxX = java.lang.Math.max(ribbon.maxX, ribbon.pts[i5]);
                ribbon.minY = java.lang.Math.min(ribbon.minY, ribbon.pts[i5 + 1]);
                ribbon.maxY = java.lang.Math.max(ribbon.maxY, ribbon.pts[i5 + 1]);
            }
            ribbon.width = WIDTH[i];
            ribbon.blur = BLUR[i];
            ribbon.opacity = OPACITY[i];
            if (z) {
                ribbon.x0 = -40.0f;
                ribbon.y0 = (30.0f + f2) - 230.0f;
                ribbon.sx = 1.0f;
                ribbon.sy = 0.9583333f;
                ribbon.flip = true;
            } else {
                ribbon.x0 = (20.0f + f) - 330.0f;
                ribbon.y0 = -30.0f;
                ribbon.sx = 1.1f;
                ribbon.sy = 1.125f;
                ribbon.flip = false;
            }
            float f7 = (ribbon.width / 2.0f) + (3.5f * ribbon.blur);
            float f8 = ribbon.minX - f7;
            float f9 = ribbon.maxX + f7;
            float f10 = ribbon.minY - f7;
            float f11 = f7 + ribbon.maxY;
            ribbon.l = (f8 * ribbon.sx) + ribbon.x0;
            ribbon.r = ribbon.x0 + (f9 * ribbon.sx);
            if (ribbon.flip) {
                ribbon.t = ((240.0f - f11) * ribbon.sy) + ribbon.y0;
                ribbon.b = ribbon.y0 + ((240.0f - f10) * ribbon.sy);
            } else {
                ribbon.t = ribbon.y0 + (ribbon.sy * f10);
                ribbon.b = (f11 * ribbon.sy) + ribbon.y0;
            }
            ribbonArr[i] = ribbon;
        }
        return ribbonArr;
    }

    private static boolean layer(app.personal.habits.GlowArt.Ribbon[] ribbonArr, float f, float f2, float f3, float[] fArr, float[] fArr2) {
        boolean z;
        float f4 = COS;
        float f5 = COS;
        float f6 = COS;
        float f7 = COS;
        boolean z2 = false;
        int length = ribbonArr.length;
        int i = 0;
        while (i < length) {
            app.personal.habits.GlowArt.Ribbon ribbon = ribbonArr[i];
            if (f < ribbon.l || f > ribbon.r || f2 < ribbon.t) {
                z = z2;
            } else if (f2 > ribbon.b) {
                z = z2;
            } else {
                float f8 = (f - ribbon.x0) / ribbon.sx;
                float f9 = (f2 - ribbon.y0) / ribbon.sy;
                if (ribbon.flip) {
                    f9 = 240.0f - f9;
                }
                float cover = cover(dist(ribbon.pts, f8, f9), ribbon.width / 2.0f, ribbon.blur) * ribbon.opacity;
                if (cover < 1.0E-4f) {
                    z = z2;
                } else {
                    grad(RIB, RIB_STOPS, java.lang.Math.max(COS, java.lang.Math.min(1.0f, ((((f8 - ribbon.minX) / (ribbon.maxX - ribbon.minX)) + 1.0f) - ((f9 - ribbon.minY) / (ribbon.maxY - ribbon.minY))) / 2.0f)), fArr2);
                    f4 = (fArr2[0] * cover) + ((1.0f - cover) * f4);
                    f5 = (fArr2[1] * cover) + ((1.0f - cover) * f5);
                    f6 = (fArr2[2] * cover) + ((1.0f - cover) * f6);
                    z = true;
                    f7 = cover + ((1.0f - cover) * f7);
                }
            }
            i++;
            z2 = z;
        }
        fArr[0] = f4 * f3;
        fArr[1] = f5 * f3;
        fArr[2] = f6 * f3;
        return z2;
    }

    private static float dist(float[] fArr, float f, float f2) {
        float f3 = Float.MAX_VALUE;
        for (int i = 0; i + 3 < fArr.length; i += 2) {
            float f4 = fArr[i];
            float f5 = fArr[i + 1];
            float f6 = fArr[i + 2] - f4;
            float f7 = fArr[i + 3] - f5;
            float f8 = (f6 * f6) + (f7 * f7);
            float max = java.lang.Math.max(COS, java.lang.Math.min(1.0f, f8 == COS ? 0.0f : (((f - f4) * f6) + ((f2 - f5) * f7)) / f8));
            float f9 = (f4 + (f6 * max)) - f;
            float f10 = ((max * f7) + f5) - f2;
            f3 = java.lang.Math.min(f3, (f10 * f10) + (f9 * f9));
        }
        return (float) java.lang.Math.sqrt(f3);
    }

    static double lum(int i) {
        double[] dArr = new double[3];
        for (int i2 = 0; i2 < 3; i2++) {
            double d = ((i >> (16 - (i2 * 8))) & 255) / 255.0d;
            dArr[i2] = d <= 0.03928d ? d / 12.92d : java.lang.Math.pow((d + 0.055d) / 1.055d, 2.4d);
        }
        return (0.2126d * dArr[0]) + (0.7152d * dArr[1]) + (0.0722d * dArr[2]);
    }

    static double contrast(int i, int i2) {
        double lum = lum(i);
        double lum2 = lum(i2);
        return (java.lang.Math.max(lum, lum2) + 0.05d) / (java.lang.Math.min(lum, lum2) + 0.05d);
    }

    static int over(int i, int i2) {
        float f = ((i >>> 24) & 255) / 255.0f;
        int i3 = -16777216;
        for (int i4 = 0; i4 < 3; i4++) {
            i3 |= java.lang.Math.round((((i >> r3) & 255) * f) + (((i2 >> r3) & 255) * (1.0f - f))) << (16 - (i4 * 8));
        }
        return i3;
    }

    static int brightest(int[] iArr) {
        int i = iArr[0];
        double lum = lum(i);
        int length = iArr.length;
        int i2 = 0;
        while (i2 < length) {
            int i3 = iArr[i2];
            double lum2 = lum(i3);
            if (lum2 <= lum) {
                lum2 = lum;
                i3 = i;
            }
            i2++;
            lum = lum2;
            i = i3;
        }
        return i;
    }
}
