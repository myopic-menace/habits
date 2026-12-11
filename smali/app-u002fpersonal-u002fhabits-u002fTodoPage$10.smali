.class Lapp/personal/habits/TodoPage$10;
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

.field final synthetic val$box:Landroid/widget/ImageView;

.field final synthetic val$count:I

.field final synthetic val$done:[Z

.field final synthetic val$idx:I

.field final synthetic val$list:Lapp/personal/habits/TodoList;

.field final synthetic val$ringRef:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$style:Ljava/lang/Runnable;

.field final synthetic val$subsDone:[I

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;I[Z[ILjava/lang/Runnable;Lapp/personal/habits/TodoList;ILapp/personal/habits/Ring$RingView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 11
  .prologue
  .line 421
    iput-object p1, p0, Lapp/personal/habits/TodoPage$10;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$10;->val$t:Lapp/personal/habits/Todo;
    iput p3, p0, Lapp/personal/habits/TodoPage$10;->val$idx:I
    iput-object p4, p0, Lapp/personal/habits/TodoPage$10;->val$done:[Z
    iput-object p5, p0, Lapp/personal/habits/TodoPage$10;->val$subsDone:[I
    iput-object p6, p0, Lapp/personal/habits/TodoPage$10;->val$style:Ljava/lang/Runnable;
    iput-object p7, p0, Lapp/personal/habits/TodoPage$10;->val$list:Lapp/personal/habits/TodoList;
    iput p8, p0, Lapp/personal/habits/TodoPage$10;->val$count:I
    iput-object p9, p0, Lapp/personal/habits/TodoPage$10;->val$ringRef:Lapp/personal/habits/Ring$RingView;
    iput-object p10, p0, Lapp/personal/habits/TodoPage$10;->val$box:Landroid/widget/ImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 424
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/TodoPage$10;->val$t:Lapp/personal/habits/Todo;
    iget-object v3, v3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    iget v4, p0, Lapp/personal/habits/TodoPage$10;->val$idx:I
    invoke-static { v0, v3, v4 }, Lapp/personal/habits/Actions;->toggleSub(Landroid/content/Context;Ljava/lang/String;I)V
  .line 425
    iget-object v3, p0, Lapp/personal/habits/TodoPage$10;->val$done:[Z
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$done:[Z
    aget-boolean v0, v0, v2
    if-nez v0, :L3
    move v0, v1
  :L0
    aput-boolean v0, v3, v2
  .line 426
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$subsDone:[I
    aget v3, v0, v2
    iget-object v4, p0, Lapp/personal/habits/TodoPage$10;->val$done:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L4
  :L1
    add-int/2addr v1, v3
    aput v1, v0, v2
  .line 427
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$style:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 428
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$t:Lapp/personal/habits/Todo;
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->quest:Z
    if-nez v0, :L2
  .line 429
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$list:Lapp/personal/habits/TodoList;
    iget v0, v0, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v0
  .line 430
    iget-object v1, p0, Lapp/personal/habits/TodoPage$10;->val$subsDone:[I
    aget v1, v1, v2
    int-to-float v1, v1
    iget v2, p0, Lapp/personal/habits/TodoPage$10;->val$count:I
    int-to-float v2, v2
    div-float/2addr v1, v2
    iput v1, v0, Lapp/personal/habits/Ring$Look;->progress:F
  .line 431
    iget-object v1, p0, Lapp/personal/habits/TodoPage$10;->val$ringRef:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Ring$RingView;->animateTo(Lapp/personal/habits/Ring$Look;)V
  :L2
  .line 433
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$box:Landroid/widget/ImageView;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->performHapticFeedback(I)Z
  .line 434
    iget-object v0, p0, Lapp/personal/habits/TodoPage$10;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 435
    return-void
  :L3
    move v0, v2
  .line 425
    goto :L0
  :L4
  .line 426
    const/4 v1, -1
    goto :L1
.end method
