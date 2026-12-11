.class Lapp/personal/habits/TodayPage$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodayPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodayPage;->backupWarning(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodayPage;

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/TodayPage;Landroid/content/SharedPreferences;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 130
    iput-object p1, p0, Lapp/personal/habits/TodayPage$1;->this$0:Lapp/personal/habits/TodayPage;
    iput-object p2, p0, Lapp/personal/habits/TodayPage$1;->val$p:Landroid/content/SharedPreferences;
    iput-object p3, p0, Lapp/personal/habits/TodayPage$1;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 132
    iget-object v0, p0, Lapp/personal/habits/TodayPage$1;->val$p:Landroid/content/SharedPreferences;
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupNagHidden"
    iget-object v2, p0, Lapp/personal/habits/TodayPage$1;->val$today:Ljava/time/LocalDate;
    invoke-virtual { v2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 133
    iget-object v0, p0, Lapp/personal/habits/TodayPage$1;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 134
    return-void
.end method
