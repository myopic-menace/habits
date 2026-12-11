.class Lapp/personal/habits/TodoPage$15;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 519
    iput-object p1, p0, Lapp/personal/habits/TodoPage$15;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$15;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 520
    iget-object v0, p0, Lapp/personal/habits/TodoPage$15;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$15;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->completeTodo(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/time/LocalDate;
    return-void
.end method
