.class Lapp/personal/habits/TodoEditor$5$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$5;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$5;

.field final synthetic val$l:Lapp/personal/habits/TodoList;

.method constructor <init>(Lapp/personal/habits/TodoEditor$5;Lapp/personal/habits/TodoList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 351
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$5$1;->this$0:Lapp/personal/habits/TodoEditor$5;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$5$1;->val$l:Lapp/personal/habits/TodoList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 352
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5$1;->this$0:Lapp/personal/habits/TodoEditor$5;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$5;->val$list:[Ljava/lang/String;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5$1;->val$l:Lapp/personal/habits/TodoList;
    iget-object v1, v1, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    aput-object v1, v0, v2
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5$1;->this$0:Lapp/personal/habits/TodoEditor$5;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$5;->val$drawRef:[Ljava/lang/Runnable;
    aget-object v0, v0, v2
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
