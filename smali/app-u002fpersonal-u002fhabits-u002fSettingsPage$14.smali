.class Lapp/personal/habits/SettingsPage$14;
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
  .line 204
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$14;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 204
    iget-object v0, p0, Lapp/personal/habits/SettingsPage$14;->this$0:Lapp/personal/habits/SettingsPage;
    sget-object v1, Ljava/time/DayOfWeek;->MONDAY:Ljava/time/DayOfWeek;
    invoke-static { v0, v1 }, Lapp/personal/habits/SettingsPage;->access$100(Lapp/personal/habits/SettingsPage;Ljava/time/DayOfWeek;)V
    return-void
.end method
