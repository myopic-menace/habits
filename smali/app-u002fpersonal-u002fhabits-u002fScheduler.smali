.class final Lapp/personal/habits/Scheduler;
.super Ljava/lang/Object;
.source "Scheduler.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Scheduler$HabitEvent;
  }
.end annotation

.field final static ACTION_ALARM:Ljava/lang/String; = "app.personal.habits.ALARM"

.field final static CHANNEL:Ljava/lang/String; = "reminders"

.field private final static MAX_CATCH_UP:J = 21600000L

.field private final static MAX_NAGS:I = 16

.field final static TIMER_CHANNEL:Ljava/lang/String; = "timers"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
  .registers 6
  .prologue
  .line 260
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/ReminderReceiver;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { v0, p1 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "item_id"
    invoke-virtual { v0, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 261
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/high16 v2, 3072
    invoke-static { p0, v1, v0, v2 }, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

.method private static at(Ljava/time/LocalDate;I)J
  .registers 4
  .prologue
  .line 40
    invoke-static { p1 }, Lapp/personal/habits/Scheduler;->lm(I)I
    move-result v0
    invoke-static { p0, v0 }, Lapp/personal/habits/Scheduler;->atRaw(Ljava/time/LocalDate;I)J
    move-result-wide v0
    return-wide v0
.end method

.method private static atRaw(Ljava/time/LocalDate;I)J
  .registers 6
  .prologue
  .line 44
    invoke-static { }, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->atStartOfDay(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;
    move-result-object v0
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Ljava/time/ZonedDateTime;->plusMinutes(J)Ljava/time/ZonedDateTime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/Instant;->toEpochMilli()J
    move-result-wide v0
    return-wide v0
.end method

.method static button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
  .registers 5
  .prologue
  .line 273
    new-instance v0, Landroid/app/Notification$Action$Builder;
    const v1, 2130837508
    invoke-static { p0, v1 }, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;
    move-result-object v1
    invoke-direct { v0, v1, p1, p2 }, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V
    invoke-virtual { v0 }, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;
    move-result-object v0
    return-object v0
.end method

.method static ensureChannel(Landroid/content/Context;)V
  .registers 6
  .prologue
  .line 54
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 55
    const-string v1, "reminders"
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;
    move-result-object v1
    if-nez v1, :L0
  .line 56
    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "reminders"
    const-string v3, "Reminders"
    const/4 v4, 4
    invoke-direct { v1, v2, v3, v4 }, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
  .line 57
    const-string v2, "Habit and to-do reminders"
    invoke-virtual { v1, v2 }, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V
  .line 58
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
  :L0
  .line 60
    const-string v1, "timers"
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;
    move-result-object v1
    if-nez v1, :L1
  .line 61
    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "timers"
    const-string v3, "Running timers"
    const/4 v4, 2
    invoke-direct { v1, v2, v3, v4 }, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
  .line 62
    const-string v2, "Shows while a habit timer is running"
    invoke-virtual { v1, v2 }, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V
  .line 63
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
  :L1
  .line 65
    return-void
.end method

.method private static habitEvents(Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Habit;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Scheduler$HabitEvent;",
      ">;"
    }
  .end annotation
  .registers 12
  .prologue
  .line 80
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 81
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
    move-object v0, v2
  :L1
  .line 97
    return-object v0
  :L2
  .line 82
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 83
    iget-object v0, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-static { v0 }, Lapp/personal/habits/Scheduler;->lm(I)I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { v4, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L4
  .line 84
    invoke-static { v4 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 85
    const/4 v0, 0
    move v1, v0
  :L5
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L11
  .line 86
    invoke-interface { v4, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v5
  .line 87
    new-instance v0, Lapp/personal/habits/Scheduler$HabitEvent;
    invoke-static { p1, v5 }, Lapp/personal/habits/Scheduler;->atRaw(Ljava/time/LocalDate;I)J
    move-result-wide v6
    invoke-direct { v0, v6, v7, v1 }, Lapp/personal/habits/Scheduler$HabitEvent;-><init>(JI)V
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 88
    iget v0, p0, Lapp/personal/habits/Habit;->nag:I
    if-lez v0, :L8
  .line 89
    add-int/lit8 v0, v1, 1
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v0, v3, :L9
    add-int/lit8 v0, v1, 1
    invoke-interface { v4, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L6
  .line 90
    const/4 v3, 1
  :L7
    const/16 v6, 16
    if-gt v3, v6, :L8
  .line 91
    iget v6, p0, Lapp/personal/habits/Habit;->nag:I
    mul-int/2addr v6, v3
    add-int/2addr v6, v5
  .line 92
    if-lt v6, v0, :L10
  :L8
  .line 85
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L5
  :L9
  .line 89
    sget v0, Lapp/personal/habits/Clock;->dayStart:I
    add-int/lit16 v0, v0, 1440
    goto :L6
  :L10
  .line 93
    new-instance v7, Lapp/personal/habits/Scheduler$HabitEvent;
    invoke-static { p1, v6 }, Lapp/personal/habits/Scheduler;->atRaw(Ljava/time/LocalDate;I)J
    move-result-wide v8
    invoke-direct { v7, v8, v9, v1 }, Lapp/personal/habits/Scheduler$HabitEvent;-><init>(JI)V
    invoke-interface { v2, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 90
    add-int/lit8 v3, v3, 1
    goto :L7
  :L11
    move-object v0, v2
  .line 97
    goto/16 :L1
.end method

.method static habitNotifId(Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 248
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "h"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    return v0
.end method

.method private static lm(I)I
  .registers 2
  .prologue
  .line 35
    sget v0, Lapp/personal/habits/Clock;->dayStart:I
    if-ge p0, v0, :L0
    add-int/lit16 p0, p0, 1440
  :L0
    return p0
.end method

.method static onAlarm(Landroid/content/Context;)V
  .registers 21
  .prologue
  .line 176
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Actions;->daily(Landroid/content/Context;)V
  .line 177
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v8
  .line 178
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 179
    const-string v4, "lastCheck"
    invoke-interface { v8, v4, v2, v3 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v4
  .line 180
    const-wide/32 v6, 21600000
    sub-long v6, v2, v6
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v10
  .line 181
    const-wide/32 v4, 60000
    add-long v12, v2, v4
  .line 182
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v9
  .line 183
    invoke-virtual { v9 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v14
  .line 184
    const-class v2, Landroid/app/NotificationManager;
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/NotificationManager;
  .line 186
    invoke-virtual { v2 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v3
    if-eqz v3, :L13
  .line 187
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Scheduler;->ensureChannel(Landroid/content/Context;)V
  .line 188
    invoke-static { v10, v11 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v6
    invoke-static { v12, v13 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v15
  .line 189
    iget-object v3, v9, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v16
  :L0
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Habit;
    move-object v5, v6
  :L1
  .line 190
    invoke-virtual { v5, v15 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
    if-nez v4, :L0
  .line 191
    invoke-virtual { v3, v5 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L2
    invoke-virtual { v3, v5, v14 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v4
    if-eqz v4, :L3
  :L2
  .line 190
    const-wide/16 v18, 1
    move-wide/from16 v0, v18
    invoke-virtual { v5, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v4
    move-object v5, v4
    goto :L1
  :L3
  .line 192
    const/4 v4, 0
  .line 193
    invoke-static { v3, v5 }, Lapp/personal/habits/Scheduler;->habitEvents(Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v7
    invoke-interface { v7 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v17
    move v7, v4
  :L4
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L6
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Scheduler$HabitEvent;
  .line 194
    iget-wide v0, v4, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
    move-wide/from16 v18, v0
    cmp-long v18, v18, v10
    if-lez v18, :L4
    iget-wide v0, v4, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
    move-wide/from16 v18, v0
    cmp-long v18, v18, v12
    if-gtz v18, :L4
  .line 195
    iget v4, v4, Lapp/personal/habits/Scheduler$HabitEvent;->index:I
    invoke-static { v3, v5, v4, v14 }, Lapp/personal/habits/Scheduler;->satisfied(Lapp/personal/habits/Habit;Ljava/time/LocalDate;ILapp/personal/habits/Habit$Env;)Z
    move-result v4
    if-nez v4, :L21
    const/4 v4, 1
  :L5
    move v7, v4
  .line 196
    goto :L4
  :L6
  .line 197
    if-eqz v7, :L2
    move-object/from16 v0, p0
    invoke-static { v0, v2, v3, v5, v14 }, Lapp/personal/habits/Scheduler;->postHabit(Landroid/content/Context;Landroid/app/NotificationManager;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
    goto :L2
  :L7
  .line 200
    iget-object v3, v9, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L8
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L13
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Todo;
  .line 201
    iget-boolean v4, v3, Lapp/personal/habits/Todo;->checked:Z
    if-nez v4, :L8
  .line 202
    const/4 v4, 0
  .line 203
    invoke-static { v3 }, Lapp/personal/habits/Scheduler;->todoEvents(Lapp/personal/habits/Todo;)Ljava/util/List;
    move-result-object v5
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v5, v4
  :L9
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L11
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Long;
    invoke-virtual { v4 }, Ljava/lang/Long;->longValue()J
    move-result-wide v14
    cmp-long v4, v14, v10
    if-lez v4, :L20
    cmp-long v4, v14, v12
    if-gtz v4, :L20
    const/4 v5, 1
    move v4, v5
  :L10
    move v5, v4
    goto :L9
  :L11
  .line 204
    if-eqz v5, :L8
    iget-object v4, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v4, :L12
    iget-object v4, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-static { v12, v13 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
    if-eqz v4, :L12
    iget-wide v4, v3, Lapp/personal/habits/Todo;->snoozeUntil:J
    const-wide/16 v14, 0
    cmp-long v4, v4, v14
    if-lez v4, :L8
  :L12
    move-object/from16 v0, p0
    invoke-static { v0, v2, v9, v3 }, Lapp/personal/habits/Scheduler;->postTodo(Landroid/content/Context;Landroid/app/NotificationManager;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;)V
    goto :L8
  :L13
  .line 207
    invoke-virtual { v2 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v3
    if-eqz v3, :L19
  .line 208
    invoke-static { v10, v11 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v3
    move-object v4, v3
  :L14
    invoke-static { v12, v13 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v4, v3 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L19
  .line 209
    iget-object v3, v9, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v3, v4 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Day;
  .line 210
    iget v5, v9, Lapp/personal/habits/Store$Data;->morningAt:I
    if-ltz v5, :L16
  .line 211
    iget v5, v9, Lapp/personal/habits/Store$Data;->morningAt:I
    invoke-static { v4, v5 }, Lapp/personal/habits/Scheduler;->at(Ljava/time/LocalDate;I)J
    move-result-wide v6
  .line 212
    cmp-long v5, v6, v10
    if-lez v5, :L16
    cmp-long v5, v6, v12
    if-gtz v5, :L16
    if-eqz v3, :L15
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v5
    if-nez v5, :L16
  :L15
  .line 213
    const/4 v5, 1
    sget-object v6, Lapp/personal/habits/Mind;->GRATITUDE:Lapp/personal/habits/Mind$Pack;
    const-string v7, "morning"
    const/4 v14, 0
    invoke-static { v6, v7, v4, v14 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v6
    move-object/from16 v0, p0
    invoke-static { v0, v2, v5, v6 }, Lapp/personal/habits/Scheduler;->postJournal(Landroid/content/Context;Landroid/app/NotificationManager;ZLjava/lang/String;)V
  :L16
  .line 215
    iget v5, v9, Lapp/personal/habits/Store$Data;->eveningAt:I
    if-ltz v5, :L18
  .line 216
    iget v5, v9, Lapp/personal/habits/Store$Data;->eveningAt:I
    invoke-static { v4, v5 }, Lapp/personal/habits/Scheduler;->at(Ljava/time/LocalDate;I)J
    move-result-wide v6
  .line 217
    cmp-long v5, v6, v10
    if-lez v5, :L18
    cmp-long v5, v6, v12
    if-gtz v5, :L18
    if-eqz v3, :L17
    iget-boolean v3, v3, Lapp/personal/habits/Mind$Day;->evening:Z
    if-nez v3, :L18
  :L17
  .line 218
    const/4 v3, 0
    const-string v5, "Food, body, good things, people. Fill in what you feel like."
    move-object/from16 v0, p0
    invoke-static { v0, v2, v3, v5 }, Lapp/personal/habits/Scheduler;->postJournal(Landroid/content/Context;Landroid/app/NotificationManager;ZLjava/lang/String;)V
  :L18
  .line 208
    const-wide/16 v6, 1
    invoke-virtual { v4, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    move-object v4, v3
    goto :L14
  :L19
  .line 222
    invoke-interface { v8 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "lastCheck"
    invoke-interface { v2, v3, v12, v13 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    invoke-interface { v2 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 223
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V
  .line 224
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Scheduler;->reschedule(Landroid/content/Context;)V
  .line 225
    return-void
  :L20
    move v4, v5
    goto/16 :L10
  :L21
    move v4, v7
    goto/16 :L5
.end method

.method static open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
  .registers 6
  .prologue
  .line 266
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "tab"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 5120
  .line 267
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 268
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "open"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/high16 v2, 3072
    invoke-static { p0, v1, v0, v2 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

.method private static postHabit(Landroid/content/Context;Landroid/app/NotificationManager;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .registers 15
  .prologue
  .line 277
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v0, p2, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L9
    const-string v0, ""
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 279
    iget v0, p2, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L10
  .line 280
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p3, p4 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p2, Lapp/personal/habits/Habit;->perWeek:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " days this week so far"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 286
    iget v1, p2, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 2
    if-ne v1, v2, :L15
    iget-wide v2, p2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v1, v2, v6
    if-lez v1, :L14
    const-string v1, "Stop timer"
  :L2
  .line 288
    const/4 v2, 1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "h"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v4
  .line 289
    const-string v2, "app.personal.habits.N_HABIT_DONE"
    iget-object v3, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
  .line 290
    iget-boolean v2, p2, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v2, :L18
    iget v2, p2, Lapp/personal/habits/Habit;->kind:I
    const/4 v6, 2
    if-ne v2, v6, :L18
    iget-wide v6, p2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v8, 0
    cmp-long v2, v6, v8
    if-nez v2, :L18
    const/4 v2, 1
  :L3
  .line 291
    iget-boolean v6, p2, Lapp/personal/habits/Habit;->journal:Z
    if-nez v6, :L4
    if-eqz v2, :L22
  :L4
  .line 292
    new-instance v2, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-direct { v2, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 293
    iget-boolean v1, p2, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v1, :L19
    const-string v1, "journal"
  :L5
    iget-object v3, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, v1, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    const/high16 v2, 5120
  .line 294
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1
  .line 295
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "write"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->hashCode()I
    move-result v2
    const/high16 v3, 3072
    invoke-static { p0, v2, v1, v3 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v3
  .line 298
    iget-boolean v1, p2, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v1, :L20
    const-string v1, "Write"
  :L6
  .line 299
    iget-boolean v2, p2, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v2, :L21
  .line 300
    iget-object v0, p2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    invoke-static { v0 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v0
    iget-object v2, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    const/4 v4, 0
    invoke-static { v0, v2, p3, v4 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v0
  .line 301
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L7
    const-string v0, "A few lines is plenty"
  :L7
    move-object v2, v3
    move-object v4, v3
  :L8
  .line 304
    new-instance v3, Landroid/app/Notification$Builder;
    const-string v6, "reminders"
    invoke-direct { v3, p0, v6 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v6, 2130837508
  .line 305
    invoke-virtual { v3, v6 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v3
    iget v6, p2, Lapp/personal/habits/Habit;->color:I
  .line 306
    invoke-virtual { v3, v6 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v3
  .line 307
    invoke-virtual { v3, v5 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v3
  .line 308
    invoke-virtual { v3, v0 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v3, "reminder"
  .line 309
    invoke-virtual { v0, v3 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v0
    const/4 v3, 1
  .line 310
    invoke-virtual { v0, v3 }, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 311
    invoke-virtual { v0, v4 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 312
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 313
    invoke-virtual { v0 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v0
  .line 314
    iget-object v1, p2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Scheduler;->habitNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, v1, v0 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
  .line 315
    return-void
  :L9
  .line 277
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p2, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L10
  .line 281
    iget v0, p2, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 3
    if-ne v0, v1, :L11
  .line 282
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p3, p4 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p2, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p2, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p2, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " this week so far"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L11
  .line 283
    iget v0, p2, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L12
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p3 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p2, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p2, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p2, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L12
  .line 284
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v0
    const-wide/high16 v2, 16368
    cmpl-double v0, v0, v2
    if-lez v0, :L13
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p3 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " done today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L13
  .line 285
    const-string v0, "Not done yet today"
    goto/16 :L1
  :L14
  .line 286
    const-string v1, "Start timer"
    goto/16 :L2
  :L15
  .line 287
    iget v1, p2, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 1
    if-ne v1, v2, :L16
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "+"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-wide v2, p2, Lapp/personal/habits/Habit;->step:D
    invoke-virtual { p2, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L2
  :L16
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    const-wide/high16 v6, 16368
    cmpl-double v1, v2, v6
    if-lez v1, :L17
    const-string v1, "+1"
    goto/16 :L2
  :L17
    const-string v1, "Done"
    goto/16 :L2
  :L18
  .line 290
    const/4 v2, 0
    goto/16 :L3
  :L19
  .line 293
    const-string v1, "breathe"
    goto/16 :L5
  :L20
  .line 298
    const-string v1, "Breathe"
    goto/16 :L6
  :L21
    move-object v2, v3
    move-object v4, v3
    goto/16 :L8
  :L22
    move-object v2, v3
    goto/16 :L8
.end method

.method private static postJournal(Landroid/content/Context;Landroid/app/NotificationManager;ZLjava/lang/String;)V
  .registers 9
  .prologue
    const/16 v2, 7102
    const/16 v1, 7101
  .line 228
    new-instance v3, Landroid/content/Intent;
    const-class v0, Lapp/personal/habits/MainActivity;
    invoke-direct { v3, p0, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v4, "journal"
  .line 229
    if-eqz p2, :L6
    const-string v0, "@morning"
  :L0
    invoke-virtual { v3, v4, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v3, 5120
  .line 230
    invoke-virtual { v0, v3 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v3
  .line 231
    if-eqz p2, :L7
    move v0, v1
  :L1
    const/high16 v4, 3072
    invoke-static { p0, v0, v3, v4 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v3
  .line 233
    new-instance v0, Landroid/app/Notification$Builder;
    const-string v4, "reminders"
    invoke-direct { v0, p0, v4 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v4, 2130837508
  .line 234
    invoke-virtual { v0, v4 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v4
  .line 235
    if-eqz p2, :L8
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
  :L2
    invoke-virtual { v4, v0 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v4
  .line 236
    if-eqz p2, :L9
    const-string v0, "Morning gratitude"
  :L3
    invoke-virtual { v4, v0 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 237
    invoke-virtual { v0, p3 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v0
    new-instance v4, Landroid/app/Notification$BigTextStyle;
    invoke-direct { v4 }, Landroid/app/Notification$BigTextStyle;-><init>()V
  .line 238
    invoke-virtual { v4, p3 }, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;
    move-result-object v4
    invoke-virtual { v0, v4 }, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v4, "reminder"
  .line 239
    invoke-virtual { v0, v4 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v0
    const/4 v4, 1
  .line 240
    invoke-virtual { v0, v4 }, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 241
    invoke-virtual { v0, v3 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v4
  .line 242
    if-eqz p2, :L10
    const-string v0, "Write"
  :L4
    invoke-static { p0, v0, v3 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 243
    invoke-virtual { v0 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v0
  .line 244
    if-eqz p2, :L11
  :L5
    invoke-virtual { p1, v1, v0 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
  .line 245
    return-void
  :L6
  .line 229
    const-string v0, "@evening"
    goto :L0
  :L7
    move v0, v2
  .line 231
    goto :L1
  :L8
  .line 235
    const v0, -0x1b3f0c
    goto :L2
  :L9
  .line 236
    const-string v0, "Evening wind-down"
    goto :L3
  :L10
  .line 242
    const-string v0, "Start"
    goto :L4
  :L11
    move v1, v2
  .line 244
    goto :L5
.end method

.method private static postTodo(Landroid/content/Context;Landroid/app/NotificationManager;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;)V
  .registers 9
  .prologue
  .line 318
    invoke-virtual { p2, p3 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v1
  .line 319
    iget-object v0, p3, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, v1, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
  :L0
  .line 320
    iget-object v2, p3, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-nez v2, :L1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3 }, Lapp/personal/habits/Todo;->subsDone()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "/"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p3, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " steps \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 321
    iget-object v2, p3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v2, :L2
    iget-object v2, p3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-eqz v2, :L2
  .line 322
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Overdue since "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    const-string v4, "EEE, MMM d"
    invoke-static { v4 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 323
    new-instance v2, Landroid/app/Notification$Builder;
    const-string v3, "reminders"
    invoke-direct { v2, p0, v3 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v3, 2130837508
  .line 324
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v2
    iget v1, v1, Lapp/personal/habits/TodoList;->color:I
  .line 325
    invoke-virtual { v2, v1 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v1
    iget-object v2, p3, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 326
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 327
    invoke-virtual { v1, v0 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v1, "reminder"
  .line 328
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v0
    const/4 v1, 1
  .line 329
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
    move-result-object v0
    const/4 v1, 2
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "t"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 330
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/Scheduler;->open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v1, "Done"
    const-string v2, "app.personal.habits.N_TODO_DONE"
    iget-object v3, p3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 331
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v1, "Snooze 1 hr"
    const-string v2, "app.personal.habits.N_TODO_SNOOZE"
    iget-object v3, p3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 332
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v1, "Tomorrow"
    const-string v2, "app.personal.habits.N_TODO_TOMORROW"
    iget-object v3, p3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 333
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 334
    invoke-virtual { v0 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v0
  .line 335
    iget-object v1, p3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Scheduler;->todoNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, v1, v0 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
  .line 336
    return-void
  :L3
  .line 319
    iget-object v0, p3, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    goto/16 :L0
.end method

.method static reschedule(Landroid/content/Context;)V
  .catch Ljava/lang/SecurityException; { :L18 .. :L22 } :L23
  .registers 15
  .prologue
  .line 130
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v4
  .line 131
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 132
    const-string v0, "lastCheck"
    const-wide/16 v6, 0
    invoke-interface { v4, v0, v6, v7 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v0
  .line 133
    const-wide/16 v6, 0
    cmp-long v5, v0, v6
    if-nez v5, :L0
  .line 135
    invoke-interface { v4 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lastCheck"
    invoke-interface { v0, v1, v2, v3 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    move-wide v0, v2
  :L0
  .line 137
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v8
  .line 138
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v10
  .line 139
    invoke-virtual { v10 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v5
  .line 141
    invoke-static { v2, v3 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v0
    const-wide/16 v2, 1
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    sget v1, Lapp/personal/habits/Clock;->dayStart:I
    invoke-static { v0, v1 }, Lapp/personal/habits/Scheduler;->atRaw(Ljava/time/LocalDate;I)J
    move-result-wide v0
    const-wide/16 v2, 30000
    add-long/2addr v0, v2
  .line 142
    invoke-static { v8, v9 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v11
  .line 143
    iget-object v2, v10, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move-wide v2, v0
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 144
    const/4 v1, 0
    move v4, v1
  :L2
    const/16 v1, 8
    if-ge v4, v1, :L1
  .line 145
    int-to-long v12, v4
    invoke-virtual { v11, v12, v13 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v1
  .line 146
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v7
    if-eqz v7, :L3
    invoke-virtual { v0, v1, v5 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v7
    if-eqz v7, :L4
  :L3
  .line 144
    add-int/lit8 v1, v4, 1
    move v4, v1
    goto :L2
  :L4
  .line 147
    invoke-static { v0, v1 }, Lapp/personal/habits/Scheduler;->habitEvents(Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L5
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Scheduler$HabitEvent;
    iget-wide v12, v1, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
    cmp-long v12, v12, v8
    if-lez v12, :L5
    iget-wide v12, v1, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
    cmp-long v12, v12, v2
    if-gez v12, :L5
    iget-wide v2, v1, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
    goto :L5
  :L6
  .line 150
    iget-object v0, v10, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    invoke-static { v0 }, Lapp/personal/habits/Scheduler;->todoEvents(Lapp/personal/habits/Todo;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L8
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    cmp-long v6, v0, v8
    if-lez v6, :L8
    cmp-long v6, v0, v2
    if-gez v6, :L8
    move-wide v2, v0
    goto :L8
  :L9
  .line 151
    const/4 v0, 0
    move v5, v0
    move-wide v6, v2
  :L10
    const/4 v0, 2
    if-ge v5, v0, :L17
  .line 152
    const/4 v2, 0
    move v4, v2
    move-wide v0, v6
  :L11
    const/4 v2, 2
    if-ge v4, v2, :L16
  .line 153
    if-nez v4, :L14
    iget v2, v10, Lapp/personal/habits/Store$Data;->morningAt:I
  :L12
  .line 154
    if-gez v2, :L15
  :L13
  .line 152
    add-int/lit8 v2, v4, 1
    move v4, v2
    goto :L11
  :L14
  .line 153
    iget v2, v10, Lapp/personal/habits/Store$Data;->eveningAt:I
    goto :L12
  :L15
  .line 155
    int-to-long v6, v5
    invoke-virtual { v11, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-static { v3, v2 }, Lapp/personal/habits/Scheduler;->at(Ljava/time/LocalDate;I)J
    move-result-wide v2
  .line 156
    cmp-long v6, v2, v8
    if-lez v6, :L13
    cmp-long v6, v2, v0
    if-gez v6, :L13
    move-wide v0, v2
    goto :L13
  :L16
  .line 151
    add-int/lit8 v2, v5, 1
    move v5, v2
    move-wide v6, v0
    goto :L10
  :L17
  .line 160
    const-class v0, Landroid/app/AlarmManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 161
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lapp/personal/habits/ReminderReceiver;
    invoke-direct { v1, p0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v2, "app.personal.habits.ALARM"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 162
    const/4 v2, 1
    const/high16 v3, 3072
    invoke-static { p0, v2, v1, v3 }, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v1
  :L18
  .line 165
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 31
    if-lt v2, v3, :L19
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z
    move-result v2
    if-eqz v2, :L21
  :L19
  .line 166
    const/4 v2, 0
    invoke-virtual { v0, v2, v6, v7, v1 }, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
  :L20
  .line 172
    return-void
  :L21
  .line 168
    const/4 v2, 0
    invoke-virtual { v0, v2, v6, v7, v1 }, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
  :L22
    goto :L20
  :L23
  .line 169
    move-exception v2
  .line 170
    const/4 v2, 0
    invoke-virtual { v0, v2, v6, v7, v1 }, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    goto :L20
.end method

.method private static satisfied(Lapp/personal/habits/Habit;Ljava/time/LocalDate;ILapp/personal/habits/Habit$Env;)Z
  .registers 12
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 102
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v2
    if-eqz v2, :L2
  .line 103
    invoke-virtual { p0, p1, p3 }, Lapp/personal/habits/Habit;->weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
    move-result-wide v2
    const-wide v4, 4607181518080091934L
    cmpl-double v2, v2, v4
    if-ltz v2, :L1
  :L0
  .line 109
    return v0
  :L1
  .line 104
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    const-wide/16 v4, 0
    cmpl-double v2, v2, v4
    if-gtz v2, :L0
    move v0, v1
    goto :L0
  :L2
  .line 106
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
  .line 107
    iget-object v4, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    invoke-static { v0, v4 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 108
    iget v5, p0, Lapp/personal/habits/Habit;->kind:I
    if-nez v5, :L4
    add-int/lit8 v5, p2, 1
    int-to-double v6, v5
    mul-double/2addr v2, v6
    int-to-double v4, v4
    div-double/2addr v2, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
  :L3
  .line 109
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
    const-wide v6, 4472406533629990549L
    sub-double/2addr v2, v6
    cmpl-double v2, v4, v2
    if-gez v2, :L0
    move v0, v1
    goto :L0
  :L4
  .line 108
    add-int/lit8 v5, p2, 1
    int-to-double v6, v5
    mul-double/2addr v2, v6
    int-to-double v4, v4
    div-double/2addr v2, v4
    goto :L3
.end method

.method static timerNotifId(Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 256
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "timer"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    return v0
.end method

.method static timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
  .registers 9
  .prologue
    const/4 v5, 1
  .line 340
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 341
    if-nez p2, :L1
  .line 342
    iget-object v1, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Scheduler;->timerNotifId(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->cancel(I)V
  :L0
  .line 361
    return-void
  :L1
  .line 345
    invoke-virtual { v0 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v1
    if-eqz v1, :L0
  .line 346
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->ensureChannel(Landroid/content/Context;)V
  .line 347
    new-instance v1, Landroid/app/Notification$Builder;
    const-string v2, "timers"
    invoke-direct { v1, p0, v2 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v2, 2130837508
  .line 348
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v1
    iget v2, p1, Lapp/personal/habits/Habit;->color:I
  .line 349
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  .line 350
    iget-object v1, p1, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L3
    const-string v1, ""
  :L2
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Timer running \u00b7 goal "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 351
    invoke-virtual { p1 }, Lapp/personal/habits/Habit;->goalText()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 352
    invoke-virtual { v1, v5 }, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;
    move-result-object v1
    iget-wide v2, p1, Lapp/personal/habits/Habit;->timerStart:J
  .line 353
    invoke-virtual { v1, v2, v3 }, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 354
    invoke-virtual { v1, v5 }, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 355
    invoke-virtual { v1, v5 }, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;
    move-result-object v1
    const-string v2, "stopwatch"
  .line 356
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "timer"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 357
    invoke-static { p0, v5, v2 }, Lapp/personal/habits/Scheduler;->open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v1
    const-string v2, "Stop"
    const-string v3, "app.personal.habits.N_TIMER_STOP"
    iget-object v4, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 358
    invoke-static { p0, v3, v4 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 359
    invoke-virtual { v1 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v1
  .line 360
    iget-object v2, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v2 }, Lapp/personal/habits/Scheduler;->timerNotifId(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2, v1 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    goto/16 :L0
  :L3
  .line 350
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, p1, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, " "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L2
.end method

.method static todoAt(Lapp/personal/habits/Todo;)J
  .registers 5
  .prologue
  .line 48
    iget-wide v0, p0, Lapp/personal/habits/Todo;->snoozeUntil:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L1
    iget-wide v0, p0, Lapp/personal/habits/Todo;->snoozeUntil:J
  :L0
  .line 50
    return-wide v0
  :L1
  .line 49
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v0, :L2
    iget v0, p0, Lapp/personal/habits/Todo;->time:I
    if-gez v0, :L3
  :L2
    const-wide/16 v0, -1
    goto :L0
  :L3
  .line 50
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    iget v1, p0, Lapp/personal/habits/Todo;->time:I
    invoke-static { v0, v1 }, Lapp/personal/habits/Scheduler;->at(Ljava/time/LocalDate;I)J
    move-result-wide v0
    goto :L0
.end method

.method private static todoEvents(Lapp/personal/habits/Todo;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Todo;",
      ")",
      "Ljava/util/List",
      "<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 11
  .prologue
  .line 113
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 114
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->todoAt(Lapp/personal/habits/Todo;)J
    move-result-wide v2
  .line 115
    const-wide/16 v4, 0
    cmp-long v1, v2, v4
    if-gez v1, :L1
  :L0
  .line 126
    return-object v0
  :L1
  .line 116
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 117
    iget v1, p0, Lapp/personal/habits/Todo;->nag:I
    if-lez v1, :L0
  .line 118
    invoke-static { v2, v3 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v1
  .line 119
    const-wide/16 v4, 1
    invoke-virtual { v1, v4, v5 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    sget v4, Lapp/personal/habits/Clock;->dayStart:I
    invoke-static { v1, v4 }, Lapp/personal/habits/Scheduler;->atRaw(Ljava/time/LocalDate;I)J
    move-result-wide v4
  .line 120
    const/4 v1, 1
  :L2
    const/16 v6, 16
    if-gt v1, v6, :L0
  .line 121
    iget v6, p0, Lapp/personal/habits/Todo;->nag:I
    mul-int/2addr v6, v1
    int-to-long v6, v6
    const-wide/32 v8, 60000
    mul-long/2addr v6, v8
    add-long/2addr v6, v2
  .line 122
    cmp-long v8, v6, v4
    if-gez v8, :L0
  .line 123
    invoke-static { v6, v7 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v6
    invoke-interface { v0, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 120
    add-int/lit8 v1, v1, 1
    goto :L2
.end method

.method static todoNotifId(Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 252
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "t"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    return v0
.end method
