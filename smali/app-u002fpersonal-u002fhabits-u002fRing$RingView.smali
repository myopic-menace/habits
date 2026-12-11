.class final Lapp/personal/habits/Ring$RingView;
.super Landroid/view/View;
.source "Ring.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Ring;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "RingView"
.end annotation

.field private anim:Landroid/animation/ValueAnimator;

.field look:Lapp/personal/habits/Ring$Look;

.field progress:F

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 148
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 143
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
  .line 149
    return-void
.end method

.method animateTo(Lapp/personal/habits/Ring$Look;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 160
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 161
    iget-boolean v0, p1, Lapp/personal/habits/Ring$Look;->done:Z
  .line 162
    iget v1, p1, Lapp/personal/habits/Ring$Look;->progress:F
    iget v2, p0, Lapp/personal/habits/Ring$RingView;->progress:F
    cmpg-float v1, v1, v2
    if-ltz v1, :L1
    iget-boolean v1, p1, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-nez v1, :L1
    iget-boolean v1, p1, Lapp/personal/habits/Ring$Look;->running:Z
    iget-object v2, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
    iget-boolean v2, v2, Lapp/personal/habits/Ring$Look;->running:Z
    if-eq v1, v2, :L3
  :L1
  .line 163
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 164
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->pop()V
  :L2
  .line 180
    return-void
  :L3
  .line 167
    iput-object p1, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
  .line 168
    iget-object v1, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
    iput-boolean v3, v1, Lapp/personal/habits/Ring$Look;->done:Z
  .line 169
    const/4 v1, 2
    new-array v1, v1, [F
    iget v2, p0, Lapp/personal/habits/Ring$RingView;->progress:F
    aput v2, v1, v3
    const/4 v2, 1
    iget v3, p1, Lapp/personal/habits/Ring$Look;->progress:F
    aput v3, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
  .line 170
    iget-object v1, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 260
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 171
    iget-object v1, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    new-instance v2, Lapp/personal/habits/Ring$RingView$1;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/Ring$RingView$1;-><init>(Lapp/personal/habits/Ring$RingView;Z)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 178
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 179
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->pop()V
    goto :L2
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
  .line 190
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->getHeight()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    int-to-float v1, v1
    iget-object v2, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
    iget v3, p0, Lapp/personal/habits/Ring$RingView;->progress:F
    invoke-static { v0, p1, v1, v2, v3 }, Lapp/personal/habits/Ring;->draw(Landroid/content/Context;Landroid/graphics/Canvas;FLapp/personal/habits/Ring$Look;F)V
  .line 191
    return-void
.end method

.method pop()V
  .registers 5
  .prologue
    const v1, 1066359849
  .line 183
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 110
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/Ring$RingView$2;
    invoke-direct { v1, p0 }, Lapp/personal/habits/Ring$RingView$2;-><init>(Lapp/personal/habits/Ring$RingView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 185
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 186
    return-void
.end method

.method set(Lapp/personal/habits/Ring$Look;)V
  .registers 3
  .prologue
  .line 152
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 153
    iput-object p1, p0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
  .line 154
    iget v0, p1, Lapp/personal/habits/Ring$Look;->progress:F
    iput v0, p0, Lapp/personal/habits/Ring$RingView;->progress:F
  .line 155
    invoke-virtual { p0 }, Lapp/personal/habits/Ring$RingView;->invalidate()V
  .line 156
    return-void
.end method
