package app.personal.habits;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

/**
 * Duskfall 2.1, the look every one of Ev's apps shares: the colours, Jost, the one card, the dusk sky with
 * Habits' own picture (Northern lights, short) on Today, and the pass that fits each page to it.
 *
 * Most screens are still the recovered bytecode in smali/, which builds its views with its own paddings and one
 * card per list row. Rather than rewrite those screens, the card fits the view it is put on (see Card.fit) and
 * MainActivity calls page() after it draws a page, which joins list rows into one card and evens the gaps.
 */
final class Dusk {
    private Dusk() {}

    static final int TEXT = 0xFFF4F6FA, MUTED = 0xFFAEB6CC, ON_GLASS = 0xFFCBD3E8, ON_ART = 0xFFDDE4F6,
            MINT = 0xFFD6F6F2, INK = 0xFF060A14, A1 = 0xFFBAF8F0, A2 = 0xFFB4C0FF, A3 = 0xFFE4C0F4,
            GOOD = 0xFF9FFFE6, NEAR = 0xFFC3D4FF, LOW = 0xFFFFB0C8,
            LINE = 0x1AFFFFFF, TRACK = 0x29FFFFFF, OUTLINE = 0x21FFFFFF, SOLID = 0xFF0E1424;
    static final int[] AURORA = {A1, A2, A3};
    static final float[] AURORA_AT = {0f, .55f, 1f};
    /** Room inside a card, the side margin and the gap between cards, in dp. */
    static final float PAD = 20f, R = 22f;
    static final String HEADER = "dusk:header";

    static Context app;
    private static final Typeface[] faces = new Typeface[4];

    static void init(Context c) { if (app == null && c != null) app = c.getApplicationContext(); }

    /** Jost at 300, 400, 500 or 600. Falls back to the phone's own letters only if the font can't be read. */
    static Typeface jost(int weight) {
        int i = weight <= 300 ? 0 : weight <= 400 ? 1 : weight <= 500 ? 2 : 3;
        Typeface t = faces[i];
        if (t != null) return t;
        String[] names = {"jost_light", "jost_regular", "jost_medium", "jost_semibold"};
        try {
            int id = app.getResources().getIdentifier(names[i], "font", app.getPackageName());
            t = app.getResources().getFont(id);
        } catch (Exception e) {
            t = Typeface.create(i == 0 ? "sans-serif-light" : i >= 2 ? "sans-serif-medium" : "sans-serif", Typeface.NORMAL);
        }
        return faces[i] = t;
    }

    static float dpf(Context c, float v) { return c.getResources().getDisplayMetrics().density * v; }
    static int dp(Context c, float v) { return Math.round(dpf(c, v)); }

    /** A card or section title: Jost 500, 12.5, wide capitals, mint. */
    static void title(TextView t) {
        t.setTypeface(jost(500));
        t.setTextSize(12.5f);
        t.setAllCaps(true);
        t.setLetterSpacing(.16f);
    }

    /** Words that belong in the middle of what holds them, on one line. */
    static void middle(TextView t) { t.setGravity(android.view.Gravity.CENTER_HORIZONTAL); Glyph.fit(t); }

    // ---------------------------------------------------------------- the picture

    private static Bitmap art, frost;
    private static boolean artTried;

    private static void loadArt() {
        if (artTried || app == null) return;
        artTried = true;
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inScaled = false;
            art = BitmapFactory.decodeResource(app.getResources(), app.getResources().getIdentifier("dusk_lights", "drawable", app.getPackageName()), o);
            frost = BitmapFactory.decodeResource(app.getResources(), app.getResources().getIdentifier("dusk_lights_frost", "drawable", app.getPackageName()), o);
        } catch (Exception e) { art = null; frost = null; }
    }

    /**
     * Behind every screen: the Dusk Fade. On Today it also carries the picture at the top, which moves up with
     * the page as it scrolls and never moves by itself.
     */
    static final class Sky extends Drawable {
        boolean art;
        float scroll;
        private final Paint fade = new Paint(), pic = new Paint(Paint.FILTER_BITMAP_FLAG);
        private final RectF dst = new RectF();
        private int lh = -1;
        private boolean lart;

        float artHeight(float width) { loadArt(); return Dusk.art == null ? 0 : width * Dusk.art.getHeight() / Dusk.art.getWidth(); }

        void set(boolean on, float y) {
            if (on == art && y == scroll) return;
            art = on; scroll = y;
            invalidateSelf();
        }

        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            if (b.height() != lh || lart != art) {
                lh = b.height(); lart = art;
                fade.setShader(art
                        ? new LinearGradient(0, b.top, 0, b.bottom, new int[]{0xFF04091A, 0xFF0D1529, 0xFF0B1224, 0xFF000103}, new float[]{0f, .46f, .62f, 1f}, Shader.TileMode.CLAMP)
                        : new LinearGradient(0, b.top, 0, b.bottom, new int[]{0xFF04091A, 0xFF141F38, 0xFF000103}, new float[]{0f, .55f, 1f}, Shader.TileMode.CLAMP));
            }
            c.drawRect(b, fade);
            if (!art) return;
            float h = artHeight(b.width());
            if (h <= 0 || scroll >= h) return;
            dst.set(b.left, b.top - scroll, b.right, b.top - scroll + h);
            c.drawBitmap(Dusk.art, null, dst, pic);
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.OPAQUE; }
    }

    static Sky skyOf(View v) {
        View root = v.getRootView();
        Drawable d = root == null ? null : root.getBackground();
        return d instanceof Sky ? (Sky) d : null;
    }

    // ---------------------------------------------------------------- the one card

    /**
     * The 2.1 card. FULL is the card itself: frosted fill, a faint 1px outline inside the edge, the raised
     * shadow (drawn only outside the card, so it never shows through the glass), 22dp corners. Where the
     * picture is behind it, it shows its own piece of the pre-blurred picture, since Android views can't blur
     * what is behind them. TILE is a chip or small tile: the same fill and outline, no shadow, 12dp corners.
     * BAR is the bottom bar: the same card, nearly solid because the page scrolls under it. SHEET is for
     * dialogs, menus and the undo bar, which are solid and never frosted.
     */
    static final class Card extends Drawable {
        static final int FULL = 0, TILE = 1, BAR = 2, SHEET = 3;
        int kind;
        float r;
        /** The corner the old code asked for; it tells the kinds of card apart (24 is the add-a-task bar, 20 a list row). */
        final float asked;
        final float dp;
        boolean fitted, fit = true;
        private final Paint base = new Paint(Paint.ANTI_ALIAS_FLAG), sheen = new Paint(Paint.ANTI_ALIAS_FLAG),
                edge = new Paint(Paint.ANTI_ALIAS_FLAG), sh = new Paint(Paint.ANTI_ALIAS_FLAG), pic = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF(), in = new RectF(), dst = new RectF();
        private final Path path = new Path();
        private final int[] loc = new int[2];
        private int lw, lh;

        Card(Context c, int kind, float askedDp) {
            dp = dpf(c, 1);
            this.kind = kind;
            asked = askedDp;
            r = dp * (kind == TILE ? 12 : R);
            edge.setStyle(Paint.Style.STROKE);
            edge.setStrokeWidth(Math.max(1f, dp * .5f));
            edge.setColor(OUTLINE);
            sh.setColor(0xFF000000);
            super.setVisible(false, false);           // so the view tells the card when it is on the screen, before the first frame
        }

        @Override public boolean setVisible(boolean visible, boolean restart) {
            if (visible && !fitted) fit();
            return super.setVisible(visible, restart);
        }

        @Override protected void onBoundsChange(Rect b) {
            if (!fitted && getCallback() instanceof View) {
                final View v = (View) getCallback();
                v.post(new Runnable() { @Override public void run() { if (!fitted) fit(); } });
            }
        }

        /** Fits the view this card is on: the kind of card it is there, and 20dp of room inside. */
        void fit() {
            if (!(getCallback() instanceof View)) return;
            View v = (View) getCallback();
            if (!(v.getParent() instanceof ViewGroup)) return;
            fitted = true;
            ViewGroup p = (ViewGroup) v.getParent();
            if (kind == FULL || kind == BAR) unclip(p);
            if (kind != FULL || !fit) return;
            int d20 = Math.round(dp * PAD);
            if (asked == 24f) {                       // the add-a-task bar
                v.setMinimumHeight(Math.round(dp * 58));
                v.setPadding(d20, v.getPaddingTop(), Math.round(dp * 8), v.getPaddingBottom());
                return;
            }
            boolean nested = false;
            for (ViewParent a = p; a instanceof View; a = a.getParent()) {
                Drawable bg = ((View) a).getBackground();
                if (bg instanceof Card && ((Card) bg).kind != TILE) { nested = true; break; }
            }
            boolean inRow = p instanceof LinearLayout && ((LinearLayout) p).getOrientation() == LinearLayout.HORIZONTAL;
            if (nested || inRow || v instanceof TextView || p instanceof Flow) {
                kind = TILE;
                r = dp * 12;
                // Tiles side by side are the same height, also when the words of one take two lines.
                if (inRow && !(v instanceof TextView) && v.getLayoutParams() != null && v.getLayoutParams().height == -2) {
                    v.getLayoutParams().height = -1;
                    v.setLayoutParams(v.getLayoutParams());
                }
                invalidateSelf();
                return;
            }
            int l = v.getPaddingLeft(), t = v.getPaddingTop(), rt = v.getPaddingRight(), bt = v.getPaddingBottom();
            int d12 = Math.round(dp * 12), d10 = Math.round(dp * 10);
            boolean row = v instanceof LinearLayout && ((LinearLayout) v).getOrientation() == LinearLayout.HORIZONTAL;
            if (row) {
                v.setPadding(d20, Math.max(t, d12), rt <= Math.round(dp * 8) ? rt : d20, Math.max(bt, d12));
            } else {
                // A card whose rows bring their own side padding keeps a thin edge, so the two add up to 20.
                v.setPadding(l >= d12 ? d20 : l <= Math.round(dp * 6) ? d10 : l, t >= d10 ? d20 : t,
                        rt >= d12 ? d20 : rt <= Math.round(dp * 6) ? d10 : rt, bt >= d10 ? d20 : bt);
            }
            if (p instanceof LinearLayout && ((LinearLayout) p).getOrientation() == LinearLayout.VERTICAL && !PAGE.equals(p.getTag())
                    && v.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) v.getLayoutParams();
                lp.bottomMargin = Math.max(lp.bottomMargin, Math.round(dp * 14));
                v.setLayoutParams(lp);
            }
        }

        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            rf.set(b);
            float rad = Math.min(r, Math.min(rf.width(), rf.height()) / 2f);
            if (b.width() != lw || b.height() != lh) {
                lw = b.width(); lh = b.height();
                path.reset();
                path.addRoundRect(rf, rad, rad, Path.Direction.CW);
                // 145 degree sheen: top left to bottom right
                boolean sheet = kind == SHEET;
                sheen.setShader(new LinearGradient(b.left, b.top, b.left + lw * .7f, b.bottom,
                        sheet ? 0x12FFFFFF : 0x24D6E2FF, sheet ? 0x00FFFFFF : 0x0AA0AAE6, Shader.TileMode.CLAMP));
                base.setColor(kind == SHEET ? 0xFF0A0E1A : kind == BAR ? 0xFF090D1B : 0x75090D1B);
            }
            if (kind == FULL || kind == BAR) {
                c.save();
                c.clipOutPath(path);
                sh.setShadowLayer(14 * dp, -5 * dp, -6 * dp, kind == BAR ? 0x0FFFFFFF : 0x17FFFFFF);
                c.drawRoundRect(rf, rad, rad, sh);
                in.set(rf); in.inset(3 * dp, 3 * dp);
                sh.setShadowLayer(16.5f * dp, 8 * dp, 11 * dp, 0xCC000000);
                c.drawRoundRect(in, rad, rad, sh);
                sh.setShadowLayer(5 * dp, 2 * dp, 4 * dp, 0x61000000);
                c.drawRoundRect(rf, rad, rad, sh);
                c.restore();
            }
            if (kind == FULL && getCallback() instanceof View) {
                View v = (View) getCallback();
                Sky sky = skyOf(v);
                if (sky != null && sky.art && frost != null) {
                    View root = v.getRootView();
                    float h = sky.artHeight(root.getWidth());
                    v.getLocationInWindow(loc);
                    float top = -sky.scroll - loc[1];
                    if (top + h > 0 && top < b.height()) {
                        c.save();
                        c.clipPath(path);
                        dst.set(b.left - loc[0], b.top + top, b.left - loc[0] + root.getWidth(), b.top + top + h);
                        c.drawBitmap(frost, null, dst, pic);
                        c.restore();
                    }
                }
            }
            c.drawRoundRect(rf, rad, rad, base);
            c.drawRoundRect(rf, rad, rad, sheen);
            float e = edge.getStrokeWidth() / 2f;
            in.set(rf); in.inset(e, e);
            c.drawRoundRect(in, Math.max(0, rad - e), Math.max(0, rad - e), edge);
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Lets a card's shadow fall outside the view that holds it. */
    static void unclip(ViewGroup p) {
        for (int i = 0; i < 3 && p != null && !(p instanceof ScrollView); i++) {
            p.setClipChildren(false);
            p.setClipToPadding(false);
            p = p.getParent() instanceof ViewGroup ? (ViewGroup) p.getParent() : null;
        }
    }

    /** The aurora blend, left to right, as a pill: the main button, a filled round button, a bar's fill. */
    static Drawable aurora(Context c, final float radiusDp, final boolean glow) {
        final float d = dpf(c, 1);
        return new Drawable() {
            final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG), sh = new Paint(Paint.ANTI_ALIAS_FLAG);
            final RectF r = new RectF();
            final Path path = new Path();
            int w = -1;
            { super.setVisible(false, false); }
            @Override public boolean setVisible(boolean visible, boolean restart) {
                // The glow falls outside the button, so what holds the button must not cut it off square.
                if (visible && glow && getCallback() instanceof View && ((View) getCallback()).getParent() instanceof ViewGroup)
                    unclip((ViewGroup) ((View) getCallback()).getParent());
                return super.setVisible(visible, restart);
            }
            @Override public void draw(Canvas cv) {
                Rect b = getBounds();
                r.set(b);
                float rad = Math.min(radiusDp * d, Math.min(r.width(), r.height()) / 2f);
                if (b.width() != w) {
                    w = b.width();
                    p.setShader(new LinearGradient(b.left, 0, b.right, 0, AURORA, AURORA_AT, Shader.TileMode.CLAMP));
                    path.reset();
                    path.addRoundRect(r, rad, rad, Path.Direction.CW);
                }
                if (glow) {
                    cv.save();
                    cv.clipOutPath(path);
                    sh.setColor(0xFF000000);
                    sh.setShadowLayer(11 * d, 0, 6 * d, 0x4DB4C0FF);
                    cv.drawRoundRect(r, rad, rad, sh);
                    cv.restore();
                }
                cv.drawRoundRect(r, rad, rad, p);
            }
            @Override public void setAlpha(int a) { p.setAlpha(a); }
            @Override public void setColorFilter(ColorFilter f) {}
            @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        };
    }

    /** A progress bar: 6dp, fully round, aurora blend on a white 16% track. */
    static final class Bar extends View {
        float frac;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();
        Bar(Context c, float frac) { super(c); this.frac = Math.max(0f, Math.min(1f, frac)); }
        @Override protected void onDraw(Canvas c) {
            float h = getHeight(), w = getWidth(), rad = h / 2f;
            p.setShader(null);
            p.setColor(TRACK);
            rf.set(0, 0, w, h);
            c.drawRoundRect(rf, rad, rad, p);
            if (frac <= 0f) return;
            float fw = Math.max(h, w * frac);
            p.setColor(0xFF000000);
            p.setShader(new LinearGradient(0, 0, fw, 0, AURORA, AURORA_AT, Shader.TileMode.CLAMP));
            rf.set(0, 0, fw, h);
            c.drawRoundRect(rf, rad, rad, p);
        }
    }

    // ---------------------------------------------------------------- fitting a page

    static final String PAGE = "dusk:page";

    /** Called by MainActivity after it has drawn a page. */
    static void page(final MainActivity a) {
        try { fitPage(a); } catch (RuntimeException e) { /* the page still works in its old spacing */ }
    }

    private static void fitPage(final MainActivity a) {
        final boolean today = a.tab == 0 && !a.settings && a.detailId == null;
        Drawable bg = a.getWindow().getDecorView().getBackground();
        if (bg instanceof Sky) {
            final Sky sky = (Sky) bg;
            sky.set(today, a.scroll.getScrollY());
            a.scroll.setOnScrollChangeListener(new View.OnScrollChangeListener() {
                @Override public void onScrollChange(View v, int x, int y, int ox, int oy) { sky.set(sky.art, y); }
            });
        }
        // The page title: 22, wide capitals, white. The line over it is a label.
        TextView t = a.titleView;
        CharSequence s = t.getText();
        t.setTypeface(jost(400));
        t.setAllCaps(true);
        t.setLetterSpacing(.16f);
        t.setTextSize(s != null && s.length() > 16 ? 17f : 22f);
        t.setTextColor(TEXT);
        t.setShadowLayer(dpf(a, 6), 0, dpf(a, 1), 0xB3000103);
        a.eyebrow.setTypeface(jost(600));
        a.eyebrow.setLetterSpacing(.16f);
        a.eyebrow.setTextColor(ON_ART);
        a.eyebrow.setShadowLayer(dpf(a, 6), 0, dpf(a, 1), 0xB3000103);
        Glyph.fit(a.eyebrow);
        if (t.getParent() instanceof View && ((View) t.getParent()).getParent() instanceof View) {
            View head = (View) ((View) t.getParent()).getParent();
            head.setPadding(dp(a, PAD), dp(a, 10), dp(a, PAD), dp(a, 8));
        }
        for (int i = 0; i < a.tabs.length; i++) {
            LinearLayout tab = a.tabs[i];
            if (tab == null || tab.getChildCount() < 2) continue;
            boolean on = a.tab == i;
            android.widget.ImageView iv = (android.widget.ImageView) tab.getChildAt(0);
            Object tag = iv.getTag();
            if (tag instanceof String && ((String) tag).startsWith("icon:")) iv.setImageDrawable(Ico.get(a, ((String) tag).substring(5), on ? A1 : ON_GLASS));
            TextView label = (TextView) tab.getChildAt(1);
            label.setTextColor(on ? A1 : ON_GLASS);
            label.setTypeface(jost(500));
        }

        LinearLayout content = a.content;
        content.setTag(PAGE);
        content.setPadding(dp(a, PAD), dp(a, 4), dp(a, PAD), dp(a, 118));
        content.setClipChildren(false);
        content.setClipToPadding(false);
        if (a.settings && content.getChildCount() > 2 && isHeader(content.getChildAt(0), "ACCENT")) {
            // Duskfall has one palette, so the accent picker is not shown. The saved choice is kept in the data.
            content.removeViewAt(1);
            content.removeViewAt(0);
        }
        if (!a.reorder && !a.reorderTasks) joinRows(a, content);
        titlesInside(a, content);
        int gap = dp(a, PAD);
        for (int i = 0; i < content.getChildCount(); i++) {
            View v = content.getChildAt(i);
            if (!(v.getLayoutParams() instanceof LinearLayout.LayoutParams)) continue;
            LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) v.getLayoutParams();
            View prev = i == 0 ? null : content.getChildAt(i - 1);
            boolean plain = v instanceof TextView && v.getBackground() == null;
            lp.topMargin = prev == null ? dp(a, today ? 6 : 2) : isHeader(prev, null) ? 0 : plain ? dp(a, 12) : isHeader(v, null) ? dp(a, 14) : gap;
            lp.bottomMargin = 0;
            v.setLayoutParams(lp);
        }
    }

    static boolean isHeader(View v, String text) {
        if (v == null || !HEADER.equals(v.getTag())) return false;
        if (text == null) return true;
        if (!(v instanceof ViewGroup)) return false;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++)
            if (g.getChildAt(i) instanceof TextView && text.equalsIgnoreCase(String.valueOf(((TextView) g.getChildAt(i)).getText()))) return true;
        return false;
    }

    private static Card cardOf(View v) {
        Drawable d = v == null ? null : v.getBackground();
        return d instanceof Card ? (Card) d : null;
    }

    /** The view of a list row that carries the row's card: the row itself, or the front of a swipe row. */
    private static View rowFront(MainActivity a, View v) {
        View f = v instanceof SwipeRow && ((SwipeRow) v).getChildCount() == 2 ? ((SwipeRow) v).getChildAt(1) : v;
        Card c = cardOf(f);
        if (c == null || c.kind != Card.FULL || !(f instanceof LinearLayout) || ((LinearLayout) f).getOrientation() != LinearLayout.HORIZONTAL) return null;
        boolean habitsList = a.tab == 1 && a.detailId == null && !a.settings;
        return c.asked == 20f || v instanceof SwipeRow || (habitsList && c.asked == 0f) ? f : null;
    }

    /** Lists: rows inside one card, separated by 1px lines of white at 10%. Not one card per row. */
    private static void joinRows(MainActivity a, LinearLayout content) {
        int d20 = dp(a, PAD);
        for (int i = 0; i < content.getChildCount(); i++) {
            if (rowFront(a, content.getChildAt(i)) == null) continue;
            List<View> run = new ArrayList<View>();
            for (int j = i; j < content.getChildCount() && rowFront(a, content.getChildAt(j)) != null; j++) run.add(content.getChildAt(j));
            LinearLayout group = new LinearLayout(a);
            group.setOrientation(LinearLayout.VERTICAL);
            Card card = new Card(a, Card.FULL, 0f);
            card.fit = false;
            group.setBackground(card);
            group.setPadding(0, dp(a, 4), 0, dp(a, 4));
            float alpha = 1f;
            for (View row : run) {
                View front = rowFront(a, row);
                int rt = front.getPaddingRight();
                Card old = cardOf(front);
                if (old != null) old.fitted = true;
                front.setBackground(null);
                front.setPadding(d20, Math.max(front.getPaddingTop(), dp(a, 12)), rt <= dp(a, 8) ? rt + dp(a, 6) : d20, Math.max(front.getPaddingBottom(), dp(a, 12)));
                front.setMinimumHeight(dp(a, 58));
                content.removeView(row);
                if (group.getChildCount() > 0) {
                    View line = new View(a);
                    line.setBackgroundColor(LINE);
                    LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-1, Math.max(1, dp(a, .5f)));
                    ll.leftMargin = d20; ll.rightMargin = d20;
                    group.addView(line, ll);
                }
                group.addView(row, new LinearLayout.LayoutParams(-1, -2));
            }
            content.addView(group, i, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    /** A section title sits inside the card it names, as its first line. */
    private static void titlesInside(MainActivity a, LinearLayout content) {
        int d20 = dp(a, PAD);
        for (int i = 0; i + 1 < content.getChildCount(); i++) {
            View h = content.getChildAt(i), next = content.getChildAt(i + 1);
            if (!isHeader(h, null) || !(next instanceof LinearLayout)) continue;
            LinearLayout box = (LinearLayout) next;
            Card c = cardOf(box);
            if (c == null || c.kind != Card.FULL || c.asked == 24f || box.getOrientation() != LinearLayout.VERTICAL) continue;
            if (!c.fitted && c.fit) c.fit();
            content.removeViewAt(i);
            boolean list = !c.fit;                      // a joined list: rows carry the side padding
            int side = Math.max(0, d20 - box.getPaddingLeft());
            if (!list) box.setPadding(box.getPaddingLeft(), d20, box.getPaddingRight(), box.getPaddingBottom());
            h.setPadding(side, list ? dp(a, 16) : 0, side, dp(a, list ? 4 : 12));
            box.addView(h, 0, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    // ---- Home screen widgets ----
    // A Duskfall launcher (Prism) draws the glass card behind the widget itself and says so
    // with the widget option "duskfall_glass". Then the widget draws no background of its own.
    static final String GLASS_FLAG = "duskfall_glass";
    private static boolean launcherGlass;

    static boolean glassFlag(Context c, int id) {
        try {
            android.os.Bundle o = android.appwidget.AppWidgetManager.getInstance(c).getAppWidgetOptions(id);
            return o != null && o.getBoolean(GLASS_FLAG, false);
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Called at the start of each widget builder. */
    static void widgetId(Context c, int id) {
        launcherGlass = glassFlag(c, id);
    }

    /** Called right after a widget's RemoteViews is made. Ids a layout doesn't have are skipped by Android. */
    static void widget(android.widget.RemoteViews rv) {
        WidgetWords.fixed(rv);
        if (!launcherGlass) return;
        for (int id : WidgetRoots.IDS) rv.setInt(id, "setBackgroundResource", 0);
    }
}
