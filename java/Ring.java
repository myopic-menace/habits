package app.personal.habits;

/**
 * The ring a habit or a task is ticked with. Duskfall 2.1: progress is the aurora blend on a white track, a done
 * ring is a full aurora ring with a mint mark, and the habit's own colour is no longer drawn (it is still saved).
 */
final class Ring {
    private Ring() {
    }

    static int alpha(int i, int i2) {
        return (16777215 & i) | (i2 << 24);
    }

    static final class Look {
        int badge;
        boolean done;
        float progress;
        boolean running;
        boolean slipped;
        int color = Glass.ACCENT;
        java.lang.String icon = "";
        java.lang.String emoji = "";
        java.lang.String letter = "";

        Look() {
        }

        static Ring.Look of(Habit habit, java.time.LocalDate localDate, Habit.Env env) {
            Ring.Look look = new Ring.Look();
            look.color = habit.color;
            look.icon = habit.icon == null ? "" : habit.icon;
            look.emoji = habit.emoji == null ? "" : habit.emoji;
            java.lang.String trim = habit.name.trim();
            look.letter = trim.isEmpty() ? "" : trim.substring(0, trim.offsetByCodePoints(0, 1)).toUpperCase();
            look.running = habit.timerStart > 0;
            if (habit.avoid) {
                look.slipped = habit.slipped(localDate);
                look.done = look.slipped ? false : true;
                look.progress = look.done ? 1.0f : 0.0f;
            } else if (habit.sched == 3) {
                look.progress = (float) habit.weekProgress(localDate, env);
                look.done = look.progress >= 0.9999f;
            } else if (habit.sched == 2) {
                look.progress = (float) habit.weekProgress(localDate, env);
                look.done = habit.complete(localDate);
            } else {
                look.progress = (float) habit.dayProgress(localDate);
                look.done = habit.complete(localDate);
            }
            if (look.running) {
                look.done = false;
            }
            return look;
        }

        static Ring.Look plain(int i) {
            Ring.Look look = new Ring.Look();
            look.color = i;
            return look;
        }
    }

    static void draw(android.content.Context context, android.graphics.Canvas canvas, float f, Ring.Look look, float f2) {
        drawRing(context, canvas, f, look, f2);
        if (look.badge > 0) {
            android.graphics.Paint paint = new android.graphics.Paint(1);
            float f3 = f * 0.2f;
            float f4 = (f - f3) - 0.5f;
            float f5 = (f - f3) - 0.5f;
            paint.setColor(Pal.INK);
            canvas.drawCircle(f4, f5, f3, paint);
            paint.setColor(Pal.TEXT);
            canvas.drawCircle(f4, f5, f3 - java.lang.Math.max(1.5f, 0.03f * f), paint);
            paint.setColor(Pal.INK);
            paint.setTextAlign(android.graphics.Paint.Align.CENTER);
            java.lang.String valueOf = look.badge > 99 ? "99" : java.lang.String.valueOf(look.badge);
            paint.setTextSize((valueOf.length() > 1 ? 1.0f : 1.2f) * f3);
            paint.setTypeface(U.medium());
            android.graphics.Paint.FontMetrics fontMetrics = paint.getFontMetrics();
            canvas.drawText(valueOf, f4, f5 - ((fontMetrics.descent + fontMetrics.ascent) / 2.0f), paint);
        }
    }

    private static void drawRing(android.content.Context context, android.graphics.Canvas canvas, float f, Ring.Look look, float f2) {
        android.graphics.Paint paint = new android.graphics.Paint(1);
        float w = java.lang.Math.max(2.0f, 0.085f * f);
        float c = f / 2.0f;
        android.graphics.RectF oval = new android.graphics.RectF((w / 2.0f) + 1.0f, (w / 2.0f) + 1.0f, (f - (w / 2.0f)) - 1.0f, (f - (w / 2.0f)) - 1.0f);
        java.lang.String icon = look.running ? "player-pause" : look.icon;
        float p = look.done ? 1.0f : look.slipped ? 0.0f : java.lang.Math.max(0.0f, java.lang.Math.min(1.0f, f2));
        int ink = look.slipped ? Dusk.LOW : look.done ? Dusk.MINT : Dusk.ON_GLASS;
        paint.setStyle(android.graphics.Paint.Style.STROKE);
        paint.setStrokeWidth(w);
        paint.setColor(look.slipped ? Pal.alpha(Dusk.LOW, 150) : 0x38FFFFFF);
        canvas.drawOval(oval, paint);
        if (p > 0.0f) {
            // mint, periwinkle, lilac along the arc, starting at the top
            android.graphics.SweepGradient sweep = new android.graphics.SweepGradient(c, c,
                    new int[]{Dusk.A1, Dusk.A2, Dusk.A3, Dusk.A3, Dusk.A1}, new float[]{0.0f, 0.55f * p, p, java.lang.Math.max(p, 0.97f), 1.0f});
            android.graphics.Matrix m = new android.graphics.Matrix();
            m.setRotate(-90.0f, c, c);
            sweep.setLocalMatrix(m);
            paint.setColor(0xFF000000);
            paint.setShader(sweep);
            paint.setStrokeCap(p >= 1.0f ? android.graphics.Paint.Cap.BUTT : android.graphics.Paint.Cap.ROUND);
            canvas.drawArc(oval, -90.0f, p * 360.0f, false, paint);
            paint.setShader(null);
        }
        if (look.slipped) {
            icon = "x";
        } else if (look.done && icon.isEmpty() && look.emoji.isEmpty()) {
            icon = "check";
        }
        android.graphics.drawable.Drawable d;
        if (!icon.isEmpty() && (look.emoji.isEmpty() || look.running || look.slipped || "check".equals(icon)) && (d = Ico.get(context, icon, ink)) != null) {
            int size = (int) (0.44f * f);
            int at = (int) ((f - size) / 2.0f);
            d.setBounds(at, at, at + size, at + size);
            d.draw(canvas);
            return;
        }
        java.lang.String str = !look.emoji.isEmpty() ? look.emoji : look.letter;
        if (!str.isEmpty()) {
            android.graphics.Paint text = new android.graphics.Paint(1);
            text.setTextAlign(android.graphics.Paint.Align.CENTER);
            text.setTextSize(0.4f * f);
            text.setColor(ink);
            text.setTypeface(U.medium());
            android.graphics.Paint.FontMetrics fm = text.getFontMetrics();
            canvas.drawText(str, c, c - ((fm.descent + fm.ascent) / 2.0f), text);
        }
    }

    static android.graphics.Bitmap bitmap(android.content.Context context, int i, Ring.Look look) {
        int max = java.lang.Math.max(8, (int) ((i * context.getResources().getDisplayMetrics().density) + 0.5f));
        android.graphics.Bitmap createBitmap = android.graphics.Bitmap.createBitmap(max, max, android.graphics.Bitmap.Config.ARGB_8888);
        draw(context, new android.graphics.Canvas(createBitmap), max, look, look.progress);
        return createBitmap;
    }

    static final class RingView extends android.view.View {
        private android.animation.ValueAnimator anim;
        Ring.Look look;
        float progress;

        RingView(android.content.Context context) {
            super(context);
            this.look = Ring.Look.plain(Glass.ACCENT);
        }

        void set(Ring.Look look) {
            if (this.anim != null) {
                this.anim.cancel();
            }
            this.look = look;
            this.progress = look.progress;
            invalidate();
        }

        void animateTo(Ring.Look look) {
            if (this.anim != null) {
                this.anim.cancel();
            }
            final boolean z = look.done;
            if (look.progress < this.progress || look.slipped || look.running != this.look.running) {
                set(look);
                pop();
                return;
            }
            this.look = look;
            this.look.done = false;
            this.anim = android.animation.ValueAnimator.ofFloat(this.progress, look.progress);
            this.anim.setDuration(260L);
            this.anim.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: Ring.RingView.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                    Ring.RingView.this.progress = ((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue();
                    if (valueAnimator.getAnimatedFraction() >= 1.0f) {
                        Ring.RingView.this.look.done = z;
                    }
                    Ring.RingView.this.invalidate();
                }
            });
            this.anim.start();
            pop();
        }

        void pop() {
            animate().scaleX(1.12f).scaleY(1.12f).setDuration(110L).withEndAction(new java.lang.Runnable() { // from class: Ring.RingView.2
                @Override // java.lang.Runnable
                public void run() {
                    Ring.RingView.this.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
                }
            }).start();
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            Ring.draw(getContext(), canvas, java.lang.Math.min(getWidth(), getHeight()), this.look, this.progress);
        }
    }
}
