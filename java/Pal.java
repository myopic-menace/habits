package app.personal.habits;

/** The old palette's names, now holding Duskfall 2.1 colours, for the screens that still ask for them by name. */
public final class Pal {
    private Pal() {}

    public static final int AQUA = Dusk.A1;
    public static final int[] AURORA = Dusk.AURORA;
    public static final int BASE = 0xFF04091A;
    public static final int BOTTOM = 0xFF000103;
    public static final int CARD = Dusk.SOLID;
    public static final int DIVIDER = 0xFF2A3350;
    public static final int HIGHLIGHT = 0xFF2A3350;
    public static final int ICE = Dusk.MINT;
    public static final int INK = Dusk.INK;
    public static final int LAVENDER = Dusk.A3;
    public static final int LINK = Dusk.A2;
    public static final int MIST = Dusk.MUTED;
    public static final int MUTED = Dusk.MUTED;
    public static final int PERI = Dusk.NEAR;
    public static final int RAISED = 0xFF1A2238;
    public static final int ROSE = Dusk.LOW;
    public static final int SECOND = Dusk.ON_GLASS;
    public static final int SKY = Dusk.A2;
    public static final int TEAL = Dusk.GOOD;
    public static final int TEXT = Dusk.TEXT;
    public static final int TOP = 0xFF04091A;
    public static final int VIOLET = Dusk.A3;

    public static int alpha(int color, int alpha) { return (0xFFFFFF & color) | (alpha << 24); }
}
