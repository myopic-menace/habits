.class Lapp/personal/habits/TodoPage$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->renderChecklist(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/TodoPage;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 273
    iput-object p1, p0, Lapp/personal/habits/TodoPage$6;->this$0:Lapp/personal/habits/TodoPage;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$6;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 274
    iget-object v0, p0, Lapp/personal/habits/TodoPage$6;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/TodoPage$6;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->delete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    return-void
.end method
