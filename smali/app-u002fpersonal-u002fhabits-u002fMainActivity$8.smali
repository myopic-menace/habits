.class Lapp/personal/habits/MainActivity$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->buildShell()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$index:I

.method constructor <init>(Lapp/personal/habits/MainActivity;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 418
    iput-object p1, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iput p2, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 420
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget v2, v2, Lapp/personal/habits/MainActivity;->tab:I
    iget v3, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    if-ne v2, v3, :L1
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v2, v2, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-nez v2, :L1
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->reorder:Z
    if-nez v2, :L1
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->settings:Z
    if-nez v2, :L1
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    if-nez v2, :L1
  .line 421
    iget-object v0, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$700(Lapp/personal/habits/MainActivity;)Lapp/personal/habits/PageScroll;
    move-result-object v0
    invoke-virtual { v0, v1, v1 }, Lapp/personal/habits/PageScroll;->smoothScrollTo(II)V
  :L0
  .line 430
    return-void
  :L1
  .line 424
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v2, v2, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-nez v2, :L2
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->reorder:Z
    if-nez v2, :L2
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->settings:Z
    if-nez v2, :L2
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v2, v2, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    if-nez v2, :L2
    move v1, v0
  :L2
  .line 425
    if-eqz v1, :L5
    iget v1, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    iget-object v2, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget v2, v2, Lapp/personal/habits/MainActivity;->tab:I
    if-eq v1, v2, :L5
  .line 426
    iget-object v1, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget v2, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    iget v3, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    iget-object v4, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget v4, v4, Lapp/personal/habits/MainActivity;->tab:I
    if-le v3, v4, :L4
  :L3
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/MainActivity;->access$500(Lapp/personal/habits/MainActivity;II)V
    goto :L0
  :L4
    const/4 v0, -1
    goto :L3
  :L5
  .line 429
    iget-object v0, p0, Lapp/personal/habits/MainActivity$8;->this$0:Lapp/personal/habits/MainActivity;
    iget v1, p0, Lapp/personal/habits/MainActivity$8;->val$index:I
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->openTab(I)V
    goto :L0
.end method
