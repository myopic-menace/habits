package app.personal.habits;

/**
 * Frostline backdrop behind every screen: dark slate (#0F1626) with a faint teal glow top left and a
 * plum glow bottom right, plus a few faint stars in the upper third. Plain Java so it can be tested off
 * the phone; Glass.Orbs turns the pixels into a bitmap and caches it. The glows stay dim enough that
 * secondary text keeps 7:1 against their brightest point.
 */
final class NightArt {
    private NightArt() {}

    static final int MID = 0xFF0F1626, TEAL = 0x487A8C, PLUM = 0x624A86, STAR = 0xD3EFF7;
    static final float GLOW = 0.36f;

    static int[] render(int w, int h, float pxPerDp) {
        int[] px = new int[w * h];
        float rx = w * 0.95f, ry = h * 0.46f;
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int c = MID;
                float dx = x / rx, dy = y / ry, d = (float) Math.sqrt(dx * dx + dy * dy) / 0.72f;
                if (d < 1) c = mix(c, 0xFF000000 | TEAL, GLOW * (1 - d) * (1 - d));
                dx = (w - 1 - x) / rx; dy = (h - 1 - y) / ry; d = (float) Math.sqrt(dx * dx + dy * dy) / 0.72f;
                if (d < 1) c = mix(c, 0xFF000000 | PLUM, GLOW * (1 - d) * (1 - d));
                px[y * w + x] = c;
            }
        }
        long seed = 7;
        int n = Math.max(12, Math.round(w * h / (pxPerDp * pxPerDp) / 6500f));
        for (int i = 0; i < n; i++) {
            seed = seed * 16807 % 2147483647; int x = (int) (w * (seed / 2147483647f));
            seed = seed * 16807 % 2147483647; int y = (int) (h * 0.3f * (seed / 2147483647f));
            seed = seed * 16807 % 2147483647; float k = seed / 2147483647f;
            if (x >= 0 && x < w && y >= 0 && y < h) px[y * w + x] = mix(px[y * w + x], 0xFF000000 | STAR, 0.15f + 0.35f * k);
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
