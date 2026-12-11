package app.personal.habits;

/* loaded from: classes.dex */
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
        int color = app.personal.habits.Glass.ACCENT;
        java.lang.String icon = "";
        java.lang.String emoji = "";
        java.lang.String letter = "";

        Look() {
        }

        static app.personal.habits.Ring.Look of(app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
            app.personal.habits.Ring.Look look = new app.personal.habits.Ring.Look();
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

        static app.personal.habits.Ring.Look plain(int i) {
            app.personal.habits.Ring.Look look = new app.personal.habits.Ring.Look();
            look.color = i;
            return look;
        }
    }

    static void draw(android.content.Context context, android.graphics.Canvas canvas, float f, app.personal.habits.Ring.Look look, float f2) {
        drawRing(context, canvas, f, look, f2);
        if (look.badge > 0) {
            android.graphics.Paint paint = new android.graphics.Paint(1);
            float f3 = f * 0.2f;
            float f4 = (f - f3) - 0.5f;
            float f5 = (f - f3) - 0.5f;
            paint.setColor(app.personal.habits.Pal.INK);
            canvas.drawCircle(f4, f5, f3, paint);
            paint.setColor(app.personal.habits.Pal.TEXT);
            canvas.drawCircle(f4, f5, f3 - java.lang.Math.max(1.5f, 0.03f * f), paint);
            paint.setColor(app.personal.habits.Pal.INK);
            paint.setTextAlign(android.graphics.Paint.Align.CENTER);
            java.lang.String valueOf = look.badge > 99 ? "99" : java.lang.String.valueOf(look.badge);
            paint.setTextSize((valueOf.length() > 1 ? 1.0f : 1.2f) * f3);
            paint.setTypeface(app.personal.habits.U.medium());
            android.graphics.Paint.FontMetrics fontMetrics = paint.getFontMetrics();
            canvas.drawText(valueOf, f4, f5 - ((fontMetrics.descent + fontMetrics.ascent) / 2.0f), paint);
        }
    }

    private static void drawRing(android.content.Context context, android.graphics.Canvas canvas, float f, app.personal.habits.Ring.Look look, float f2) {
        int i;
        android.graphics.drawable.Drawable drawable;
        android.graphics.Paint paint = new android.graphics.Paint(1);
        float max = java.lang.Math.max(2.0f, 0.085f * f);
        float f3 = f / 2.0f;
        android.graphics.RectF rectF = new android.graphics.RectF((max / 2.0f) + 1.0f, (max / 2.0f) + 1.0f, (f - (max / 2.0f)) - 1.0f, (f - (max / 2.0f)) - 1.0f);
        java.lang.String str = look.running ? "player-pause" : look.icon;
        if (look.done) {
            paint.setStyle(android.graphics.Paint.Style.FILL);
            paint.setColor(look.color);
            canvas.drawCircle(f3, f3, f3 - 1.0f, paint);
            i = app.personal.habits.Pal.INK;
            if (str.isEmpty() && look.emoji.isEmpty()) {
                str = "check";
            }
        } else {
            i = look.slipped ? -1070904 : look.color;
            paint.setStyle(android.graphics.Paint.Style.FILL);
            paint.setColor(alpha(i, 20));
            canvas.drawCircle(f3, f3, f3 - max, paint);
            paint.setStyle(android.graphics.Paint.Style.STROKE);
            paint.setStrokeWidth(max);
            paint.setColor(alpha(i, 64));
            canvas.drawOval(rectF, paint);
            if (f2 > 0.0f && !look.slipped) {
                paint.setColor(i);
                paint.setStrokeCap(android.graphics.Paint.Cap.ROUND);
                canvas.drawArc(rectF, -90.0f, java.lang.Math.min(1.0f, f2) * 360.0f, false, paint);
            }
            if (look.slipped) {
                str = "x";
            }
        }
        if (!str.isEmpty() && ((look.emoji.isEmpty() || look.running || look.slipped || "check".equals(str)) && (drawable = app.personal.habits.Ico.get(context, str, i)) != null)) {
            int i2 = (int) (0.46f * f);
            int i3 = (int) ((f - i2) / 2.0f);
            drawable.setBounds(i3, i3, i3 + i2, i2 + i3);
            drawable.draw(canvas);
            return;
        }
        java.lang.String str2 = !look.emoji.isEmpty() ? look.emoji : look.letter;
        if (!str2.isEmpty()) {
            android.graphics.Paint paint2 = new android.graphics.Paint(1);
            paint2.setTextAlign(android.graphics.Paint.Align.CENTER);
            paint2.setTextSize(0.4f * f);
            paint2.setColor(i);
            paint2.setTypeface(app.personal.habits.U.medium());
            android.graphics.Paint.FontMetrics fontMetrics = paint2.getFontMetrics();
            canvas.drawText(str2, f3, f3 - ((fontMetrics.descent + fontMetrics.ascent) / 2.0f), paint2);
        }
    }

    static android.graphics.Bitmap bitmap(android.content.Context context, int i, app.personal.habits.Ring.Look look) {
        int max = java.lang.Math.max(8, (int) ((i * context.getResources().getDisplayMetrics().density) + 0.5f));
        android.graphics.Bitmap createBitmap = android.graphics.Bitmap.createBitmap(max, max, android.graphics.Bitmap.Config.ARGB_8888);
        draw(context, new android.graphics.Canvas(createBitmap), max, look, look.progress);
        return createBitmap;
    }

    static final class RingView extends android.view.View {
        private android.animation.ValueAnimator anim;
        app.personal.habits.Ring.Look look;
        float progress;

        RingView(android.content.Context context) {
            super(context);
            this.look = app.personal.habits.Ring.Look.plain(app.personal.habits.Glass.ACCENT);
        }

        void set(app.personal.habits.Ring.Look look) {
            if (this.anim != null) {
                this.anim.cancel();
            }
            this.look = look;
            this.progress = look.progress;
            invalidate();
        }

        void animateTo(app.personal.habits.Ring.Look look) {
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
            this.anim.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: app.personal.habits.Ring.RingView.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                    app.personal.habits.Ring.RingView.this.progress = ((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue();
                    if (valueAnimator.getAnimatedFraction() >= 1.0f) {
                        app.personal.habits.Ring.RingView.this.look.done = z;
                    }
                    app.personal.habits.Ring.RingView.this.invalidate();
                }
            });
            this.anim.start();
            pop();
        }

        void pop() {
            animate().scaleX(1.12f).scaleY(1.12f).setDuration(110L).withEndAction(new java.lang.Runnable() { // from class: app.personal.habits.Ring.RingView.2
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Ring.RingView.this.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
                }
            }).start();
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            app.personal.habits.Ring.draw(getContext(), canvas, java.lang.Math.min(getWidth(), getHeight()), this.look, this.progress);
        }
    }
}
