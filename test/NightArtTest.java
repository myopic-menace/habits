package app.personal.habits;

/** Night sky: right size, opaque, darker at the top than the bottom, and secondary text keeps 7:1 against the glow at its brightest. */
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
        double max = lum(plain[(int) (w * 0.9f)]);   // the navy glow's centre, top right (stars are single soft pixels)
        double ratio = (lum(0xFFCAD4E5) + 0.05) / (max + 0.05);   // secondary text on the brightest point
        if (ratio < 7) throw new AssertionError("contrast " + ratio);
        if (lum(px[w / 4]) > lum(px[(h - 1) * w + w / 4])) throw new AssertionError("top should be darker");
        System.out.println("NIGHTART OK contrast " + String.format("%.1f", ratio));
    }
}
