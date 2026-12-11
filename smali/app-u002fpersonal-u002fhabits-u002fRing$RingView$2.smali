.class Lapp/personal/habits/Ring$RingView$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Ring.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Ring$RingView;->pop()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Ring$RingView;

.method constructor <init>(Lapp/personal/habits/Ring$RingView;)V
  .registers 2
  .prologue
  .line 183
    iput-object p1, p0, Lapp/personal/habits/Ring$RingView$2;->this$0:Lapp/personal/habits/Ring$RingView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/high16 v1, 16256
  .line 184
    iget-object v0, p0, Lapp/personal/habits/Ring$RingView$2;->this$0:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0 }, Lapp/personal/habits/Ring$RingView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method
