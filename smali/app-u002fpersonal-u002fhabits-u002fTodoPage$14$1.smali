.class Lapp/personal/habits/TodoPage$14$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage$14;->onSwipe(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage$14;

.field final synthetic val$right:Z

.method constructor <init>(Lapp/personal/habits/TodoPage$14;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 494
    iput-object p1, p0, Lapp/personal/habits/TodoPage$14$1;->this$0:Lapp/personal/habits/TodoPage$14;
    iput-boolean p2, p0, Lapp/personal/habits/TodoPage$14$1;->val$right:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 496
    iget-boolean v0, p0, Lapp/personal/habits/TodoPage$14$1;->val$right:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14$1;->this$0:Lapp/personal/habits/TodoPage$14;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$14;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$14$1;->this$0:Lapp/personal/habits/TodoPage$14;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$14;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  :L0
  .line 498
    return-void
  :L1
  .line 497
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14$1;->this$0:Lapp/personal/habits/TodoPage$14;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$14;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$14$1;->this$0:Lapp/personal/habits/TodoPage$14;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$14;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->delete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    goto :L0
.end method
