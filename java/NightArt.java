package app.personal.habits;

/**
 * Discovery's night sky behind every screen (replaces the Noctilucent Glow ribbons in 6.0): darkest
 * at the top, a soft navy glow top-right and a scatter of faint stars in the upper third. Plain Java
 * so it can be tested off the phone; Glass.Orbs turns the pixels into a bitmap and caches it.
 */
final class NightArt {
    private NightArt() {}

    static final int TOP = 0xFF0B1220, MID = 0xFF0F1626, BOTTOM = 0xFF151D33, GLOW = 0x22305A, STAR = 0xD3EFF7;

    static int[] render(int w, int h, float pxPerDp) {
        int[] px = new int[w * h];
        float gx = w * 0.9f, gr = Math.max(w, h) * 0.55f;
        for (int y = 0; y < h; y++) {
            float t = h <= 1 ? 0 : y / (float) (h - 1);
            int base = t < 0.45f ? mix(TOP, MID, t / 0.45f) : mix(MID, BOTTOM, (t - 0.45f) / 0.55f);
            for (int x = 0; x < w; x++) {
                float d = (float) Math.sqrt((x - gx) * (x - gx) + (float) y * y) / gr;
                float a = d >= 1 ? 0 : 0.63f * (1 - d) * (1 - d);
                px[y * w + x] = a <= 0 ? base : mix(base, 0xFF000000 | GLOW, a);
            }
        }
        long seed = 7;
        int n = Math.max(12, Math.round(w * h / (pxPerDp * pxPerDp) / 6500f));
        for (int i = 0; i < n; i++) {
            seed = seed * 16807 % 2147483647; int x = (int) (w * (seed / 2147483647f));
            seed = seed * 16807 % 2147483647; int y = (int) (h * 0.3f * (seed / 2147483647f));
            seed = seed * 16807 % 2147483647; float k = seed / 2147483647f;
            if (x >= 0 && x < w && y >= 0 && y < h) px[y * w + x] = mix(px[y * w + x], 0xFF000000 | STAR, 0.25f + 0.55f * k);
        }
        return px;
    }

    static int mix(int a, int b, float t) {
        t = Math.max(0, Math.min(1, t));
        int r = (int) (((a >> 16) & 255) + (((b >> 16) & 255) - ((a >> 16) & 255)) * t);
        int g = (int) (((a >> 8) & 255) + (((b >> 8) & 255) - ((a >> 8) & 255)) * t);
        int bl = (int) ((a & 255) + ((b & 255) - (a & 255)) * t);
        return 0xFF000000 | (r << 16) | (g << 8) | bl;
    }
}
