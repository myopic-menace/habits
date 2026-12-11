.class final Lapp/personal/habits/SwipeRow;
.super Landroid/widget/FrameLayout;
.source "SwipeRow.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/SwipeRow$Listener;
  }
.end annotation

.field private final back:Landroid/widget/FrameLayout;

.field private final badColor:I

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final front:Landroid/view/View;

.field private final goodColor:I

.field private final leftLabel:Landroid/widget/TextView;

.field private listener:Lapp/personal/habits/SwipeRow$Listener;

.field private final rightLabel:Landroid/widget/TextView;

.field private final slop:I

.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lapp/personal/habits/U$Theme;F)V
  .registers 12
  .prologue
    const v6, -15260098
    const/high16 v3, 16752
    const/4 v5, -1
    const/4 v2, 0
    const/4 v4, -2
  .line 26
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 27
    iput-object p2, p0, Lapp/personal/habits/SwipeRow;->front:Landroid/view/View;
  .line 28
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lapp/personal/habits/SwipeRow;->slop:I
  .line 29
    invoke-static { p3 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    const v0, -7938869
    iput v0, p0, Lapp/personal/habits/SwipeRow;->goodColor:I
  .line 30
    invoke-static { p3 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    const v0, -1070904
    iput v0, p0, Lapp/personal/habits/SwipeRow;->badColor:I
  .line 31
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
  .line 32
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    iget v1, p0, Lapp/personal/habits/SwipeRow;->goodColor:I
    invoke-static { v1, p4 }, Lapp/personal/habits/U;->round(IF)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 33
    const-string v0, "Done"
    const/4 v1, 1
    invoke-static { p1, v0, v3, v6, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/SwipeRow;->leftLabel:Landroid/widget/TextView;
  .line 34
    const-string v0, "Delete"
    const/4 v1, 1
    invoke-static { p1, v0, v3, v6, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/SwipeRow;->rightLabel:Landroid/widget/TextView;
  .line 35
    const/high16 v0, 16816
    invoke-static { p1, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 36
    iget-object v1, p0, Lapp/personal/habits/SwipeRow;->leftLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v2, v0, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 37
    iget-object v1, p0, Lapp/personal/habits/SwipeRow;->rightLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v2, v0, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 38
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lapp/personal/habits/SwipeRow;->leftLabel:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const v3, 8388627
    invoke-direct { v2, v4, v4, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 40
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lapp/personal/habits/SwipeRow;->rightLabel:Landroid/widget/TextView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const v3, 8388629
    invoke-direct { v2, v4, v4, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 42
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 43
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v5, v5 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/SwipeRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 44
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v5, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, p2, v0 }, Lapp/personal/habits/SwipeRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 45
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/SwipeRow;)Lapp/personal/habits/SwipeRow$Listener;
  .registers 2
  .prologue
  .line 12
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->listener:Lapp/personal/habits/SwipeRow$Listener;
    return-object v0
.end method

.method static synthetic access$100(Lapp/personal/habits/SwipeRow;)Landroid/widget/FrameLayout;
  .registers 2
  .prologue
  .line 12
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .prologue
  .line 12
    invoke-super { p0 }, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 12
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
  .registers 2
  .prologue
  .line 12
    invoke-super { p0 }, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/high16 v6, 16320
    const/4 v1, 1
    const/4 v0, 0
  .line 53
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    packed-switch v2, :L3
  :L0
  .line 69
    return v0
  :L1
  .line 55
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    iput v1, p0, Lapp/personal/habits/SwipeRow;->downX:F
  .line 56
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    iput v1, p0, Lapp/personal/habits/SwipeRow;->downY:F
  .line 57
    iput-boolean v0, p0, Lapp/personal/habits/SwipeRow;->dragging:Z
    goto :L0
  :L2
  .line 60
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, p0, Lapp/personal/habits/SwipeRow;->downX:F
    sub-float/2addr v2, v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    iget v4, p0, Lapp/personal/habits/SwipeRow;->downY:F
    sub-float/2addr v3, v4
  .line 61
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    iget v5, p0, Lapp/personal/habits/SwipeRow;->slop:I
    int-to-float v5, v5
    mul-float/2addr v5, v6
    cmpl-float v4, v4, v5
    if-lez v4, :L0
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    mul-float/2addr v3, v6
    cmpl-float v2, v2, v3
    if-lez v2, :L0
  .line 62
    iput-boolean v1, p0, Lapp/personal/habits/SwipeRow;->dragging:Z
  .line 63
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    move v0, v1
  .line 64
    goto :L0
  .line 53
  :L3
  .packed-switch 0
    :L1
    :L0
    :L2
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/4 v4, 4
    const/4 v6, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 75
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L16
  :L0
  .line 106
    return v1
  :L1
  .line 77
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lapp/personal/habits/SwipeRow;->downX:F
    goto :L0
  :L2
  .line 80
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v3, p0, Lapp/personal/habits/SwipeRow;->downX:F
    sub-float/2addr v0, v3
  .line 81
    iget-object v3, p0, Lapp/personal/habits/SwipeRow;->front:Landroid/view/View;
    invoke-virtual { v3, v0 }, Landroid/view/View;->setTranslationX(F)V
  .line 82
    iget-object v3, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    invoke-virtual { v3, v2 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 83
    cmpl-float v0, v0, v6
    if-lez v0, :L7
    move v0, v1
  :L3
  .line 84
    iget-object v5, p0, Lapp/personal/habits/SwipeRow;->back:Landroid/widget/FrameLayout;
    if-eqz v0, :L8
    iget v3, p0, Lapp/personal/habits/SwipeRow;->goodColor:I
  :L4
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getContext()Landroid/content/Context;
    move-result-object v6
    const/high16 v7, 16784
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    int-to-float v6, v6
    invoke-static { v3, v6 }, Lapp/personal/habits/U;->round(IF)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual { v5, v3 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 85
    iget-object v5, p0, Lapp/personal/habits/SwipeRow;->leftLabel:Landroid/widget/TextView;
    if-eqz v0, :L9
    move v3, v2
  :L5
    invoke-virtual { v5, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 86
    iget-object v3, p0, Lapp/personal/habits/SwipeRow;->rightLabel:Landroid/widget/TextView;
    if-eqz v0, :L10
  :L6
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
  :L7
    move v0, v2
  .line 83
    goto :L3
  :L8
  .line 84
    iget v3, p0, Lapp/personal/habits/SwipeRow;->badColor:I
    goto :L4
  :L9
    move v3, v4
  .line 85
    goto :L5
  :L10
    move v4, v2
  .line 86
    goto :L6
  :L11
  .line 91
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->front:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  .line 92
    iput-boolean v2, p0, Lapp/personal/habits/SwipeRow;->dragging:Z
  .line 93
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    invoke-interface { v3, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 94
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-ne v3, v1, :L15
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getWidth()I
    move-result v4
    int-to-float v4, v4
    const v5, 1051260355
    mul-float/2addr v4, v5
    cmpl-float v3, v3, v4
    if-lez v3, :L15
    iget-object v3, p0, Lapp/personal/habits/SwipeRow;->listener:Lapp/personal/habits/SwipeRow$Listener;
    if-eqz v3, :L15
  .line 95
    cmpl-float v0, v0, v6
    if-lez v0, :L12
    move v2, v1
  :L12
  .line 96
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->front:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    if-eqz v2, :L14
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getWidth()I
    move-result v0
    int-to-float v0, v0
  :L13
    invoke-virtual { v3, v0 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 160
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v3, Lapp/personal/habits/SwipeRow$1;
    invoke-direct { v3, p0, v2 }, Lapp/personal/habits/SwipeRow$1;-><init>(Lapp/personal/habits/SwipeRow;Z)V
  .line 97
    invoke-virtual { v0, v3 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 99
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto/16 :L0
  :L14
  .line 96
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->getWidth()I
    move-result v0
    neg-int v0, v0
    int-to-float v0, v0
    goto :L13
  :L15
  .line 101
    invoke-virtual { p0 }, Lapp/personal/habits/SwipeRow;->reset()V
    goto/16 :L0
  .line 75
  :L16
  .packed-switch 0
    :L1
    :L11
    :L2
    :L11
  .end packed-switch
.end method

.method reset()V
  .registers 5
  .prologue
  .line 112
    iget-object v0, p0, Lapp/personal/habits/SwipeRow;->front:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 160
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/SwipeRow$2;
    invoke-direct { v1, p0 }, Lapp/personal/habits/SwipeRow$2;-><init>(Lapp/personal/habits/SwipeRow;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 114
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 115
    return-void
.end method

.method setListener(Lapp/personal/habits/SwipeRow$Listener;)V
  .registers 2
  .prologue
  .line 48
    iput-object p1, p0, Lapp/personal/habits/SwipeRow;->listener:Lapp/personal/habits/SwipeRow$Listener;
  .line 49
    return-void
.end method
