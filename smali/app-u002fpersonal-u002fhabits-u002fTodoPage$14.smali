.class Lapp/personal/habits/TodoPage$14;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/SwipeRow$Listener;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$busy:[Z

.field final synthetic val$sw:Lapp/personal/habits/SwipeRow;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>([ZLapp/personal/habits/Todo;Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 486
    iput-object p1, p0, Lapp/personal/habits/TodoPage$14;->val$busy:[Z
    iput-object p2, p0, Lapp/personal/habits/TodoPage$14;->val$t:Lapp/personal/habits/Todo;
    iput-object p3, p0, Lapp/personal/habits/TodoPage$14;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/TodoPage$14;->val$sw:Lapp/personal/habits/SwipeRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSwipe(Z)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 488
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14;->val$busy:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L1
  :L0
  .line 500
    return-void
  :L1
  .line 489
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14;->val$busy:[Z
    const/4 v1, 1
    aput-boolean v1, v0, v2
  .line 490
    if-eqz p1, :L2
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14;->val$t:Lapp/personal/habits/Todo;
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v0, :L2
  .line 491
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$14;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    goto :L0
  :L2
  .line 494
    iget-object v0, p0, Lapp/personal/habits/TodoPage$14;->val$sw:Lapp/personal/habits/SwipeRow;
    new-instance v1, Lapp/personal/habits/TodoPage$14$1;
    invoke-direct { v1, p0, p1 }, Lapp/personal/habits/TodoPage$14$1;-><init>(Lapp/personal/habits/TodoPage$14;Z)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->collapse(Landroid/view/View;Ljava/lang/Runnable;)V
    goto :L0
.end method
