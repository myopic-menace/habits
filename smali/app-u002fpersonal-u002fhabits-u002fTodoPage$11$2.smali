.class Lapp/personal/habits/TodoPage$11$2;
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
  .line 471
    iput-object p1, p0, Lapp/personal/habits/TodoPage$11$2;->this$0:Lapp/personal/habits/TodoPage$11;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 473
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11$2;->this$0:Lapp/personal/habits/TodoPage$11;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$11;->val$sw:Lapp/personal/habits/SwipeRow;
    new-instance v1, Lapp/personal/habits/TodoPage$11$2$1;
    invoke-direct { v1, p0 }, Lapp/personal/habits/TodoPage$11$2$1;-><init>(Lapp/personal/habits/TodoPage$11$2;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->collapse(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 476
    return-void
.end method
