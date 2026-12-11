.class Lapp/personal/habits/MainActivity$10;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->slideTo(II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$dir:I

.field final synthetic val$page:Landroid/view/View;

.field final synthetic val$t:I

.field final synthetic val$w:F

.method constructor <init>(Lapp/personal/habits/MainActivity;Landroid/view/View;IFI)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 480
    iput-object p1, p0, Lapp/personal/habits/MainActivity$10;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$10;->val$page:Landroid/view/View;
    iput p3, p0, Lapp/personal/habits/MainActivity$10;->val$dir:I
    iput p4, p0, Lapp/personal/habits/MainActivity$10;->val$w:F
    iput p5, p0, Lapp/personal/habits/MainActivity$10;->val$t:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 482
    iget-object v0, p0, Lapp/personal/habits/MainActivity$10;->val$page:Landroid/view/View;
    iget v1, p0, Lapp/personal/habits/MainActivity$10;->val$dir:I
    int-to-float v1, v1
    iget v2, p0, Lapp/personal/habits/MainActivity$10;->val$w:F
    mul-float/2addr v1, v2
    const/high16 v2, 16000
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 483
    iget-object v0, p0, Lapp/personal/habits/MainActivity$10;->this$0:Lapp/personal/habits/MainActivity;
    iget v1, p0, Lapp/personal/habits/MainActivity$10;->val$t:I
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->openTab(I)V
  .line 484
    iget-object v0, p0, Lapp/personal/habits/MainActivity$10;->val$page:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 170
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const v2, 1070386381
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 485
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 486
    return-void
.end method
