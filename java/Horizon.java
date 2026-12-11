package app.personal.habits;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/**
 * The tab bar as Discovery's installer horizon: a dark floating panel crossed by the aurora line,
 * with a four-point star sitting on the line above the open tab (the star rides the moving pill).
 */
final class Horizon {
    private Horizon() {}

    static final int[] AURORA = {0xFF86DCCB, 0xFFA8E4F2, 0xFFBFD2FF, 0xFFB3A4E8, 0xFFEFA8C8};

    static float dpf(Context c, float v) { return c.getResources().getDisplayMetrics().density * v; }

    /** The bar: same call shape as Glass.bar. The line runs where the tab row starts (the bar's top padding, 6dp). */
    static Drawable bar(final Context c, float radiusDp) {
        final float dp = dpf(c, 1);
        return new Drawable() {
            final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG), edge = new Paint(Paint.ANTI_ALIAS_FLAG), line = new Paint(Paint.ANTI_ALIAS_FLAG);
            final RectF r = new RectF();
            int lw = -1;
            {
                fill.setColor(0xD60B1220);
                edge.setStyle(Paint.Style.STROKE);
                edge.setStrokeWidth(dp);
                edge.setColor(0x1FFFFFFF);
                line.setStrokeWidth(dp * 1.5f);
            }
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                float rad = dp * 16;
                r.set(b.left + dp / 2, b.top + dp / 2, b.right - dp / 2, b.bottom - dp / 2);
                cv.drawRoundRect(r, rad, rad, fill);
                cv.drawRoundRect(r, rad, rad, edge);
                if (b.width() != lw) {
                    lw = b.width();
                    line.setShader(new LinearGradient(b.left + rad, 0, b.right - rad, 0, AURORA, null, Shader.TileMode.CLAMP));
                }
                float y = b.top + dp * 6;
                cv.drawLine(b.left + rad * 0.6f, y, b.right - rad * 0.6f, y, line);
            }
            @Override public void setAlpha(int a) {}
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }

    /** The marker for the open tab: same call shape as Glass.pill (colours and radius are not used). */
    static Drawable star(final Context c, int fillIgnored, int strokeIgnored, float radiusIgnored) {
        final float dp = dpf(c, 1);
        return new Drawable() {
            final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            final Path path = new Path();
            { p.setColor(0xFFF0F4FA); }
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                float cx = b.exactCenterX(), cy = b.top, r = dp * 7, k = r * 0.16f;
                path.reset();
                path.moveTo(cx, cy - r);
                path.quadTo(cx + k, cy - k, cx + r, cy);
                path.quadTo(cx + k, cy + k, cx, cy + r);
                path.quadTo(cx - k, cy + k, cx - r, cy);
                path.quadTo(cx - k, cy - k, cx, cy - r);
                path.close();
                cv.drawPath(path, p);
            }
            @Override public void setAlpha(int a) { p.setAlpha(a); }
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }
}
