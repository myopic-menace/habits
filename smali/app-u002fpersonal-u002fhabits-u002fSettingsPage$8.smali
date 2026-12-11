.class Lapp/personal/habits/SettingsPage$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SettingsPage;

.method constructor <init>(Lapp/personal/habits/SettingsPage;)V
  .registers 2
  .prologue
  .line 135
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$8;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 137
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$8;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const-string v1, "Start the file over?"
    const-string v2, "Empties Habits Journal.md and starts it again from today. Nothing in the app is deleted."
    const-string v3, "Start over"
    new-instance v4, Lapp/personal/habits/SettingsPage$8$1;
    invoke-direct { v4, p0 }, Lapp/personal/habits/SettingsPage$8$1;-><init>(Lapp/personal/habits/SettingsPage$8;)V
    invoke-virtual { v0, v1, v2, v3, v4 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 145
    return-void
.end method
