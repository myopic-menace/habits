.class Lapp/personal/habits/SettingsPage$21$1;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage$21;->onDateSet(Landroid/widget/DatePicker;III)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/SettingsPage$21;

.field final synthetic val$from:Ljava/time/LocalDate;

.field final synthetic val$weekend:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/SettingsPage$21;Ljava/time/LocalDate;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 294
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$21$1;->this$1:Lapp/personal/habits/SettingsPage$21;
    iput-object p2, p0, Lapp/personal/habits/SettingsPage$21$1;->val$from:Ljava/time/LocalDate;
    iput-object p3, p0, Lapp/personal/habits/SettingsPage$21$1;->val$weekend:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 7
  .prologue
  .line 296
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$21$1;->this$1:Lapp/personal/habits/SettingsPage$21;
    iget-object v1, v0, Lapp/personal/habits/SettingsPage$21;->val$list:Ljava/util/List;
    const/4 v0, 2
    new-array v2, v0, [Ljava/time/LocalDate;
    const/4 v0, 0
    iget-object v3, p0, Lapp/personal/habits/SettingsPage$21$1;->val$from:Ljava/time/LocalDate;
    aput-object v3, v2, v0
    const/4 v3, 1
    if-nez p2, :L1
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$21$1;->val$from:Ljava/time/LocalDate;
  :L0
    aput-object v0, v2, v3
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 297
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$21$1;->this$1:Lapp/personal/habits/SettingsPage$21;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$21;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$21$1;->this$1:Lapp/personal/habits/SettingsPage$21;
    iget-object v1, v1, Lapp/personal/habits/SettingsPage$21;->val$list:Ljava/util/List;
    invoke-static { v0, v1 }, Lapp/personal/habits/Actions;->setDrills(Landroid/content/Context;Ljava/util/List;)V
  .line 298
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$21$1;->this$1:Lapp/personal/habits/SettingsPage$21;
    iget-object v0, v0, Lapp/personal/habits/SettingsPage$21;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v0 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 299
    return-void
  :L1
  .line 296
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$21$1;->val$weekend:Ljava/time/LocalDate;
    goto :L0
.end method
