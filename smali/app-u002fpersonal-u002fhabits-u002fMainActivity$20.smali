.class Lapp/personal/habits/MainActivity$20;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->renderPage()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 610
    iput-object p1, p0, Lapp/personal/habits/MainActivity$20;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 612
    iget-object v2, p0, Lapp/personal/habits/MainActivity$20;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/MainActivity$20;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "*flagged"
    iget-object v3, p0, Lapp/personal/habits/MainActivity$20;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    move-object v0, v1
  :L1
    invoke-static { v2, v1, v0 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
  .line 614
    return-void
  :L2
  .line 613
    iget-object v0, p0, Lapp/personal/habits/MainActivity$20;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    goto :L1
.end method
