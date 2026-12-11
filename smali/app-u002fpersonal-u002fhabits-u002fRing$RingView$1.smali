.class Lapp/personal/habits/Ring$RingView$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "Ring.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Ring$RingView;->animateTo(Lapp/personal/habits/Ring$Look;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$doneAfter:Z

.method constructor <init>(Lapp/personal/habits/Ring$RingView;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 171
    iput-object p1, p0, Lapp/personal/habits/Ring$RingView$1;->this$0:Lapp/personal/habits/Ring$RingView;
    iput-boolean p2, p0, Lapp/personal/habits/Ring$RingView$1;->val$doneAfter:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 173
    iget-object v1, p0, Lapp/personal/habits/Ring$RingView$1;->this$0:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iput v0, v1, Lapp/personal/habits/Ring$RingView;->progress:F
  .line 174
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result v0
    const/high16 v1, 16256
    cmpl-float v0, v0, v1
    if-ltz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView$1;->this$0:Lapp/personal/habits/Ring$RingView;
    iget-object v0, v0, Lapp/personal/habits/Ring$RingView;->look:Lapp/personal/habits/Ring$Look;
    iget-boolean v1, p0, Lapp/personal/habits/Ring$RingView$1;->val$doneAfter:Z
    iput-boolean v1, v0, Lapp/personal/habits/Ring$Look;->done:Z
  :L0
  .line 175
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView$1;->this$0:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0 }, Lapp/personal/habits/Ring$RingView;->invalidate()V
  .line 176
    return-void
.end method
