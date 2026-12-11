.class Lapp/personal/habits/TodoEditor$4$3;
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
  .line 301
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4$3;->this$0:Lapp/personal/habits/TodoEditor$4;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4$3;->val$s:Lapp/personal/habits/Todo$Sub;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 302
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$3;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$4;->val$subs:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4$3;->val$s:Lapp/personal/habits/Todo$Sub;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$3;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$4;->val$drawSubs:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
