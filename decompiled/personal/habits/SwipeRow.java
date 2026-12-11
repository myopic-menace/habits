package app.personal.habits;

/* loaded from: classes.dex */
final class SwipeRow extends android.widget.FrameLayout {
    private final android.widget.FrameLayout back;
    private final int badColor;
    private float downX;
    private float downY;
    private boolean dragging;
    private final android.view.View front;
    private final int goodColor;
    private final android.widget.TextView leftLabel;
    private app.personal.habits.SwipeRow.Listener listener;
    private final android.widget.TextView rightLabel;
    private final int slop;

    interface Listener {
        void onSwipe(boolean z);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ android.view.ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return super.generateDefaultLayoutParams();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public /* bridge */ /* synthetic */ android.view.ViewGroup.LayoutParams generateLayoutParams(android.util.AttributeSet attributeSet) {
        return super.generateLayoutParams(attributeSet);
    }

    @Override // android.view.ViewGroup, android.view.View
    public /* bridge */ /* synthetic */ android.view.ViewOverlay getOverlay() {
        return super.getOverlay();
    }

    SwipeRow(android.content.Context context, android.view.View view, app.personal.habits.U.Theme theme, float f) {
        super(context);
        this.front = view;
        this.slop = android.view.ViewConfiguration.get(context).getScaledTouchSlop();
        java.util.Objects.requireNonNull(theme);
        this.goodColor = app.personal.habits.Pal.TEAL;
        java.util.Objects.requireNonNull(theme);
        this.badColor = app.personal.habits.Pal.ROSE;
        this.back = new android.widget.FrameLayout(context);
        this.back.setBackground(app.personal.habits.U.round(this.goodColor, f));
        this.leftLabel = app.personal.habits.U.text(context, "Done", 15.0f, app.personal.habits.Pal.INK, true);
        this.rightLabel = app.personal.habits.U.text(context, "Delete", 15.0f, app.personal.habits.Pal.INK, true);
        int dp = app.personal.habits.U.dp(context, 22.0f);
        this.leftLabel.setPadding(dp, 0, dp, 0);
        this.rightLabel.setPadding(dp, 0, dp, 0);
        this.back.addView(this.leftLabel, new android.widget.FrameLayout.LayoutParams(-2, -2, 8388627));
        this.back.addView(this.rightLabel, new android.widget.FrameLayout.LayoutParams(-2, -2, 8388629));
        this.back.setVisibility(4);
        addView(this.back, new android.widget.FrameLayout.LayoutParams(-1, -1));
        addView(view, new android.widget.FrameLayout.LayoutParams(-1, -2));
    }

    void setListener(app.personal.habits.SwipeRow.Listener listener) {
        this.listener = listener;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.dragging = false;
                break;
            case 2:
                float x = motionEvent.getX() - this.downX;
                float y = motionEvent.getY() - this.downY;
                if (java.lang.Math.abs(x) > this.slop * 1.5f && java.lang.Math.abs(x) > java.lang.Math.abs(y) * 1.5f) {
                    this.dragging = true;
                    getParent().requestDisallowInterceptTouchEvent(true);
                    break;
                }
                break;
        }
        return false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:3:0x000b, code lost:
    
        return true;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean onTouchEvent(android.view.MotionEvent r9) {
        /*
            r8 = this;
            r4 = 4
            r6 = 0
            r1 = 1
            r2 = 0
            int r0 = r9.getActionMasked()
            switch(r0) {
                case 0: goto Lc;
                case 1: goto L5a;
                case 2: goto L13;
                case 3: goto L5a;
                default: goto Lb;
            }
        Lb:
            return r1
        Lc:
            float r0 = r9.getX()
            r8.downX = r0
            goto Lb
        L13:
            float r0 = r9.getX()
            float r3 = r8.downX
            float r0 = r0 - r3
            android.view.View r3 = r8.front
            r3.setTranslationX(r0)
            android.widget.FrameLayout r3 = r8.back
            r3.setVisibility(r2)
            int r0 = (r0 > r6 ? 1 : (r0 == r6 ? 0 : -1))
            if (r0 <= 0) goto L51
            r0 = r1
        L29:
            android.widget.FrameLayout r5 = r8.back
            if (r0 == 0) goto L53
            int r3 = r8.goodColor
        L2f:
            android.content.Context r6 = r8.getContext()
            r7 = 1099956224(0x41900000, float:18.0)
            int r6 = app.personal.habits.U.dp(r6, r7)
            float r6 = (float) r6
            android.graphics.drawable.GradientDrawable r3 = app.personal.habits.U.round(r3, r6)
            r5.setBackground(r3)
            android.widget.TextView r5 = r8.leftLabel
            if (r0 == 0) goto L56
            r3 = r2
        L46:
            r5.setVisibility(r3)
            android.widget.TextView r3 = r8.rightLabel
            if (r0 == 0) goto L58
        L4d:
            r3.setVisibility(r4)
            goto Lb
        L51:
            r0 = r2
            goto L29
        L53:
            int r3 = r8.badColor
            goto L2f
        L56:
            r3 = r4
            goto L46
        L58:
            r4 = r2
            goto L4d
        L5a:
            android.view.View r0 = r8.front
            float r0 = r0.getTranslationX()
            r8.dragging = r2
            android.view.ViewParent r3 = r8.getParent()
            r3.requestDisallowInterceptTouchEvent(r2)
            int r3 = r9.getActionMasked()
            if (r3 != r1) goto Lb5
            float r3 = java.lang.Math.abs(r0)
            int r4 = r8.getWidth()
            float r4 = (float) r4
            r5 = 1051260355(0x3ea8f5c3, float:0.33)
            float r4 = r4 * r5
            int r3 = (r3 > r4 ? 1 : (r3 == r4 ? 0 : -1))
            if (r3 <= 0) goto Lb5
            app.personal.habits.SwipeRow$Listener r3 = r8.listener
            if (r3 == 0) goto Lb5
            int r0 = (r0 > r6 ? 1 : (r0 == r6 ? 0 : -1))
            if (r0 <= 0) goto L89
            r2 = r1
        L89:
            android.view.View r0 = r8.front
            android.view.ViewPropertyAnimator r3 = r0.animate()
            if (r2 == 0) goto Lae
            int r0 = r8.getWidth()
            float r0 = (float) r0
        L96:
            android.view.ViewPropertyAnimator r0 = r3.translationX(r0)
            r4 = 160(0xa0, double:7.9E-322)
            android.view.ViewPropertyAnimator r0 = r0.setDuration(r4)
            app.personal.habits.SwipeRow$1 r3 = new app.personal.habits.SwipeRow$1
            r3.<init>()
            android.view.ViewPropertyAnimator r0 = r0.withEndAction(r3)
            r0.start()
            goto Lb
        Lae:
            int r0 = r8.getWidth()
            int r0 = -r0
            float r0 = (float) r0
            goto L96
        Lb5:
            r8.reset()
            goto Lb
        */
        throw new UnsupportedOperationException("Method not decompiled: app.personal.habits.SwipeRow.onTouchEvent(android.view.MotionEvent):boolean");
    }

    void reset() {
        this.front.animate().translationX(0.0f).setDuration(160L).withEndAction(new java.lang.Runnable() { // from class: app.personal.habits.SwipeRow.2
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SwipeRow.this.back.setVisibility(4);
            }
        }).start();
    }
}
