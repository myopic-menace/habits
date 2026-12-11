.class Lapp/personal/habits/SettingsPage$20;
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

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 279
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$20;->this$0:Lapp/personal/habits/SettingsPage;
    iput-object p2, p0, Lapp/personal/habits/SettingsPage$20;->val$list:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/SettingsPage$20;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 280
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$20;->this$0:Lapp/personal/habits/SettingsPage;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage$20;->val$list:Ljava/util/List;
    iget-object v2, p0, Lapp/personal/habits/SettingsPage$20;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/SettingsPage;->access$200(Lapp/personal/habits/SettingsPage;Ljava/util/List;Ljava/time/LocalDate;)V
    return-void
.end method
