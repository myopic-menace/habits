.class Lapp/personal/habits/TodoPage$18$5;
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

.method constructor <init>(Lapp/personal/habits/TodoPage$18;)V
  .registers 2
  .prologue
  .line 591
    iput-object p1, p0, Lapp/personal/habits/TodoPage$18$5;->this$0:Lapp/personal/habits/TodoPage$18;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 592
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18$5;->this$0:Lapp/personal/habits/TodoPage$18;
    iget-object v0, v0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18$5;->this$0:Lapp/personal/habits/TodoPage$18;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/Actions;->toggleFlag(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
