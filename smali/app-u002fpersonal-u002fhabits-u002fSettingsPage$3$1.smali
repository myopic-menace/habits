.class Lapp/personal/habits/SettingsPage$3$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/SettingsPage$3;

.method constructor <init>(Lapp/personal/habits/SettingsPage$3;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$3$1;->this$1:Lapp/personal/habits/SettingsPage$3;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 88
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$3$1;->this$1:Lapp/personal/habits/SettingsPage$3;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$3;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$3$1;->this$1:Lapp/personal/habits/SettingsPage$3;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$3;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L1
    const-string v0, "Backed up"
  :L0
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 89
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$3$1;->this$1:Lapp/personal/habits/SettingsPage$3;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$3;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 90
    return-void
  :L1
  .line 88
    const-string v0, "Backup failed"
    goto :L0
.end method
