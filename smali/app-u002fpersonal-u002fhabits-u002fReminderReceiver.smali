.class public Lapp/personal/habits/ReminderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ReminderReceiver.java"

.field final static ACTION_HABIT_DONE:Ljava/lang/String; = "app.personal.habits.N_HABIT_DONE"

.field final static ACTION_TIMER_STOP:Ljava/lang/String; = "app.personal.habits.N_TIMER_STOP"

.field final static ACTION_TODO_DONE:Ljava/lang/String; = "app.personal.habits.N_TODO_DONE"

.field final static ACTION_TODO_SNOOZE:Ljava/lang/String; = "app.personal.habits.N_TODO_SNOOZE"

.field final static ACTION_TODO_TOMORROW:Ljava/lang/String; = "app.personal.habits.N_TODO_TOMORROW"

.field final static EXTRA_ID:Ljava/lang/String; = "item_id"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 15
  .prologue
    const-wide/32 v10, 3600000
    const/4 v3, 2
    const/4 v1, 0
    const/4 v4, 1
  .line 20
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v5
  .line 21
    if-nez v5, :L1
  :L0
  .line 93
    return-void
  :L1
  .line 22
    const-string v0, "item_id"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
  .line 23
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 24
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 25
    const/4 v2, -1
    invoke-virtual { v5 }, Ljava/lang/String;->hashCode()I
    move-result v8
    sparse-switch v8, :L29
  :L2
    packed-switch v2, :L30
  .line 86
    invoke-static { p1 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 87
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L28
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-wide v2, v0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v2, v2, v6
    if-lez v2, :L3
    invoke-static { p1, v0, v4 }, Lapp/personal/habits/Scheduler;->timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
    goto :L3
  :L4
  .line 25
    const-string v8, "app.personal.habits.ALARM"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    move v2, v1
    goto :L2
  :L5
    const-string v8, "app.personal.habits.N_HABIT_DONE"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    move v2, v4
    goto :L2
  :L6
    const-string v8, "app.personal.habits.FOCUS_ALARM"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    move v2, v3
    goto :L2
  :L7
    const-string v8, "app.personal.habits.N_FOCUS_SKIP"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v2, 3
    goto :L2
  :L8
    const-string v8, "app.personal.habits.N_FOCUS_STOP"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v2, 4
    goto :L2
  :L9
    const-string v8, "app.personal.habits.N_TIMER_STOP"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v2, 5
    goto :L2
  :L10
    const-string v8, "app.personal.habits.N_TODO_DONE"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v2, 6
    goto :L2
  :L11
    const-string v8, "app.personal.habits.N_TODO_SNOOZE"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v2, 7
    goto :L2
  :L12
    const-string v8, "app.personal.habits.N_TODO_TOMORROW"
    invoke-virtual { v5, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    const/16 v2, 8
    goto :L2
  :L13
  .line 27
    invoke-static { p1 }, Lapp/personal/habits/Scheduler;->onAlarm(Landroid/content/Context;)V
  .line 28
    invoke-static { p1 }, Lapp/personal/habits/AutoBackup;->due(Landroid/content/Context;)Z
    move-result v2
  .line 29
    invoke-static { p1 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L16
  .line 30
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    invoke-static { p1 }, Lapp/personal/habits/Obsidian;->lastExport(Landroid/content/Context;)J
    move-result-wide v8
    sub-long/2addr v6, v8
    cmp-long v0, v6, v10
    if-lez v0, :L16
  :L14
  .line 31
    if-nez v2, :L15
    if-eqz v4, :L0
  :L15
  .line 32
    invoke-virtual { p0 }, Lapp/personal/habits/ReminderReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;
    move-result-object v5
  .line 33
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v3
  .line 34
    new-instance v6, Ljava/lang/Thread;
    new-instance v0, Lapp/personal/habits/ReminderReceiver$1;
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/ReminderReceiver$1;-><init>(Lapp/personal/habits/ReminderReceiver;ZLandroid/content/Context;ZLandroid/content/BroadcastReceiver$PendingResult;)V
    const-string v1, "auto-backup"
    invoke-direct { v6, v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
  .line 43
    invoke-virtual { v6 }, Ljava/lang/Thread;->start()V
    goto/16 :L0
  :L16
    move v4, v1
  .line 30
    goto :L14
  :L17
  .line 47
    if-eqz v6, :L0
  .line 48
    invoke-static { p1 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 49
    invoke-virtual { v1, v6 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 50
    if-eqz v1, :L19
    iget v2, v1, Lapp/personal/habits/Habit;->kind:I
    if-eq v2, v3, :L18
    invoke-virtual { v1, v7 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L18
    iget v1, v1, Lapp/personal/habits/Habit;->kind:I
    if-ne v1, v4, :L19
  :L18
  .line 51
    invoke-static { p1, v6, v7 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
  :L19
  .line 52
    invoke-static { v6 }, Lapp/personal/habits/Scheduler;->habitNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->cancel(I)V
  :L20
  .line 91
    invoke-static { p1 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 92
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
    goto/16 :L0
  :L21
  .line 56
    invoke-static { p1 }, Lapp/personal/habits/Focus;->onAlarm(Landroid/content/Context;)V
  .line 57
    invoke-static { p1 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V
    goto/16 :L0
  :L22
  .line 60
    invoke-static { p1 }, Lapp/personal/habits/Focus;->skip(Landroid/content/Context;)V
    goto/16 :L0
  :L23
  .line 63
    invoke-static { p1 }, Lapp/personal/habits/Focus;->stop(Landroid/content/Context;)V
    goto/16 :L0
  :L24
  .line 66
    if-eqz v6, :L0
  .line 67
    invoke-static { p1, v6 }, Lapp/personal/habits/Actions;->stopTimer(Landroid/content/Context;Ljava/lang/String;)V
    goto :L20
  :L25
  .line 70
    if-eqz v6, :L0
  .line 71
    invoke-static { p1, v6, v7, p2 }, Lapp/personal/habits/Care;->done(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Landroid/content/Intent;)Ljava/time/LocalDate;
  .line 72
    invoke-static { v6 }, Lapp/personal/habits/Scheduler;->todoNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->cancel(I)V
    goto :L20
  :L26
  .line 75
    if-eqz v6, :L0
  .line 76
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    add-long/2addr v2, v10
    invoke-static { p1, v6, v2, v3, p2 }, Lapp/personal/habits/Care;->snooze(Landroid/content/Context;Ljava/lang/String;JLandroid/content/Intent;)V
  .line 77
    invoke-static { v6 }, Lapp/personal/habits/Scheduler;->todoNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->cancel(I)V
    goto :L20
  :L27
  .line 80
    if-eqz v6, :L0
  .line 81
    const-wide/16 v2, 1
    invoke-virtual { v7, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { p1, v6, v1, p2 }, Lapp/personal/habits/Care;->move(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Landroid/content/Intent;)V
  .line 82
    invoke-static { v6 }, Lapp/personal/habits/Scheduler;->todoNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->cancel(I)V
    goto :L20
  :L28
  .line 88
    invoke-static { p1 }, Lapp/personal/habits/Focus;->restore(Landroid/content/Context;)V
    invoke-static { p1 }, Lapp/personal/habits/Scheduler;->onAlarm(Landroid/content/Context;)V
    goto :L20
  .line 25
  :L29
  .sparse-switch
    -1919690212 -> :L6
    -1869456340 -> :L5
    -1606059553 -> :L12
    -1573061824 -> :L11
    -1531221691 -> :L7
    -1531212856 -> :L8
    -1351802020 -> :L10
    -534474269 -> :L4
    1171805563 -> :L9
  .end sparse-switch
  :L30
  .packed-switch 0
    :L13
    :L17
    :L21
    :L22
    :L23
    :L24
    :L25
    :L26
    :L27
  .end packed-switch
.end method
