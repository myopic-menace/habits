.class Lapp/personal/habits/TodoPage$16;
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

.field final synthetic val$next:[Ljava/time/LocalDate;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>([Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 525
    iput-object p1, p0, Lapp/personal/habits/TodoPage$16;->val$next:[Ljava/time/LocalDate;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$16;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/TodoPage$16;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 526
    iget-object v0, p0, Lapp/personal/habits/TodoPage$16;->val$next:[Ljava/time/LocalDate;
    const/4 v1, 0
    iget-object v2, p0, Lapp/personal/habits/TodoPage$16;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/TodoPage$16;->val$t:Lapp/personal/habits/Todo;
    iget-object v3, v3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v4
    invoke-static { v2, v3, v4 }, Lapp/personal/habits/Actions;->completeTodo(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v2
    aput-object v2, v0, v1
    return-void
.end method
