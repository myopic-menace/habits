package app.personal.habits;

/* loaded from: classes.dex */
final class Glyph {
    static final java.lang.String BELL = "\ue002";
    static final java.lang.String CHECK = "\ue00b";
    static final java.lang.String DICE = "\ue00c";
    private static final char FIRST = 57345;
    static final java.lang.String FLAG = "\ue004";
    static final java.lang.String FLAME = "\ue001";
    private static final java.lang.String[] ICONS = {"flame", "bell", "repeat", "flag", "sword", "player-play", "sun", "moon", "star", "alert-triangle", "check", "dice-5", "player-pause", "pencil"};
    static final java.lang.String MOON = "\ue008";
    static final java.lang.String PAUSE = "\ue00d";
    static final java.lang.String PENCIL = "\ue00e";
    static final java.lang.String PLAY = "\ue006";
    static final java.lang.String REPEAT = "\ue003";
    static final java.lang.String STAR = "\ue009";
    static final java.lang.String SUN = "\ue007";
    static final java.lang.String SWORD = "\ue005";
    static final java.lang.String WARN = "\ue00a";

    private Glyph() {
    }

    private static boolean marker(char c) {
        return c >= 57345 && c < ICONS.length + 57345;
    }

    static boolean has(java.lang.CharSequence charSequence) {
        if (charSequence == null) {
            return false;
        }
        for (int i = 0; i < charSequence.length(); i++) {
            if (marker(charSequence.charAt(i))) {
                return true;
            }
        }
        return false;
    }

    static java.lang.String plain(java.lang.CharSequence charSequence) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int i = 0;
        while (i < charSequence.length()) {
            char charAt = charSequence.charAt(i);
            if (marker(charAt)) {
                if (i + 1 < charSequence.length() && charSequence.charAt(i + 1) == ' ') {
                    i++;
                }
            } else {
                sb.append(charAt);
            }
            i++;
        }
        return sb.toString().trim();
    }

    static java.lang.CharSequence rich(android.content.Context context, java.lang.CharSequence charSequence) {
        android.text.SpannableStringBuilder spannableStringBuilder = new android.text.SpannableStringBuilder(charSequence);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < spannableStringBuilder.length()) {
                char charAt = spannableStringBuilder.charAt(i2);
                if (marker(charAt)) {
                    app.personal.habits.Glyph.Span span = new app.personal.habits.Glyph.Span(context, ICONS[charAt - FIRST]);
                    android.text.style.ForegroundColorSpan[] foregroundColorSpanArr = (android.text.style.ForegroundColorSpan[]) spannableStringBuilder.getSpans(i2, i2 + 1, android.text.style.ForegroundColorSpan.class);
                    if (foregroundColorSpanArr.length > 0) {
                        span.fixed = true;
                        span.color = foregroundColorSpanArr[foregroundColorSpanArr.length - 1].getForegroundColor();
                    }
                    spannableStringBuilder.setSpan(span, i2, i2 + 1, 33);
                }
                i = i2 + 1;
            } else {
                return spannableStringBuilder;
            }
        }
    }

    private static final class Span extends android.text.style.ReplacementSpan {
        int color;
        private final android.graphics.drawable.Drawable d;
        boolean fixed;

        @Override // android.text.style.MetricAffectingSpan, android.text.style.CharacterStyle
        public /* bridge */ /* synthetic */ android.text.style.CharacterStyle getUnderlying() {
            return super.getUnderlying();
        }

        Span(android.content.Context context, java.lang.String str) {
            this.d = app.personal.habits.Ico.get(context, str, -1);
        }

        private static int size(android.graphics.Paint paint) {
            return java.lang.Math.round(paint.getTextSize() * 1.12f);
        }

        @Override // android.text.style.ReplacementSpan
        public int getSize(android.graphics.Paint paint, java.lang.CharSequence charSequence, int i, int i2, android.graphics.Paint.FontMetricsInt fontMetricsInt) {
            return size(paint);
        }

        @Override // android.text.style.ReplacementSpan
        public void draw(android.graphics.Canvas canvas, java.lang.CharSequence charSequence, int i, int i2, float f, int i3, int i4, int i5, android.graphics.Paint paint) {
            if (this.d != null) {
                int size = size(paint);
                android.graphics.Paint.FontMetrics fontMetrics = paint.getFontMetrics();
                float f2 = ((fontMetrics.descent + fontMetrics.ascent) / 2.0f) + i4;
                int round = java.lang.Math.round(f);
                int round2 = java.lang.Math.round(f2 - (size / 2.0f));
                this.d.setBounds(round, round2, round + size, size + round2);
                this.d.setTint(this.fixed ? this.color : paint.getColor());
                this.d.draw(canvas);
            }
        }
    }

    static final class Text extends android.widget.TextView {
        Text(android.content.Context context) {
            super(context);
        }

        @Override // android.widget.TextView
        public void setText(java.lang.CharSequence charSequence, android.widget.TextView.BufferType bufferType) {
            if (app.personal.habits.Glyph.has(charSequence)) {
                charSequence = app.personal.habits.Glyph.rich(getContext(), charSequence);
            }
            super.setText(charSequence, bufferType);
        }
    }
}
