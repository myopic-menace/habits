.class Lapp/personal/habits/TodayPage$2;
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

.method constructor <init>(Lapp/personal/habits/TodayPage;)V
  .registers 2
  .prologue
  .line 137
    iput-object p1, p0, Lapp/personal/habits/TodayPage$2;->this$0:Lapp/personal/habits/TodayPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 139
    iget-object v0, p0, Lapp/personal/habits/TodayPage$2;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/TodayPage$2;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const/16 v1, 13
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->onMenu(I)V
  :L0
  .line 141
    return-void
  :L1
  .line 140
    iget-object v0, p0, Lapp/personal/habits/TodayPage$2;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const/16 v1, 11
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->onMenu(I)V
    goto :L0
.end method
