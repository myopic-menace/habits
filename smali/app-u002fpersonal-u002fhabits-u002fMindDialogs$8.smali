.class Lapp/personal/habits/MindDialogs$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->jar(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$card:Landroid/widget/LinearLayout;

.field final synthetic val$pull:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 267
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$8;->val$pull:Ljava/lang/Runnable;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$8;->val$card:Landroid/widget/LinearLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/high16 v2, 16256
    const v1, 1064682127
  .line 269
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$8;->val$pull:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 270
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$8;->val$card:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 271
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$8;->val$card:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setScaleX(F)V
  .line 272
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$8;->val$card:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setScaleY(F)V
  .line 273
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$8;->val$card:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 220
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 274
    return-void
.end method
