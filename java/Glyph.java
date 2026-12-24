package app.personal.habits;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.ReplacementSpan;
import android.util.TypedValue;
import android.widget.TextView;

/** Small icons inside a line of text. Each is one private character that is drawn as the icon. */
final class Glyph {
    static final String FLAME = "\ue001", BELL = "\ue002", REPEAT = "\ue003", FLAG = "\ue004", SWORD = "\ue005", PLAY = "\ue006", SUN = "\ue007",
            MOON = "\ue008", STAR = "\ue009", WARN = "\ue00a", CHECK = "\ue00b", DICE = "\ue00c", PAUSE = "\ue00d", PENCIL = "\ue00e";
    private static final char FIRST = '\ue001';
    private static final String[] ICONS = {"flame", "bell", "repeat", "flag", "sword", "player-play", "sun", "moon", "star", "alert-triangle", "check", "dice-5", "player-pause", "pencil"};

    private Glyph() {}

    private static boolean marker(char c) { return c >= FIRST && c < FIRST + ICONS.length; }

    static boolean has(CharSequence s) {
        if (s == null) return false;
        for (int i = 0; i < s.length(); i++) if (marker(s.charAt(i))) return true;
        return false;
    }

    /** The words without the icons, for notifications and toasts. */
    static String plain(CharSequence s) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            if (!marker(s.charAt(i))) sb.append(s.charAt(i));
            else if (i + 1 < s.length() && s.charAt(i + 1) == ' ') i++;
        }
        return sb.toString().trim();
    }

    static CharSequence rich(Context context, CharSequence s) {
        SpannableStringBuilder b = new SpannableStringBuilder(s);
        for (int i = 0; i < b.length(); i++) {
            if (!marker(b.charAt(i))) continue;
            Span span = new Span(context, ICONS[b.charAt(i) - FIRST]);
            ForegroundColorSpan[] c = b.getSpans(i, i + 1, ForegroundColorSpan.class);
            if (c.length > 0) { span.fixed = true; span.color = c[c.length - 1].getForegroundColor(); }
            b.setSpan(span, i, i + 1, 33);
            // An icon stays on the same line as the word it belongs to.
            if (i + 1 < b.length() && b.charAt(i + 1) == ' ') b.replace(i + 1, i + 2, String.valueOf(U.NB));
        }
        return b;
    }

    private static final class Span extends ReplacementSpan {
        int color;
        boolean fixed;
        private final Drawable d;

        Span(Context context, String icon) { d = Ico.get(context, icon, -1); }

        private static int size(Paint p) { return Math.round(p.getTextSize() * 1.12f); }

        @Override public int getSize(Paint p, CharSequence s, int from, int to, Paint.FontMetricsInt fm) { return size(p); }

        @Override public void draw(Canvas canvas, CharSequence s, int from, int to, float x, int top, int y, int bottom, Paint p) {
            if (d == null) return;
            int size = size(p);
            Paint.FontMetrics m = p.getFontMetrics();
            int l = Math.round(x), t = Math.round(y + (m.descent + m.ascent) / 2f - size / 2f);
            d.setBounds(l, t, l + size, t + size);
            d.setTint(fixed ? color : p.getColor());
            d.draw(canvas);
        }
    }

    static final class Text extends TextView {
        private boolean fit;
        private float full;

        Text(Context context) { super(context); }

        @Override public void setText(CharSequence s, BufferType type) {
            super.setText(has(s) ? rich(getContext(), s) : s, type);
        }

        /** Keeps short words on one line by making them a little smaller when there is no room, instead of cutting them. */
        void fit(boolean tight) {
            if (fit) return;
            fit = true;
            // Labels in narrow places follow the phone's text size part of the way, so neighbours stay the same size.
            float d = getResources().getDisplayMetrics().density, most = getTextSize() / getResources().getDisplayMetrics().scaledDensity * d * 1.3f;
            if (tight && getTextSize() > most) super.setTextSize(TypedValue.COMPLEX_UNIT_PX, most);
            full = getTextSize();
            setSingleLine(true);
            setEllipsize(TextUtils.TruncateAt.END);
        }

        @Override protected void onMeasure(int ws, int hs) {
            if (fit && MeasureSpec.getMode(ws) != MeasureSpec.UNSPECIFIED && full > 0) {
                float room = MeasureSpec.getSize(ws) - getTotalPaddingLeft() - getTotalPaddingRight() - ((getGravity() & 7) == 1 ? 4 * getResources().getDisplayMetrics().density : 0), size = full;
                android.text.TextPaint p = new android.text.TextPaint(getPaint());
                CharSequence s = getTransformationMethod() == null ? getText() : getTransformationMethod().getTransformation(getText(), this);
                for (p.setTextSize(size); size > full * .6f && android.text.Layout.getDesiredWidth(s, p) + 1 > room; ) p.setTextSize(size -= full * .04f);
                if (Math.abs(size - getTextSize()) > .5f) super.setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
            }
            super.onMeasure(ws, hs);
        }
    }

    static void fit(TextView t) { if (t instanceof Text) ((Text) t).fit(false); }

    /** The same for a row of small labels side by side. */
    static void tight(TextView t) { if (t instanceof Text) ((Text) t).fit(true); }
}
