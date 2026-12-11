package app.personal.habits;

/* loaded from: classes.dex */
final class Buzz {
    private Buzz() {
    }

    static int strength(android.content.Context context) {
        return app.personal.habits.Store.prefs(context).getInt("breathBuzz", 2);
    }

    static void setStrength(android.content.Context context, int i) {
        app.personal.habits.Store.prefs(context).edit().putInt("breathBuzz", i).apply();
    }

    static int style(android.content.Context context) {
        return java.lang.Math.max(0, java.lang.Math.min(app.personal.habits.BuzzPattern.NAMES.length - 1, app.personal.habits.Store.prefs(context).getInt("breathBuzzStyle", 0)));
    }

    static void setStyle(android.content.Context context, int i) {
        app.personal.habits.Store.prefs(context).edit().putInt("breathBuzzStyle", i).apply();
    }

    static void phase(android.content.Context context, int i) {
        phase(context, i, 4.0f);
    }

    static void phase(android.content.Context context, int i, float f) {
        play(context, style(context), i, strength(context), f);
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:19:0x003b
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1179)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    static void play(android.content.Context r4, int r5, int r6, int r7, float r8) {
        /*
            r3 = -1
            if (r7 != 0) goto L4
        L3:
            return
        L4:
            java.lang.Class<android.os.Vibrator> r0 = android.os.Vibrator.class
            java.lang.Object r0 = r4.getSystemService(r0)
            android.os.Vibrator r0 = (android.os.Vibrator) r0
            if (r0 == 0) goto L3
            boolean r1 = r0.hasVibrator()
            if (r1 == 0) goto L3
            boolean r1 = r0.hasAmplitudeControl()
            app.personal.habits.BuzzPattern r1 = app.personal.habits.BuzzPattern.of(r5, r6, r7, r1, r8)
            int[] r2 = r1.amps
            if (r2 == 0) goto L3d
            long[] r2 = r1.times
            int[] r1 = r1.amps
            android.os.VibrationEffect r1 = android.os.VibrationEffect.createWaveform(r2, r1, r3)
        L28:
            r0.cancel()     // Catch: java.lang.RuntimeException -> L3b
            int r2 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.RuntimeException -> L3b
            r3 = 33
            if (r2 < r3) goto L44
            r2 = 17
            android.os.VibrationAttributes r2 = android.os.VibrationAttributes.createForUsage(r2)     // Catch: java.lang.RuntimeException -> L3b
            r0.vibrate(r1, r2)     // Catch: java.lang.RuntimeException -> L3b
            goto L3
        L3b:
            r0 = move-exception
            goto L3
        L3d:
            long[] r1 = r1.times
            android.os.VibrationEffect r1 = android.os.VibrationEffect.createWaveform(r1, r3)
            goto L28
        L44:
            r0.vibrate(r1)     // Catch: java.lang.RuntimeException -> L3b
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: app.personal.habits.Buzz.play(android.content.Context, int, int, int, float):void");
    }

    static int kindOf(java.lang.String str) {
        java.lang.String lowerCase = str.toLowerCase();
        if (lowerCase.contains("hold")) {
            return 1;
        }
        return lowerCase.contains("out") ? 2 : 0;
    }
}
