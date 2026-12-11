.class Lapp/personal/habits/SettingsPage$15;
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
  .line 215
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$15;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 217
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$15;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 218
    invoke-virtual { v1 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/Store$Data;->setVacation(ZLjava/time/LocalDate;)V
  .line 219
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$15;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 220
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$15;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 221
    return-void
  :L1
  .line 218
    const/4 v0, 0
    goto :L0
.end method
