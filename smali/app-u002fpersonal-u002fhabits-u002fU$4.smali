.class Lapp/personal/habits/U$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/U;->collapse(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$end:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 208
    iput-object p1, p0, Lapp/personal/habits/U$4;->val$end:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 209
    iget-object v0, p0, Lapp/personal/habits/U$4;->val$end:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
