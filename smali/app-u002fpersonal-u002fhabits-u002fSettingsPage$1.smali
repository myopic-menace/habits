.class Lapp/personal/habits/SettingsPage$1;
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

.field final synthetic val$key:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/SettingsPage;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 45
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    iput-object p2, p0, Lapp/personal/habits/SettingsPage$1;->val$key:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 47
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 48
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$1;->val$key:Ljava/lang/String;
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 55
    return-void
  :L1
  .line 49
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$1;->val$key:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  .line 50
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v1 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 51
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 52
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 53
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Shortcuts;->update(Landroid/content/Context;)V
  .line 54
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$1;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->recreate()V
    goto :L0
.end method
