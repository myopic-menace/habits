.class Lapp/personal/habits/TodoPage$13;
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

.field final synthetic val$sw:Lapp/personal/habits/SwipeRow;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 483
    iput-object p1, p0, Lapp/personal/habits/TodoPage$13;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$13;->val$sw:Lapp/personal/habits/SwipeRow;
    iput-object p3, p0, Lapp/personal/habits/TodoPage$13;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 484
    iget-object v0, p0, Lapp/personal/habits/TodoPage$13;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$13;->val$sw:Lapp/personal/habits/SwipeRow;
    iget-object v2, p0, Lapp/personal/habits/TodoPage$13;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/TodoPage;->menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Todo;)V
    return-void
.end method
