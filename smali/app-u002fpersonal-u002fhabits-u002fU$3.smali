.class Lapp/personal/habits/U$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/U;->collapse(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;

.field final synthetic val$v:Landroid/view/View;

.method constructor <init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 201
    iput-object p1, p0, Lapp/personal/habits/U$3;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    iput-object p2, p0, Lapp/personal/habits/U$3;->val$v:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 5
  .prologue
  .line 203
    iget-object v1, p0, Lapp/personal/habits/U$3;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 204
    iget-object v0, p0, Lapp/personal/habits/U$3;->val$v:Landroid/view/View;
    const/high16 v1, 16256
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 205
    iget-object v0, p0, Lapp/personal/habits/U$3;->val$v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->requestLayout()V
  .line 206
    return-void
.end method
