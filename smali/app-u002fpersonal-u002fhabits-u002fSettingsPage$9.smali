.class Lapp/personal/habits/SettingsPage$9;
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
  .line 147
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$9;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 149
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$9;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/SettingsPage$9$1;
    invoke-direct { v1, p0 }, Lapp/personal/habits/SettingsPage$9$1;-><init>(Lapp/personal/habits/SettingsPage$9;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/Obsidian;->allHistory(Landroid/content/Context;Ljava/lang/Runnable;)V
  .line 155
    return-void
.end method
