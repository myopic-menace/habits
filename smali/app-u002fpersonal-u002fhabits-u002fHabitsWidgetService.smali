.class public Lapp/personal/habits/HabitsWidgetService;
.super Landroid/widget/RemoteViewsService;
.source "HabitsWidgetService.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/HabitsWidgetService$Factory;
  }
.end annotation

.field final static EXTRA_MODE:Ljava/lang/String; = "mode"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 11
    invoke-direct { p0 }, Landroid/widget/RemoteViewsService;-><init>()V
    return-void
.end method

.method static extra(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
  .registers 9
  .prologue
    const-wide/16 v4, 0
  .line 31
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L1
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "write"
  :L0
  .line 42
    return-object v0
  :L1
  .line 32
    iget-wide v0, p0, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v0, v0, v4
    if-lez v0, :L4
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "timing "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->timerStart:J
    invoke-static { v2, v3 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { v2, v3 }, Lapp/personal/habits/Habit;->minutes(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 39
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v1
  .line 40
    if-lez v1, :L3
    iget-wide v2, p0, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v2, v2, v4
    if-nez v2, :L3
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L11
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "d"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 41
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v1
    if-eqz v1, :L0
    const-string v0, "skipped"
    goto :L0
  :L4
  .line 33
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L6
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L5
    const-string v0, "slipped"
    goto :L2
  :L5
    const-string v0, ""
    goto :L2
  :L6
  .line 34
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " wk"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L7
  .line 35
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 3
    if-ne v0, v1, :L8
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L8
  .line 36
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L9
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { v2, v3 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L9
  .line 37
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v0
    const-wide/high16 v2, 16368
    cmpl-double v0, v0, v2
    if-lez v0, :L10
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L10
  .line 38
    const-string v0, ""
    goto/16 :L2
  :L11
  .line 40
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " \u00b7 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "d"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L3
.end method

.method static todays(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Habit;",
      ">;"
    }
  .end annotation
  .registers 10
  .prologue
  .line 22
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 23
    const/4 v0, 4
    new-array v3, v0, [I
    fill-array-data v3, :L4
  .line 24
    array-length v4, v3
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v4, :L3
    aget v5, v3, v1
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget v7, v0, Lapp/personal/habits/Habit;->tod:I
    if-ne v7, v5, :L1
    invoke-static { p0, v0, p1 }, Lapp/personal/habits/Widgets;->showInWidget(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
    move-result v7
    if-eqz v7, :L1
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 25
    return-object v2
  .line 23
  :L4
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
  .registers 5
  .prologue
  .line 16
    const-string v0, "mode"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 17
    new-instance v1, Lapp/personal/habits/HabitsWidgetService$Factory;
    invoke-virtual { p0 }, Lapp/personal/habits/HabitsWidgetService;->getApplicationContext()Landroid/content/Context;
    move-result-object v2
    if-nez v0, :L0
    const-string v0, "list"
  :L0
    invoke-direct { v1, v2, v0 }, Lapp/personal/habits/HabitsWidgetService$Factory;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    return-object v1
.end method
