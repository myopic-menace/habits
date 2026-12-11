.class Lapp/personal/habits/SettingsPage$19;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage;->drills(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SettingsPage;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$r:[Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;[Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 264
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$19;->this$0:Lapp/personal/habits/SettingsPage;
    iput-object p2, p0, Lapp/personal/habits/SettingsPage$19;->val$list:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/SettingsPage$19;->val$r:[Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 266
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$19;->val$list:Ljava/util/List;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$19;->val$r:[Ljava/time/LocalDate;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 267
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$19;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$19;->val$list:Ljava/util/List;
    invoke-static { v0, v1 }, Lapp/personal/habits/Actions;->setDrills(Landroid/content/Context;Ljava/util/List;)V
  .line 268
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$19;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 269
    return-void
.end method
