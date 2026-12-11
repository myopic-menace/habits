package app.personal.habits;

/* loaded from: classes.dex */
final class DragList extends android.widget.LinearLayout {
    private app.personal.habits.DragList.OnReorder cb;
    private float[] centers;
    private android.view.View dragging;
    private int footprint;
    private int from;
    private final java.util.List<java.lang.String> ids;
    private float startRawY;
    private int startScroll;
    private int to;

    interface OnReorder {
        void onReorder(java.util.List<java.lang.String> list);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ android.view.ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return super.generateDefaultLayoutParams();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public /* bridge */ /* synthetic */ android.view.ViewGroup.LayoutParams generateLayoutParams(android.util.AttributeSet attributeSet) {
        return super.generateLayoutParams(attributeSet);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    protected /* bridge */ /* synthetic */ android.view.ViewGroup.LayoutParams generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return super.generateLayoutParams(layoutParams);
    }

    @Override // android.view.ViewGroup, android.view.View
    public /* bridge */ /* synthetic */ android.view.ViewOverlay getOverlay() {
        return super.getOverlay();
    }

    DragList(android.content.Context context) {
        super(context);
        this.ids = new java.util.ArrayList();
        setOrientation(1);
        setClipChildren(false);
    }

    void setOnReorder(app.personal.habits.DragList.OnReorder onReorder) {
        this.cb = onReorder;
    }

    void add(final android.view.View view, android.view.View view2, java.lang.String str, android.widget.LinearLayout.LayoutParams layoutParams) {
        addView(view, layoutParams);
        this.ids.add(str);
        view2.setOnTouchListener(new android.view.View.OnTouchListener() { // from class: app.personal.habits.DragList.1
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Code restructure failed: missing block: B:3:0x0008, code lost:
            
                return true;
             */
            @Override // android.view.View.OnTouchListener
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public boolean onTouch(android.view.View r5, android.view.MotionEvent r6) {
                /*
                    r4 = this;
                    r3 = 1
                    int r0 = r6.getActionMasked()
                    switch(r0) {
                        case 0: goto L9;
                        case 1: goto L1f;
                        case 2: goto L15;
                        case 3: goto L1f;
                        default: goto L8;
                    }
                L8:
                    return r3
                L9:
                    app.personal.habits.DragList r0 = app.personal.habits.DragList.this
                    android.view.View r1 = r2
                    float r2 = r6.getRawY()
                    app.personal.habits.DragList.access$000(r0, r1, r2)
                    goto L8
                L15:
                    app.personal.habits.DragList r0 = app.personal.habits.DragList.this
                    float r1 = r6.getRawY()
                    app.personal.habits.DragList.access$100(r0, r1)
                    goto L8
                L1f:
                    app.personal.habits.DragList r0 = app.personal.habits.DragList.this
                    app.personal.habits.DragList.access$200(r0)
                    goto L8
                */
                throw new UnsupportedOperationException("Method not decompiled: app.personal.habits.DragList.AnonymousClass1.onTouch(android.view.View, android.view.MotionEvent):boolean");
            }
        });
    }

    private android.widget.ScrollView scroller() {
        android.view.ViewParent parent = getParent();
        while (parent != null && !(parent instanceof android.widget.ScrollView)) {
            parent = parent.getParent();
        }
        return (android.widget.ScrollView) parent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void start(android.view.View view, float f) {
        if (this.dragging == null) {
            this.dragging = view;
            int indexOfChild = indexOfChild(view);
            this.to = indexOfChild;
            this.from = indexOfChild;
            this.startRawY = f;
            android.widget.ScrollView scroller = scroller();
            this.startScroll = scroller == null ? 0 : scroller.getScrollY();
            int childCount = getChildCount();
            this.centers = new float[childCount];
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = getChildAt(i);
                this.centers[i] = (childAt.getHeight() / 2.0f) + childAt.getTop();
            }
            android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
            this.footprint = marginLayoutParams.bottomMargin + view.getHeight() + marginLayoutParams.topMargin;
            getParent().requestDisallowInterceptTouchEvent(true);
            view.setTranslationZ(app.personal.habits.U.dp(getContext(), 10.0f));
            view.animate().scaleX(1.03f).scaleY(1.03f).alpha(0.92f).setDuration(120L).start();
            view.performHapticFeedback(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void move(float f) {
        if (this.dragging != null) {
            android.widget.ScrollView scroller = scroller();
            if (scroller != null) {
                scroller.getGlobalVisibleRect(new android.graphics.Rect());
                int dp = app.personal.habits.U.dp(getContext(), 56.0f);
                if (f < r2.top + dp) {
                    scroller.scrollBy(0, -app.personal.habits.U.dp(getContext(), 10.0f));
                } else if (f > r2.bottom - dp) {
                    scroller.scrollBy(0, app.personal.habits.U.dp(getContext(), 10.0f));
                }
            }
            float max = java.lang.Math.max(-this.centers[this.from], java.lang.Math.min(this.centers[this.centers.length - 1] - this.centers[this.from], (scroller == null ? 0 : scroller.getScrollY() - this.startScroll) + (f - this.startRawY)));
            this.dragging.setTranslationY(max);
            float f2 = this.centers[this.from] + max;
            int i = this.from;
            int i2 = this.from;
            while (true) {
                i2++;
                if (i2 >= this.centers.length) {
                    break;
                } else if (f2 > this.centers[i2]) {
                    i = i2;
                }
            }
            int i3 = i;
            for (int i4 = this.from - 1; i4 >= 0; i4--) {
                if (f2 < this.centers[i4]) {
                    i3 = i4;
                }
            }
            if (i3 != this.to) {
                this.to = i3;
                this.dragging.performHapticFeedback(4);
            }
            for (int i5 = 0; i5 < getChildCount(); i5++) {
                if (i5 != this.from) {
                    float f3 = 0.0f;
                    if (this.from < this.to && i5 > this.from && i5 <= this.to) {
                        f3 = -this.footprint;
                    } else if (this.to < this.from && i5 >= this.to && i5 < this.from) {
                        f3 = this.footprint;
                    }
                    android.view.View childAt = getChildAt(i5);
                    if (childAt.getTranslationY() != f3) {
                        childAt.animate().translationY(f3).setDuration(140L).start();
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drop() {
        if (this.dragging != null) {
            android.view.View view = this.dragging;
            this.dragging = null;
            getParent().requestDisallowInterceptTouchEvent(false);
            for (int i = 0; i < getChildCount(); i++) {
                android.view.View childAt = getChildAt(i);
                childAt.animate().cancel();
                childAt.setTranslationY(0.0f);
            }
            view.setTranslationZ(0.0f);
            view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(120L).start();
            if (this.to != this.from) {
                android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                removeViewAt(this.from);
                addView(view, this.to, layoutParams);
                this.ids.add(this.to, this.ids.remove(this.from));
                if (this.cb != null) {
                    this.cb.onReorder(new java.util.ArrayList(this.ids));
                }
            }
        }
    }
}
