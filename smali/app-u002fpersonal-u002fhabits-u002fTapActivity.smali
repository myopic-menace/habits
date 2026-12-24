.class public Lapp/personal/habits/TapActivity;
.super Landroid/app/Activity;
.source "TapActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 12
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method private handle(Landroid/content/Intent;)V
  .registers 10
  .prologue
  .line 25
    if-nez p1, :L1
  :L0
  .line 50
    return-void
  :L1
  .line 26
    const-string v0, "item_id"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 27
    if-eqz v0, :L0
  .line 28
    const-string v1, "kind"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 29
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
  .line 30
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 31
    if-eqz v1, :L2
    const-string v3, "habit"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  :L2
  .line 32
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 33
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 34
    if-eqz v1, :L0
  .line 35
    iget-boolean v3, v1, Lapp/personal/habits/Habit;->journal:Z
    if-nez v3, :L3
    iget-boolean v3, v1, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v3, :L6
    iget v3, v1, Lapp/personal/habits/Habit;->kind:I
    const/4 v4, 2
    if-ne v3, v4, :L6
    iget-wide v4, v1, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v3, v4, v6
    if-nez v3, :L6
  :L3
  .line 36
    new-instance v2, Landroid/content/Intent;
    const-class v0, Lapp/personal/habits/MainActivity;
    invoke-direct { v2, p0, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 37
    iget-boolean v0, v1, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L5
    const-string v0, "journal"
  :L4
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 5120
  .line 38
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 36
    invoke-virtual { p0, v0 }, Lapp/personal/habits/TapActivity;->startActivity(Landroid/content/Intent;)V
    goto :L0
  :L5
  .line 37
    const-string v0, "breathe"
    goto :L4
  :L6
  .line 41
    invoke-static { p0, v0, v2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L0
  .line 42
    invoke-static { p0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 43
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
    goto :L0
  :L7
  .line 46
    invoke-static { p0, v0, v2, p1 }, Lapp/personal/habits/Care;->done(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Landroid/content/Intent;)Ljava/time/LocalDate;
  .line 47
    invoke-static { p0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 48
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .prologue
    const/4 v1, 0
  .line 15
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  :L0
  .line 17
    invoke-virtual { p0 }, Lapp/personal/habits/TapActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-direct { p0, v0 }, Lapp/personal/habits/TapActivity;->handle(Landroid/content/Intent;)V
  :L1
  .line 19
    invoke-virtual { p0 }, Lapp/personal/habits/TapActivity;->finish()V
  .line 20
    invoke-virtual { p0, v1, v1 }, Lapp/personal/habits/TapActivity;->overridePendingTransition(II)V
  .line 22
    return-void
  :L2
  .line 19
    move-exception v0
    invoke-virtual { p0 }, Lapp/personal/habits/TapActivity;->finish()V
  .line 20
    invoke-virtual { p0, v1, v1 }, Lapp/personal/habits/TapActivity;->overridePendingTransition(II)V
  .line 21
    throw v0
.end method
