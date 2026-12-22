package app.personal.habits;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/**
 * The bottom bar in Duskfall 2.1: the same card as everything else, with icons and names (Ev's pick), and a short
 * aurora line under the open tab that slides to the new tab at one length.
 */
final class Horizon {
    private Horizon() {}

    static Drawable bar(Context c, float radiusDp) { return new Dusk.Card(c, Dusk.Card.BAR, radiusDp); }

    /**
     * The open tab's marker. MainActivity sizes this view to one tab and slides it, so only a 20dp line at its
     * foot is drawn. Same call shape as before; the colours and radius are not used.
     */
    static Drawable star(final Context c, int fillIgnored, int strokeIgnored, float radiusIgnored) {
        final float dp = Dusk.dpf(c, 1);
        return new Drawable() {
            final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            final RectF r = new RectF();
            int lw = -1;
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                float w = 20 * dp, h = 3 * dp, cx = b.exactCenterX(), y = b.bottom - 3 * dp;
                r.set(cx - w / 2, y - h, cx + w / 2, y);
                if (b.width() != lw) {
                    lw = b.width();
                    p.setShader(new LinearGradient(r.left, 0, r.right, 0, Dusk.AURORA, Dusk.AURORA_AT, Shader.TileMode.CLAMP));
                }
                cv.drawRoundRect(r, h / 2, h / 2, p);
            }
            @Override public void setAlpha(int a) { p.setAlpha(a); }
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }
}
