.class Lapp/personal/habits/SettingsPage$8$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$8;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/SettingsPage$8;

.method constructor <init>(Lapp/personal/habits/SettingsPage$8;)V
  .registers 2
  .prologue
  .line 138
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$8$1;->this$1:Lapp/personal/habits/SettingsPage$8;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 140
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$8$1;->this$1:Lapp/personal/habits/SettingsPage$8;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$8;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/SettingsPage$8$1$1;
    invoke-direct { v1, p0 }, Lapp/personal/habits/SettingsPage$8$1$1;-><init>(Lapp/personal/habits/SettingsPage$8$1;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/Obsidian;->startOver(Landroid/content/Context;Ljava/lang/Runnable;)V
  .line 143
    return-void
.end method
