.class Lapp/personal/habits/TodoPage$18$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage$18;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage$18;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/TodoPage$18;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 567
    iput-object p1, p0, Lapp/personal/habits/TodoPage$18$2;->this$0:Lapp/personal/habits/TodoPage$18;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$18$2;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 568
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18$2;->this$0:Lapp/personal/habits/TodoPage$18;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18$2;->this$0:Lapp/personal/habits/TodoPage$18;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/TodoPage$18$2;->val$today:Ljava/time/LocalDate;
    const-wide/16 v4, 1
    invoke-virtual { v2, v4, v5 }, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->moveTodo(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
    return-void
.end method
