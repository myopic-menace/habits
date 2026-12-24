.class Lapp/personal/habits/SettingsPage$8$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$8$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lapp/personal/habits/SettingsPage$8$1;

.method constructor <init>(Lapp/personal/habits/SettingsPage$8$1;)V
  .registers 2
  .prologue
  .line 140
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$8$1$1;->this$2:Lapp/personal/habits/SettingsPage$8$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 141
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$8$1$1;->this$2:Lapp/personal/habits/SettingsPage$8$1;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$8$1;->this$1:Lapp/personal/habits/SettingsPage$8;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$8;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const-string v1, "Started over from today"
    invoke-static { v0, v1 }, Lapp/personal/habits/Picks;->wrote(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
