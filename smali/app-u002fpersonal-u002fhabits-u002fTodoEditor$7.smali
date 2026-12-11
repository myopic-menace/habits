.class Lapp/personal/habits/TodoEditor$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$dice:[I

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$quest:[Z

.field final synthetic val$time:[I

.method constructor <init>([I[I[ZLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 410
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$7;->val$dice:[I
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$7;->val$time:[I
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$7;->val$quest:[Z
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$7;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 412
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$7;->val$dice:[I
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$7;->val$dice:[I
    aget v4, v0, v2
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$7;->val$time:[I
    aget v0, v0, v2
    if-ltz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$7;->val$quest:[Z
    aget-boolean v0, v0, v2
    if-nez v0, :L2
    move v0, v1
  :L0
    invoke-static { v4, v0 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v1, 2
  :L1
    aput v1, v3, v2
  .line 413
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$7;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 414
    return-void
  :L2
    move v0, v2
  .line 412
    goto :L0
.end method
