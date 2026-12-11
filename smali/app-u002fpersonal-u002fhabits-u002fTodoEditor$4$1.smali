.class Lapp/personal/habits/TodoEditor$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$4;

.field final synthetic val$s:Lapp/personal/habits/Todo$Sub;

.method constructor <init>(Lapp/personal/habits/TodoEditor$4;Lapp/personal/habits/Todo$Sub;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 283
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4$1;->this$0:Lapp/personal/habits/TodoEditor$4;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4$1;->val$s:Lapp/personal/habits/Todo$Sub;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 284
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$4$1;->val$s:Lapp/personal/habits/Todo$Sub;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$1;->val$s:Lapp/personal/habits/Todo$Sub;
    iget-boolean v0, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, v2, Lapp/personal/habits/Todo$Sub;->done:Z
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$1;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$4;->val$drawSubs:[Ljava/lang/Runnable;
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L1
    move v0, v1
    goto :L0
.end method
