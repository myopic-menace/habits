.class Lapp/personal/habits/TodoPage$11;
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

.field final synthetic val$busy:[Z

.field final synthetic val$list:Lapp/personal/habits/TodoList;

.field final synthetic val$ring:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$sw:Lapp/personal/habits/SwipeRow;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/Todo;[ZLapp/personal/habits/Ring$RingView;Lapp/personal/habits/TodoList;Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 448
    iput-object p1, p0, Lapp/personal/habits/TodoPage$11;->val$t:Lapp/personal/habits/Todo;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$11;->val$busy:[Z
    iput-object p3, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/TodoPage$11;->val$list:Lapp/personal/habits/TodoList;
    iput-object p5, p0, Lapp/personal/habits/TodoPage$11;->val$today:Ljava/time/LocalDate;
    iput-object p6, p0, Lapp/personal/habits/TodoPage$11;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p7, p0, Lapp/personal/habits/TodoPage$11;->val$sw:Lapp/personal/habits/SwipeRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .prologue
    const-wide/16 v6, 260
    const/16 v2, 16
    const/high16 v4, 16256
    const/4 v3, 1
    const/4 v1, 0
  .line 450
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$t:Lapp/personal/habits/Todo;
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v0, :L2
  .line 452
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$busy:[Z
    aget-boolean v0, v0, v1
    if-eqz v0, :L1
  :L0
  .line 478
    return-void
  :L1
  .line 453
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$busy:[Z
    aput-boolean v3, v0, v1
  .line 454
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0, v2 }, Lapp/personal/habits/Ring$RingView;->performHapticFeedback(I)Z
  .line 455
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$11;->val$list:Lapp/personal/habits/TodoList;
    iget-object v2, p0, Lapp/personal/habits/TodoPage$11;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/TodoPage;->questLook(Lapp/personal/habits/Todo;Lapp/personal/habits/TodoList;Ljava/time/LocalDate;)Lapp/personal/habits/Ring$Look;
    move-result-object v0
  .line 456
    iput-boolean v3, v0, Lapp/personal/habits/Ring$Look;->done:Z
  .line 457
    iput v4, v0, Lapp/personal/habits/Ring$Look;->progress:F
  .line 458
    iget-object v1, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Ring$RingView;->animateTo(Lapp/personal/habits/Ring$Look;)V
  .line 459
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    new-instance v1, Lapp/personal/habits/TodoPage$11$1;
    invoke-direct { v1, p0 }, Lapp/personal/habits/TodoPage$11$1;-><init>(Lapp/personal/habits/TodoPage$11;)V
    invoke-virtual { v0, v1, v6, v7 }, Lapp/personal/habits/Ring$RingView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L2
  .line 464
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$busy:[Z
    aget-boolean v0, v0, v1
    if-nez v0, :L0
  .line 465
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$busy:[Z
    aput-boolean v3, v0, v1
  .line 466
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0, v2 }, Lapp/personal/habits/Ring$RingView;->performHapticFeedback(I)Z
  .line 467
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$list:Lapp/personal/habits/TodoList;
    iget v0, v0, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v0
  .line 468
    iput v4, v0, Lapp/personal/habits/Ring$Look;->progress:F
  .line 469
    iput-boolean v3, v0, Lapp/personal/habits/Ring$Look;->done:Z
  .line 470
    iget-object v1, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Ring$RingView;->animateTo(Lapp/personal/habits/Ring$Look;)V
  .line 471
    iget-object v0, p0, Lapp/personal/habits/TodoPage$11;->val$ring:Lapp/personal/habits/Ring$RingView;
    new-instance v1, Lapp/personal/habits/TodoPage$11$2;
    invoke-direct { v1, p0 }, Lapp/personal/habits/TodoPage$11$2;-><init>(Lapp/personal/habits/TodoPage$11;)V
    invoke-virtual { v0, v1, v6, v7 }, Lapp/personal/habits/Ring$RingView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
