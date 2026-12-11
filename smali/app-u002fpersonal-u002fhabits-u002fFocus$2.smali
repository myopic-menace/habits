.class Lapp/personal/habits/Focus$2;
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
  .line 211
    iput-object p1, p0, Lapp/personal/habits/Focus$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 212
    iget-object v0, p0, Lapp/personal/habits/Focus$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Focus;->show(Lapp/personal/habits/MainActivity;)V
    return-void
.end method
