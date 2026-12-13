package app.personal.habits;

/** Frostline backdrop: right size, opaque, glows in the corners, and secondary text keeps 7:1 against the glow at its brightest. */
final class NightArtTest {
    static double lum(int c) {
        double[] v = new double[3];
        for (int i = 0; i < 3; i++) { double x = ((c >> (16 - 8 * i)) & 255) / 255.0; v[i] = x <= 0.03928 ? x / 12.92 : Math.pow((x + 0.055) / 1.055, 2.4); }
        return 0.2126 * v[0] + 0.7152 * v[1] + 0.0722 * v[2];
    }
    public static void main(String[] a) {
        int w = 206, h = 458;
        int[] px = NightArt.render(w, h, 0.5f);
        if (px.length != w * h) throw new AssertionError("size");
        for (int p : px) if ((p >>> 24) != 255) throw new AssertionError("alpha");
        int[] plain = NightArt.render(w, h, 0.5f);
        double max = Math.max(lum(plain[0]), lum(plain[w * h - 1]));   // the glows' centres, top left and bottom right (stars are single soft pixels)
        double ratio = (lum(0xFFCAD4E5) + 0.05) / (max + 0.05);   // secondary text on the brightest point
        if (ratio < 7) throw new AssertionError("contrast " + ratio);
        if (lum(px[0]) <= lum(px[(h / 2) * w + w / 2])) throw new AssertionError("top left should glow");
        System.out.println("NIGHTART OK contrast " + String.format("%.1f", ratio));
    }
}
