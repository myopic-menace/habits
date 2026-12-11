.class Lapp/personal/habits/SettingsPage$7$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$7;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/SettingsPage$7;

.method constructor <init>(Lapp/personal/habits/SettingsPage$7;)V
  .registers 2
  .prologue
  .line 127
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$7$1;->this$1:Lapp/personal/habits/SettingsPage$7;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 129
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$7$1;->this$1:Lapp/personal/habits/SettingsPage$7;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$7;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$7$1;->this$1:Lapp/personal/habits/SettingsPage$7;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$7;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L1
    const-string v0, "Journal file updated"
  :L0
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 130
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$7$1;->this$1:Lapp/personal/habits/SettingsPage$7;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$7;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 131
    return-void
  :L1
  .line 129
    const-string v0, "Couldn't write the file"
    goto :L0
.end method
