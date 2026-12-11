package app.personal.habits;

/* loaded from: classes.dex */
final class Glass {
    static final int BG = -15986144;
    static final int BG_BOTTOM = -15986144;
    static final int BG_TOP = -15986144;
    static final int BTN_FILL = -787540439;
    static final int BTN_STROKE = 701755383;
    static final int CARD_FILL = -1004920000;
    static final int CARD_STROKE = 701755383;
    static final int CHIP_FILL = -787540439;
    static final int CHIP_STROKE = 701755383;
    static final int CORAL = -1070904;
    static final int COUNT = -2695445;
    static final int FAINT = 1727067386;
    static final int FLAG = -4205825;
    static final int HAIR = 785641463;
    static final int MINT = -7938869;
    static final int ON_FILL = -15260098;
    static final int OUTLINE = -1723640720;
    static final int SECOND = -3484443;
    static final int SUB = -4273445;
    static final int TEXT = -985862;
    static final int VIOLET = -5004056;

    /* renamed from: app, reason: collision with root package name */
    private static android.content.Context f0app;
    static int ACCENT = app.personal.habits.Pal.AQUA;
    static int ORB2 = -5004056;
    static int ORB3 = -1070904;
    static java.lang.String accentKey = "cyan";
    static final java.lang.String[] ACCENTS = {"cyan", "mint", "violet", "coral", "peri", "mono", "you"};
    static final java.lang.String[] ACCENT_NAMES = {"Aqua", "Teal", "Violet", "Rose", "Periwinkle", "Ice", "Material You"};
    static final int[] AURORA = app.personal.habits.Pal.AURORA;

    static int accentColor(android.content.Context context, java.lang.String str) {
        switch (str) {
            case "you":
                if (android.os.Build.VERSION.SDK_INT >= 31) {
                    break;
                }
                break;
        }
        return app.personal.habits.Pal.AQUA;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static void init(android.content.Context context) {
        char c;
        if (f0app == null) {
            f0app = context.getApplicationContext();
        }
        java.lang.String accent = app.personal.habits.Store.accent(context);
        if (accent == null) {
            accent = "cyan";
        }
        accentKey = accent;
        ACCENT = accentColor(context, accent);
        switch (accent.hashCode()) {
            case -816343937:
                if (accent.equals("violet")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3351650:
                if (accent.equals("mint")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 3357411:
                if (accent.equals("mono")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3437292:
                if (accent.equals("peri")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 94848049:
                if (accent.equals("coral")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                ORB2 = app.personal.habits.Pal.SKY;
                ORB3 = -5004056;
                break;
            case 1:
                ORB2 = app.personal.habits.Pal.AQUA;
                ORB3 = -1070904;
                break;
            case 2:
                ORB2 = -5004056;
                ORB3 = -4205825;
                break;
            case 3:
                ORB2 = -7938869;
                ORB3 = app.personal.habits.Pal.LAVENDER;
                break;
            case 4:
                ORB2 = app.personal.habits.Pal.SKY;
                ORB3 = app.personal.habits.Pal.LAVENDER;
                break;
            default:
                ORB2 = -5004056;
                ORB3 = -1070904;
                break;
        }
    }

    static int appTheme() {
        switch (accentKey) {
            case "mint":
                return app.personal.habits.R.style.AppTheme_Mint;
            case "violet":
                return app.personal.habits.R.style.AppTheme_Violet;
            case "coral":
                return app.personal.habits.R.style.AppTheme_Coral;
            case "peri":
                return app.personal.habits.R.style.AppTheme_Peri;
            case "mono":
                return app.personal.habits.R.style.AppTheme_Mono;
            case "you":
                return app.personal.habits.R.style.AppTheme_You;
            default:
                return app.personal.habits.R.style.AppTheme;
        }
    }

    static int dialogTheme() {
        switch (accentKey) {
            case "mint":
                return app.personal.habits.R.style.GlassDialog_Mint;
            case "violet":
                return app.personal.habits.R.style.GlassDialog_Violet;
            case "coral":
                return app.personal.habits.R.style.GlassDialog_Coral;
            case "peri":
                return app.personal.habits.R.style.GlassDialog_Peri;
            case "mono":
                return app.personal.habits.R.style.GlassDialog_Mono;
            case "you":
                return app.personal.habits.R.style.GlassDialog_You;
            default:
                return app.personal.habits.R.style.GlassDialog;
        }
    }

    private Glass() {
    }

    private static float dpf(android.content.Context context, float f) {
        return context.getResources().getDisplayMetrics().density * f;
    }

    static android.graphics.drawable.Drawable card(android.content.Context context) {
        return new app.personal.habits.Glass.Panel(CARD_FILL, 701755383, dpf(context, 1.0f), dpf(context, 22.0f), true);
    }

    static android.graphics.drawable.Drawable card(android.content.Context context, float f) {
        return new app.personal.habits.Glass.Panel(CARD_FILL, 701755383, dpf(context, 1.0f), dpf(context, f), true);
    }

    static android.graphics.drawable.Drawable panel(android.content.Context context, float f) {
        return new app.personal.habits.Glass.Panel(-182836416, 869527543, dpf(context, 1.0f), dpf(context, f), true);
    }

    static android.graphics.drawable.Drawable bar(android.content.Context context, float f) {
        return new app.personal.habits.Glass.Panel(-787540439, 701755383, dpf(context, 1.0f), dpf(context, f), true);
    }

    static android.graphics.drawable.Drawable aurora(android.content.Context context, float f) {
        final float dpf = dpf(context, f);
        return new android.graphics.drawable.Drawable() { // from class: app.personal.habits.Glass.1
            private final android.graphics.Paint p = new android.graphics.Paint(1);
            private final android.graphics.RectF r = new android.graphics.RectF();
            private int w = -1;
            private int h = -1;

            @Override // android.graphics.drawable.Drawable
            public void draw(android.graphics.Canvas canvas) {
                android.graphics.Rect bounds = getBounds();
                if (bounds.width() != this.w || bounds.height() != this.h) {
                    this.w = bounds.width();
                    this.h = bounds.height();
                    this.p.setShader(new android.graphics.LinearGradient(bounds.left, bounds.bottom, bounds.right, bounds.top, app.personal.habits.Glass.AURORA, (float[]) null, android.graphics.Shader.TileMode.CLAMP));
                }
                this.r.set(bounds);
                float min = java.lang.Math.min(dpf, java.lang.Math.min(this.r.width(), this.r.height()) / 2.0f);
                canvas.drawRoundRect(this.r, min, min, this.p);
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i) {
                this.p.setAlpha(i);
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(android.graphics.ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }
        };
    }

    static android.graphics.drawable.Drawable pill(android.content.Context context, int i, int i2, float f) {
        return new app.personal.habits.Glass.Panel(i, i2, dpf(context, 0.8f), dpf(context, f), false);
    }

    static android.graphics.drawable.Drawable selected(android.content.Context context, int i, float f) {
        return new app.personal.habits.Glass.Panel(app.personal.habits.Pal.alpha(i, 56), app.personal.habits.Pal.alpha(i, 160), dpf(context, 1.0f), dpf(context, f), false);
    }

    static android.graphics.drawable.Drawable background() {
        return new app.personal.habits.Glass.Orbs();
    }

    static final class Panel extends android.graphics.drawable.Drawable {
        private static android.graphics.Bitmap noise;
        private final boolean frost;
        private final float radius;
        private final float strokeW;
        private final android.graphics.Paint fill = new android.graphics.Paint(1);
        private final android.graphics.Paint stroke = new android.graphics.Paint(1);
        private final android.graphics.Paint haze = new android.graphics.Paint(1);
        private final android.graphics.Paint grain = new android.graphics.Paint(1);
        private final android.graphics.RectF r = new android.graphics.RectF();
        private int hazeH = -1;

        Panel(int i, int i2, float f, float f2, boolean z) {
            this.radius = f2;
            this.strokeW = f;
            this.frost = z;
            this.fill.setColor(i);
            this.stroke.setStyle(android.graphics.Paint.Style.STROKE);
            this.stroke.setStrokeWidth(f);
            this.stroke.setColor(i2);
            if (z) {
                if (noise == null) {
                    noise = makeNoise();
                }
                this.grain.setShader(new android.graphics.BitmapShader(noise, android.graphics.Shader.TileMode.REPEAT, android.graphics.Shader.TileMode.REPEAT));
            }
        }

        private static android.graphics.Bitmap makeNoise() {
            int[] iArr = new int[9216];
            java.util.Random random = new java.util.Random(7L);
            for (int i = 0; i < iArr.length; i++) {
                iArr[i] = (random.nextBoolean() ? 16777215 : 0) | ((random.nextInt(12) + 4) << 24);
            }
            return android.graphics.Bitmap.createBitmap(iArr, 96, 96, android.graphics.Bitmap.Config.ARGB_8888);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(android.graphics.Canvas canvas) {
            android.graphics.Rect bounds = getBounds();
            float f = this.strokeW / 2.0f;
            this.r.set(bounds.left + f, bounds.top + f, bounds.right - f, bounds.bottom - f);
            float min = java.lang.Math.min(this.radius, java.lang.Math.min(this.r.width(), this.r.height()) / 2.0f);
            canvas.drawRoundRect(this.r, min, min, this.fill);
            if (this.frost) {
                if (this.hazeH != bounds.height()) {
                    this.hazeH = bounds.height();
                    this.haze.setShader(new android.graphics.LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, new int[]{382988279, 131330039, 13889527}, new float[]{0.0f, 0.45f, 1.0f}, android.graphics.Shader.TileMode.CLAMP));
                }
                canvas.drawRoundRect(this.r, min, min, this.haze);
                canvas.drawRoundRect(this.r, min, min, this.grain);
            }
            canvas.drawRoundRect(this.r, min, min, this.stroke);
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }
    }

    static final class Orbs extends android.graphics.drawable.Drawable {
        private static final float PX_PER_DP = 0.5f;
        private static android.graphics.Bitmap cached;
        private static java.lang.String cachedKey;
        private static java.lang.String pending;
        private final android.graphics.Paint p = new android.graphics.Paint(6);
        private final android.graphics.Paint base = new android.graphics.Paint();
        private final android.graphics.Rect dst = new android.graphics.Rect();

        Orbs() {
            this.base.setColor(-15986144);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(android.graphics.Canvas canvas) {
            android.graphics.Rect bounds = getBounds();
            if (bounds.width() > 0 && bounds.height() > 0) {
                float f = android.content.res.Resources.getSystem().getDisplayMetrics().density;
                int max = java.lang.Math.max(1, java.lang.Math.round((bounds.width() / f) * PX_PER_DP));
                int max2 = java.lang.Math.max(1, java.lang.Math.round((bounds.height() / f) * PX_PER_DP));
                java.lang.String str = max + "x" + max2;
                android.graphics.Bitmap bitmap = str.equals(cachedKey) ? cached : null;
                if (bitmap == null) {
                    canvas.drawRect(bounds, this.base);
                    load(str, max, max2);
                } else {
                    this.dst.set(bounds);
                    canvas.drawBitmap(bitmap, (android.graphics.Rect) null, this.dst, this.p);
                }
            }
        }

        private void load(final java.lang.String str, final int i, final int i2) {
            if (!str.equals(pending)) {
                pending = str;
                final android.os.Handler handler = new android.os.Handler(android.os.Looper.getMainLooper());
                new java.lang.Thread(new java.lang.Runnable() { // from class: app.personal.habits.Glass.Orbs.1
                    @Override // java.lang.Runnable
                    public void run() {
                        final android.graphics.Bitmap bitmap = null;
                        java.io.File file = app.personal.habits.Glass.f0app == null ? null : new java.io.File(app.personal.habits.Glass.f0app.getCacheDir(), "glow1-" + str + ".png");
                        if (file != null && file.exists()) {
                            bitmap = android.graphics.BitmapFactory.decodeFile(file.getPath());
                        }
                        if (bitmap == null) {
                            bitmap = android.graphics.Bitmap.createBitmap(app.personal.habits.GlowArt.render(i, i2, app.personal.habits.Glass.Orbs.PX_PER_DP), i, i2, android.graphics.Bitmap.Config.ARGB_8888);
                            if (file != null) {
                                try {
                                    java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(file);
                                    try {
                                        bitmap.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                                        fileOutputStream.close();
                                    } finally {
                                    }
                                } catch (java.lang.Exception e) {
                                }
                            }
                        }
                        handler.post(new java.lang.Runnable() { // from class: app.personal.habits.Glass.Orbs.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                android.graphics.Bitmap unused = app.personal.habits.Glass.Orbs.cached = bitmap;
                                java.lang.String unused2 = app.personal.habits.Glass.Orbs.cachedKey = str;
                                java.lang.String unused3 = app.personal.habits.Glass.Orbs.pending = null;
                                app.personal.habits.Glass.Orbs.this.invalidateSelf();
                            }
                        });
                    }
                }, "glow").start();
            }
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -1;
        }
    }
}
