.class Lapp/personal/habits/MindDialogs$5$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$5;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$5;

.method constructor <init>(Lapp/personal/habits/MindDialogs$5;)V
  .registers 2
  .prologue
  .line 186
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$5$1;->this$0:Lapp/personal/habits/MindDialogs$5;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 187
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$5$1;->this$0:Lapp/personal/habits/MindDialogs$5;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$5$1;->this$0:Lapp/personal/habits/MindDialogs$5;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$5;->val$day:Ljava/time/LocalDate;
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->setLowDay(Landroid/content/Context;Ljava/time/LocalDate;Z)V
    return-void
.end method
