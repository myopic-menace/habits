.class Lapp/personal/habits/TodoPage$11$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage$11;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage$11;

.method constructor <init>(Lapp/personal/habits/TodoPage$11;)V
  .registers 2
  .prologue
  .line 459
    iput-object p1, p0, Lapp/personal/habits/TodoPage$11$1;->this$0:Lapp/personal/habits/TodoPage$11;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 460
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11$1;->this$0:Lapp/personal/habits/TodoPage$11;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$11;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$11$1;->this$0:Lapp/personal/habits/TodoPage$11;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$11;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    return-void
.end method
