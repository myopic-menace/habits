.class Lapp/personal/habits/TodayPage$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodayPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodayPage;->reviewTeaser(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodayPage;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/TodayPage;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 165
    iput-object p1, p0, Lapp/personal/habits/TodayPage$3;->this$0:Lapp/personal/habits/TodayPage;
    iput-object p2, p0, Lapp/personal/habits/TodayPage$3;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 167
    iget-object v0, p0, Lapp/personal/habits/TodayPage$3;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "reviewSeen"
    iget-object v2, p0, Lapp/personal/habits/TodayPage$3;->val$today:Ljava/time/LocalDate;
    invoke-virtual { v2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 168
    iget-object v0, p0, Lapp/personal/habits/TodayPage$3;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->openTab(I)V
  .line 169
    return-void
.end method
