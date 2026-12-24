.class Lapp/personal/habits/SettingsPage$9$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$9;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/SettingsPage$9;

.method constructor <init>(Lapp/personal/habits/SettingsPage$9;)V
  .registers 2
  .prologue
  .line 149
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$9$1;->this$1:Lapp/personal/habits/SettingsPage$9;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 151
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$9$1;->this$1:Lapp/personal/habits/SettingsPage$9;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$9;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const-string v1, "Rebuilt from everything in the app"
    invoke-static { v0, v1 }, Lapp/personal/habits/Picks;->wrote(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
  .line 152
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$9$1;->this$1:Lapp/personal/habits/SettingsPage$9;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$9;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 153
    return-void
.end method
