.class Lapp/personal/habits/HabitsPage$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitsPage;->confirmDelete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 342
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$9;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 344
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 345
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$9;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 346
    if-eqz v1, :L1
  .line 347
    iget-wide v2, v1, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-lez v2, :L0
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v3, 0
    invoke-static { v2, v1, v3 }, Lapp/personal/habits/Scheduler;->timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
  :L0
  .line 348
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  :L1
  .line 350
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 351
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$9;->val$h:Lapp/personal/habits/Habit;
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$9;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v1, 0
    iput-object v1, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  :L2
  .line 352
    return-void
.end method
