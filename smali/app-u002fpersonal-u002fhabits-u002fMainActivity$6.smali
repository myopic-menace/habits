.class Lapp/personal/habits/MainActivity$6;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/PageScroll$Listener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->buildShell()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 369
    iput-object p1, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public swipe(I)Z
  .registers 4
  .prologue
  .line 375
    iget-object v0, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    iget v0, v0, Lapp/personal/habits/MainActivity;->tab:I
    add-int/2addr v0, p1
  .line 376
    if-ltz v0, :L0
    const/4 v1, 4
    if-lt v0, v1, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 378
    return v0
  :L2
  .line 377
    iget-object v1, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0, p1 }, Lapp/personal/habits/MainActivity;->access$500(Lapp/personal/habits/MainActivity;II)V
  .line 378
    const/4 v0, 1
    goto :L1
.end method

.method public swipeAllowed()Z
  .registers 2
  .prologue
  .line 371
    iget-object v0, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v0, v0, Lapp/personal/habits/MainActivity;->reorder:Z
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v0, v0, Lapp/personal/habits/MainActivity;->settings:Z
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity$6;->this$0:Lapp/personal/habits/MainActivity;
    iget-boolean v0, v0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method
