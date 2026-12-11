.class Lapp/personal/habits/TodoPage$11$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage$11$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/TodoPage$11$2;

.method constructor <init>(Lapp/personal/habits/TodoPage$11$2;)V
  .registers 2
  .prologue
  .line 473
    iput-object p1, p0, Lapp/personal/habits/TodoPage$11$2$1;->this$1:Lapp/personal/habits/TodoPage$11$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 474
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11$2$1;->this$1:Lapp/personal/habits/TodoPage$11$2;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$11$2;->this$0:Lapp/personal/habits/TodoPage$11;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$11;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$11$2$1;->this$1:Lapp/personal/habits/TodoPage$11$2;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$11$2;->this$0:Lapp/personal/habits/TodoPage$11;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$11;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    return-void
.end method
