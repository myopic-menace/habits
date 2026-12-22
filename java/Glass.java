package app.personal.habits;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/**
 * The surfaces every screen is built from, in Duskfall 2.1 (see Dusk). The method names and shapes are the ones
 * the older screens in smali/ call, so they pick the new look up without being rewritten.
 */
final class Glass {
    private Glass() {}

    /** Titles, icons and the current choice use the soft mint. Duskfall has one palette, so this no longer changes. */
    static int ACCENT = Dusk.MINT;
    static int ORB2 = Dusk.A2;
    static int ORB3 = Dusk.A3;
    static String accentKey = "cyan";
    /** Kept so saved data and backups that name an accent still load. The picker is no longer shown. */
    static final String[] ACCENTS = {"cyan", "mint", "violet", "coral", "peri", "mono", "you"};
    static final String[] ACCENT_NAMES = {"Aqua", "Teal", "Violet", "Rose", "Periwinkle", "Ice", "Material You"};
    static final int[] AURORA = Dusk.AURORA;

    static final int TEXT = Dusk.TEXT, SUB = Dusk.ON_GLASS, SECOND = Dusk.ON_GLASS, COUNT = Dusk.ON_GLASS, FAINT = 0x66F4F6FA,
            MINT = Dusk.GOOD, CORAL = Dusk.LOW, VIOLET = Dusk.A3, FLAG = Dusk.NEAR, ON_FILL = Dusk.INK, HAIR = Dusk.LINE,
            CARD_STROKE = Dusk.OUTLINE, CHIP_STROKE = Dusk.OUTLINE, BTN_STROKE = Dusk.OUTLINE, CHIP_FILL = 0x14FFFFFF, BTN_FILL = 0x14FFFFFF,
            CARD_FILL = Dusk.SOLID, BG = 0xFF04091A, BG_TOP = 0xFF04091A, BG_BOTTOM = 0xFF000103, OUTLINE = Dusk.OUTLINE;

    static Context app;

    static int accentColor(Context context, String key) { return Dusk.MINT; }

    static void init(Context context) {
        if (app == null) app = context.getApplicationContext();
        Dusk.init(context);
    }

    static int appTheme() { return R.style.AppTheme; }

    static int dialogTheme() { return R.style.GlassDialog; }

    static float dpf(Context context, float v) { return context.getResources().getDisplayMetrics().density * v; }

    /** The one card. */
    static Drawable card(Context context) { return new Dusk.Card(context, Dusk.Card.FULL, 0f); }

    /** The one card; the radius asked for only tells Dusk which kind of card the screen is making. */
    static Drawable card(Context context, float radius) { return new Dusk.Card(context, Dusk.Card.FULL, radius); }

    /** Dialogs, menus and the undo bar: solid, never frosted. */
    static Drawable panel(Context context, float radius) { return new Dusk.Card(context, Dusk.Card.SHEET, radius); }

    static Drawable bar(Context context, float radius) { return new Dusk.Card(context, Dusk.Card.BAR, radius); }

    /** The aurora blend as a pill: the main button and the round add button. */
    static Drawable aurora(Context context, float radius) { return Dusk.aurora(context, radius, true); }

    /** A chip, a field or a small round button: a faint fill and the faint outline, no shadow. */
    static Drawable pill(Context context, int fill, int stroke, float radius) {
        return new Panel(fill, stroke, dpf(context, 1f), dpf(context, radius));
    }

    /** The current choice, or a status banner in its status colour. */
    static Drawable selected(Context context, int color, float radius) {
        return new Panel(Pal.alpha(color, 38), Pal.alpha(color, 150), dpf(context, 1f), dpf(context, radius));
    }

    static Drawable background() { return new Dusk.Sky(); }

    static final class Panel extends Drawable {
        private final float radius, strokeW;
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG), stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();

        Panel(int fillColor, int strokeColor, float strokeWidth, float radius) {
            this.radius = radius;
            strokeW = strokeWidth;
            fill.setColor(fillColor);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeWidth(strokeWidth);
            stroke.setColor(strokeColor);
        }

        @Override public void draw(Canvas canvas) {
            Rect b = getBounds();
            float h = strokeW / 2f;
            r.set(b.left + h, b.top + h, b.right - h, b.bottom - h);
            float rad = Math.min(radius, Math.min(r.width(), r.height()) / 2f);
            canvas.drawRoundRect(r, rad, rad, fill);
            if (stroke.getColor() != 0) canvas.drawRoundRect(r, rad, rad, stroke);
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
