.class Lapp/personal/habits/SettingsPage$12;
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

.field final synthetic val$m:I

.method constructor <init>(Lapp/personal/habits/SettingsPage;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 178
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$12;->this$0:Lapp/personal/habits/SettingsPage;
    iput p2, p0, Lapp/personal/habits/SettingsPage$12;->val$m:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 180
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$12;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/SettingsPage$12;->val$m:I
    invoke-static { v0, v1 }, Lapp/personal/habits/Actions;->setDayStart(Landroid/content/Context;I)V
  .line 181
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$12;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 182
    return-void
.end method
