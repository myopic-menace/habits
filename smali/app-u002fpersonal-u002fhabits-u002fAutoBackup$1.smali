.class Lapp/personal/habits/AutoBackup$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "AutoBackup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/AutoBackup;->runNow(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$done:Ljava/lang/Runnable;

.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 102
    iput-object p1, p0, Lapp/personal/habits/AutoBackup$1;->val$app:Landroid/content/Context;
    iput-object p2, p0, Lapp/personal/habits/AutoBackup$1;->val$done:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v1, 0
  :L0
  .line 105
    iget-object v0, p0, Lapp/personal/habits/AutoBackup$1;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->backupSync(Landroid/content/Context;)Z
  :L1
  .line 107
    invoke-static { v1 }, Lapp/personal/habits/AutoBackup;->access$002(Z)Z
  .line 108
    iget-object v0, p0, Lapp/personal/habits/AutoBackup$1;->val$done:Ljava/lang/Runnable;
    if-eqz v0, :L2
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iget-object v1, p0, Lapp/personal/habits/AutoBackup$1;->val$done:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L2
  .line 110
    return-void
  :L3
  .line 107
    move-exception v0
    invoke-static { v1 }, Lapp/personal/habits/AutoBackup;->access$002(Z)Z
  .line 108
    iget-object v1, p0, Lapp/personal/habits/AutoBackup$1;->val$done:Ljava/lang/Runnable;
    if-eqz v1, :L4
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iget-object v2, p0, Lapp/personal/habits/AutoBackup$1;->val$done:Ljava/lang/Runnable;
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L4
  .line 109
    throw v0
.end method
