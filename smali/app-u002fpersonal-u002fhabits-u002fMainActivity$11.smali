.class Lapp/personal/habits/MainActivity$11;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->render()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$y:I

.method constructor <init>(Lapp/personal/habits/MainActivity;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 508
    iput-object p1, p0, Lapp/personal/habits/MainActivity$11;->this$0:Lapp/personal/habits/MainActivity;
    iput p2, p0, Lapp/personal/habits/MainActivity$11;->val$y:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 509
    iget-object v0, p0, Lapp/personal/habits/MainActivity$11;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$700(Lapp/personal/habits/MainActivity;)Lapp/personal/habits/PageScroll;
    move-result-object v0
    const/4 v1, 0
    iget v2, p0, Lapp/personal/habits/MainActivity$11;->val$y:I
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/PageScroll;->scrollTo(II)V
    return-void
.end method
