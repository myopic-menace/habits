.class Lapp/personal/habits/Focus$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus;->banner(Lapp/personal/habits/MainActivity;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 202
    iput-object p1, p0, Lapp/personal/habits/Focus$1;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 204
    iget-object v0, p0, Lapp/personal/habits/Focus$1;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Focus;->stop(Landroid/content/Context;)V
  .line 205
    iget-object v0, p0, Lapp/personal/habits/Focus$1;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Focus timer stopped"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 206
    iget-object v0, p0, Lapp/personal/habits/Focus$1;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 207
    return-void
.end method
