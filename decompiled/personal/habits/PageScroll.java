package app.personal.habits;

/* loaded from: classes.dex */
final class PageScroll extends android.widget.ScrollView {
    private float downX;
    private float downY;
    app.personal.habits.PageScroll.Listener listener;
    private final int minFling;
    private boolean sideways;
    private final int slop;

    interface Listener {
        boolean swipe(int i);

        boolean swipeAllowed();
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

    PageScroll(android.content.Context context) {
        super(context);
        this.slop = android.view.ViewConfiguration.get(context).getScaledTouchSlop() * 3;
        this.minFling = app.personal.habits.U.dp(context, 72.0f);
    }

    @Override // android.widget.ScrollView, android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.sideways = false;
                break;
            case 2:
                if (this.listener != null && this.listener.swipeAllowed() && !this.sideways) {
                    float x = motionEvent.getX() - this.downX;
                    float y = motionEvent.getY() - this.downY;
                    if (java.lang.Math.abs(x) > this.slop && java.lang.Math.abs(x) > java.lang.Math.abs(y) * 2.0f) {
                        this.sideways = true;
                        return true;
                    }
                }
                break;
        }
        return this.sideways || super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.ScrollView, android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        boolean z;
        if (!this.sideways) {
            return super.onTouchEvent(motionEvent);
        }
        android.view.View childAt = getChildCount() > 0 ? getChildAt(0) : null;
        float x = motionEvent.getX() - this.downX;
        switch (motionEvent.getActionMasked()) {
            case 1:
            case 3:
                this.sideways = false;
                if (motionEvent.getActionMasked() == 1 && java.lang.Math.abs(x) > this.minFling && this.listener != null) {
                    if (this.listener.swipe(x < 0.0f ? 1 : -1)) {
                        z = true;
                        if (z && childAt != null) {
                            childAt.animate().translationX(0.0f).alpha(1.0f).setDuration(150L).start();
                            return true;
                        }
                    }
                }
                z = false;
                return z ? true : true;
            case 2:
                if (childAt == null) {
                    return true;
                }
                childAt.setTranslationX(0.35f * x);
                childAt.setAlpha(1.0f - java.lang.Math.min(0.4f, java.lang.Math.abs(x) / (getWidth() * 2.0f)));
                return true;
            default:
                return true;
        }
    }
}
