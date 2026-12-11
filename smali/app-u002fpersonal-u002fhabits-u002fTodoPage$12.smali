.class Lapp/personal/habits/TodoPage$12;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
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
  .line 480
    iput-object p1, p0, Lapp/personal/habits/TodoPage$12;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$12;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 481
    iget-object v0, p0, Lapp/personal/habits/TodoPage$12;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$12;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
