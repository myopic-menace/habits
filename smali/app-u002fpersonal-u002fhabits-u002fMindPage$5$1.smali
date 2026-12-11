.class Lapp/personal/habits/MindPage$5$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage$5;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/MindPage$5;

.method constructor <init>(Lapp/personal/habits/MindPage$5;)V
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lapp/personal/habits/MindPage$5$1;->this$1:Lapp/personal/habits/MindPage$5;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 50
    iget-object v0, p0, Lapp/personal/habits/MindPage$5$1;->this$1:Lapp/personal/habits/MindPage$5;
    iget-object v0, v0, Lapp/personal/habits/MindPage$5;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    iget-object v0, p0, Lapp/personal/habits/MindPage$5$1;->this$1:Lapp/personal/habits/MindPage$5;
    iget-object v2, v0, Lapp/personal/habits/MindPage$5;->val$today:Ljava/time/LocalDate;
    iget-object v0, p0, Lapp/personal/habits/MindPage$5$1;->this$1:Lapp/personal/habits/MindPage$5;
    iget-boolean v0, v0, Lapp/personal/habits/MindPage$5;->val$low:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Actions;->setLowDay(Landroid/content/Context;Ljava/time/LocalDate;Z)V
    return-void
  :L1
    const/4 v0, 0
    goto :L0
.end method
