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
 * The tab bar in the Frostline look: a floating glass switcher whose open tab sits in a slate pill.
 * (Was the Discovery horizon with an aurora line and a star in 6.0.)
 */
final class Horizon {
    private Horizon() {}

    static final int[] AURORA = {0xFF86DCCB, 0xFFA8E4F2, 0xFFBFD2FF, 0xFFB3A4E8, 0xFFEFA8C8};

    static float dpf(Context c, float v) { return c.getResources().getDisplayMetrics().density * v; }

    /**
     * Frostline switcher: a floating glass bar (plum-tinted navy with a soft top sheen), radius 28dp,
     * 1px ice edge and a faint highlight along the top. Same call shape as Glass.bar. Android can't blur
     * what is behind a view on every phone, so the fill is nearly opaque.
     */
    static Drawable bar(final Context c, float radiusDp) {
        final float dp = dpf(c, 1);
        return new Drawable() {
            final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG), sheen = new Paint(Paint.ANTI_ALIAS_FLAG),
                    edge = new Paint(Paint.ANTI_ALIAS_FLAG), hi = new Paint(Paint.ANTI_ALIAS_FLAG);
            final RectF r = new RectF();
            int lh = -1;
            {
                fill.setColor(FILL);
                edge.setStyle(Paint.Style.STROKE);
                edge.setStrokeWidth(dp);
                edge.setColor(EDGE);
                hi.setStrokeWidth(dp);
                hi.setColor(HIGHLIGHT);
            }
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                float rad = Math.min(dp * 28, b.height() / 2f);
                r.set(b.left + dp / 2, b.top + dp / 2, b.right - dp / 2, b.bottom - dp / 2);
                if (b.height() != lh) {
                    lh = b.height();
                    sheen.setShader(new LinearGradient(b.left, b.top, b.left + b.height() * 0.4f, b.bottom,
                            new int[]{0x1AFFFFFF, 0x05FFFFFF, 0x05FFFFFF}, new float[]{0f, 0.44f, 1f}, Shader.TileMode.CLAMP));
                }
                cv.drawRoundRect(r, rad, rad, fill);
                cv.drawRoundRect(r, rad, rad, sheen);
                cv.drawRoundRect(r, rad, rad, edge);
                cv.drawLine(b.left + rad, b.top + dp * 1.5f, b.right - rad, b.top + dp * 1.5f, hi);
            }
            @Override public void setAlpha(int a) {}
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }

    static final int FILL = 0xEB222848, EDGE = 0x29D3EFF7, HIGHLIGHT = 0x24FFFFFF, SELECTED = 0xFF37485C;

    /**
     * The open tab's marker: a solid selected-slate pill with an ice edge (Frostline: the current tab is
     * slate, not aqua). Same call shape as Glass.pill; colours and radius are not used. The pill view
     * slides under the tabs, so the marker follows it.
     */
    static Drawable star(final Context c, int fillIgnored, int strokeIgnored, float radiusIgnored) {
        final float dp = dpf(c, 1);
        return new Drawable() {
            final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG), edge = new Paint(Paint.ANTI_ALIAS_FLAG), hi = new Paint(Paint.ANTI_ALIAS_FLAG);
            final RectF r = new RectF();
            {
                p.setColor(SELECTED);
                edge.setStyle(Paint.Style.STROKE);
                edge.setStrokeWidth(dp);
                edge.setColor(EDGE);
                hi.setStrokeWidth(dp);
                hi.setColor(HIGHLIGHT);
            }
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                r.set(b.left + dp / 2, b.top + dp / 2, b.right - dp / 2, b.bottom - dp / 2);
                float rad = Math.min(dp * 18, r.height() / 2f);
                cv.drawRoundRect(r, rad, rad, p);
                cv.drawRoundRect(r, rad, rad, edge);
                cv.drawLine(r.left + rad, r.top + dp, r.right - rad, r.top + dp, hi);
            }
            @Override public void setAlpha(int a) { p.setAlpha(a); edge.setAlpha(a * 0x29 / 255); }
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }
}
