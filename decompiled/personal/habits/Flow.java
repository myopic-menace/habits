package app.personal.habits;

/* loaded from: classes.dex */
final class Flow extends android.view.ViewGroup {
    private final int gap;

    @Override // android.view.ViewGroup, android.view.View
    public /* bridge */ /* synthetic */ android.view.ViewOverlay getOverlay() {
        return super.getOverlay();
    }

    Flow(android.content.Context context, int i) {
        super(context);
        this.gap = i;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = (android.view.View.MeasureSpec.getSize(i) - getPaddingLeft()) - getPaddingRight();
        if (android.view.View.MeasureSpec.getMode(i) == 0) {
            size = Integer.MAX_VALUE;
        }
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        for (int i7 = 0; i7 < getChildCount(); i7++) {
            android.view.View childAt = getChildAt(i7);
            if (childAt.getVisibility() != 8) {
                measureChild(childAt, android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max(0, size), Integer.MIN_VALUE), android.view.View.MeasureSpec.makeMeasureSpec(0, 0));
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i6 > 0 && i6 + measuredWidth > size) {
                    i5 += i4 + this.gap;
                    i4 = 0;
                    i6 = 0;
                }
                i6 += measuredWidth + this.gap;
                i3 = java.lang.Math.max(i3, i6 - this.gap);
                i4 = java.lang.Math.max(i4, measuredHeight);
            }
        }
        setMeasuredDimension(android.view.View.MeasureSpec.getMode(i) == 1073741824 ? android.view.View.MeasureSpec.getSize(i) : getPaddingLeft() + i3 + getPaddingRight(), i5 + i4 + getPaddingTop() + getPaddingBottom());
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int paddingLeft = ((i3 - i) - getPaddingLeft()) - getPaddingRight();
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        for (int i8 = 0; i8 < getChildCount(); i8++) {
            android.view.View childAt = getChildAt(i8);
            if (childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (i5 > 0 && i5 + measuredWidth > paddingLeft) {
                    i5 = 0;
                    i6 += i7 + this.gap;
                    i7 = 0;
                }
                childAt.layout(getPaddingLeft() + i5, getPaddingTop() + i6, getPaddingLeft() + i5 + measuredWidth, getPaddingTop() + i6 + measuredHeight);
                i5 += this.gap + measuredWidth;
                i7 = java.lang.Math.max(i7, measuredHeight);
            }
        }
    }
}
