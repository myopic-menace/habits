.class final Lapp/personal/habits/PageScroll;
.super Landroid/widget/ScrollView;
.source "PageScroll.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/PageScroll$Listener;
  }
.end annotation

.field private downX:F

.field private downY:F

.field listener:Lapp/personal/habits/PageScroll$Listener;

.field private final minFling:I

.field private sideways:Z

.field private final slop:I

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 26
    invoke-direct { p0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 27
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    mul-int/lit8 v0, v0, 3
    iput v0, p0, Lapp/personal/habits/PageScroll;->slop:I
  .line 28
    const/high16 v0, 17040
    invoke-static { p1, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/PageScroll;->minFling:I
  .line 29
    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .prologue
  .line 13
    invoke-super { p0 }, Landroid/widget/ScrollView;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 13
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
  .registers 2
  .prologue
  .line 13
    invoke-super { p0 }, Landroid/widget/ScrollView;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 33
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    packed-switch v2, :L6
  :L0
  .line 51
    iget-boolean v2, p0, Lapp/personal/habits/PageScroll;->sideways:Z
    if-nez v2, :L1
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    if-eqz v2, :L2
  :L1
    move v0, v1
  :L2
    move v1, v0
  :L3
    return v1
  :L4
  .line 35
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iput v2, p0, Lapp/personal/habits/PageScroll;->downX:F
  .line 36
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iput v2, p0, Lapp/personal/habits/PageScroll;->downY:F
  .line 37
    iput-boolean v0, p0, Lapp/personal/habits/PageScroll;->sideways:Z
    goto :L0
  :L5
  .line 40
    iget-object v2, p0, Lapp/personal/habits/PageScroll;->listener:Lapp/personal/habits/PageScroll$Listener;
    if-eqz v2, :L0
    iget-object v2, p0, Lapp/personal/habits/PageScroll;->listener:Lapp/personal/habits/PageScroll$Listener;
    invoke-interface { v2 }, Lapp/personal/habits/PageScroll$Listener;->swipeAllowed()Z
    move-result v2
    if-eqz v2, :L0
    iget-boolean v2, p0, Lapp/personal/habits/PageScroll;->sideways:Z
    if-nez v2, :L0
  .line 41
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, p0, Lapp/personal/habits/PageScroll;->downX:F
    sub-float/2addr v2, v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    iget v4, p0, Lapp/personal/habits/PageScroll;->downY:F
    sub-float/2addr v3, v4
  .line 42
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    iget v5, p0, Lapp/personal/habits/PageScroll;->slop:I
    int-to-float v5, v5
    cmpl-float v4, v4, v5
    if-lez v4, :L0
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    const/high16 v4, 16384
    mul-float/2addr v3, v4
    cmpl-float v2, v2, v3
    if-lez v2, :L0
  .line 43
    iput-boolean v1, p0, Lapp/personal/habits/PageScroll;->sideways:Z
    goto :L3
  .line 33
  :L6
  .packed-switch 0
    :L4
    :L0
    :L5
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/high16 v7, 16256
    const/4 v6, 0
    const/4 v3, 0
    const/4 v2, 1
  .line 56
    iget-boolean v0, p0, Lapp/personal/habits/PageScroll;->sideways:Z
    if-nez v0, :L1
    invoke-super { p0, p1 }, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
  :L0
  .line 74
    return v2
  :L1
  .line 57
    invoke-virtual { p0 }, Lapp/personal/habits/PageScroll;->getChildCount()I
    move-result v0
    if-lez v0, :L6
    invoke-virtual { p0, v3 }, Lapp/personal/habits/PageScroll;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  :L2
  .line 58
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    iget v4, p0, Lapp/personal/habits/PageScroll;->downX:F
    sub-float/2addr v1, v4
  .line 59
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
    packed-switch v4, :L10
    goto :L0
  :L3
  .line 68
    iput-boolean v3, p0, Lapp/personal/habits/PageScroll;->sideways:Z
  .line 69
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
    if-ne v4, v2, :L9
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    iget v5, p0, Lapp/personal/habits/PageScroll;->minFling:I
    int-to-float v5, v5
    cmpl-float v4, v4, v5
    if-lez v4, :L9
    iget-object v4, p0, Lapp/personal/habits/PageScroll;->listener:Lapp/personal/habits/PageScroll$Listener;
    if-eqz v4, :L9
    iget-object v4, p0, Lapp/personal/habits/PageScroll;->listener:Lapp/personal/habits/PageScroll$Listener;
  .line 70
    cmpg-float v1, v1, v6
    if-gez v1, :L8
    move v1, v2
  :L4
    invoke-interface { v4, v1 }, Lapp/personal/habits/PageScroll$Listener;->swipe(I)Z
    move-result v1
    if-eqz v1, :L9
    move v1, v2
  :L5
  .line 71
    if-nez v1, :L0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v4, 150
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
  :L6
  .line 57
    const/4 v0, 0
    goto :L2
  :L7
  .line 61
    if-eqz v0, :L0
  .line 62
    const v3, 1051931443
    mul-float/2addr v3, v1
    invoke-virtual { v0, v3 }, Landroid/view/View;->setTranslationX(F)V
  .line 63
    const v3, 1053609165
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    invoke-virtual { p0 }, Lapp/personal/habits/PageScroll;->getWidth()I
    move-result v4
    int-to-float v4, v4
    const/high16 v5, 16384
    mul-float/2addr v4, v5
    div-float/2addr v1, v4
    invoke-static { v3, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    sub-float v1, v7, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L8
  .line 70
    const/4 v1, -1
    goto :L4
  :L9
    move v1, v3
    goto :L5
  .line 59
  :L10
  .packed-switch 1
    :L3
    :L7
    :L3
  .end packed-switch
.end method
