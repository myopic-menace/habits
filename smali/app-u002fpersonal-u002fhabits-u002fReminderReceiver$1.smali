.class Lapp/personal/habits/ReminderReceiver$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ReminderReceiver.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/ReminderReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/ReminderReceiver;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$backup:Z

.field final synthetic val$export:Z

.field final synthetic val$pr:Landroid/content/BroadcastReceiver$PendingResult;

.method constructor <init>(Lapp/personal/habits/ReminderReceiver;ZLandroid/content/Context;ZLandroid/content/BroadcastReceiver$PendingResult;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 34
    iput-object p1, p0, Lapp/personal/habits/ReminderReceiver$1;->this$0:Lapp/personal/habits/ReminderReceiver;
    iput-boolean p2, p0, Lapp/personal/habits/ReminderReceiver$1;->val$backup:Z
    iput-object p3, p0, Lapp/personal/habits/ReminderReceiver$1;->val$app:Landroid/content/Context;
    iput-boolean p4, p0, Lapp/personal/habits/ReminderReceiver$1;->val$export:Z
    iput-object p5, p0, Lapp/personal/habits/ReminderReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L2 } :L3
  .registers 3
  :L0
  .prologue
  .line 37
    iget-boolean v0, p0, Lapp/personal/habits/ReminderReceiver$1;->val$backup:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/ReminderReceiver$1;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->backupSync(Landroid/content/Context;)Z
  :L1
  .line 38
    iget-boolean v0, p0, Lapp/personal/habits/ReminderReceiver$1;->val$export:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/ReminderReceiver$1;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->exportSync(Landroid/content/Context;)Z
  :L2
  .line 40
    iget-object v0, p0, Lapp/personal/habits/ReminderReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;
    invoke-virtual { v0 }, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
  .line 42
    return-void
  :L3
  .line 40
    move-exception v0
    iget-object v1, p0, Lapp/personal/habits/ReminderReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;
    invoke-virtual { v1 }, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
  .line 41
    throw v0
.end method
