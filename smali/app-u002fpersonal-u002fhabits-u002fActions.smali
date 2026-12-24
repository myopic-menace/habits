.class final Lapp/personal/habits/Actions;
.super Ljava/lang/Object;
.source "Actions.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static addHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .catchall { :L0 .. :L4 } :L3
  .registers 14
  .prologue
  .line 93
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 94
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 95
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v2
  .line 96
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 100
    return-void
  :L2
  .line 97
    const-wide/16 v4, 0
    invoke-virtual { v2, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v6
    add-double/2addr v6, p3
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v4
    invoke-virtual { v2, p2, v4, v5 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
  .line 98
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 99
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static addMoodTag(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 5
  .prologue
  .line 313
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 314
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 315
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L1
  .line 316
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 317
    monitor-exit v1
  .line 318
    return-void
  :L2
  .line 317
    move-exception v0
    monitor-exit v1
  :L3
    throw v0
.end method

.method static addWin(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
  .catchall { :L0 .. :L2 } :L1
  .registers 7
  .prologue
  .line 284
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 285
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 286
    new-instance v2, Lapp/personal/habits/Mind$Win;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$Win;-><init>()V
  .line 287
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v3
    iput-object v3, v2, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
  .line 288
    iput-object p2, v2, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
  .line 289
    iput-object p1, v2, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
  .line 290
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 291
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 292
    monitor-exit v1
  .line 293
    return-void
  :L1
  .line 292
    move-exception v0
    monitor-exit v1
  :L2
    throw v0
.end method

.method static applyLive(Lapp/personal/habits/Store$Data;)V
  .registers 11
  .prologue
  .line 17
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 18
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 19
    iget v4, v0, Lapp/personal/habits/Habit;->kind:I
    const/4 v5, 2
    if-ne v4, v5, :L1
    iget-wide v4, v0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    if-lez v4, :L1
    iget-wide v4, v0, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v4, v2, v4
    if-lez v4, :L1
  .line 20
    iget-wide v4, v0, Lapp/personal/habits/Habit;->timerStart:J
    invoke-static { v4, v5 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v4
    iget-wide v6, v0, Lapp/personal/habits/Habit;->timerStart:J
    sub-long v6, v2, v6
    long-to-double v6, v6
    const-wide v8, 4678479150791524352L
    div-double/2addr v6, v8
    invoke-virtual { v0, v4, v6, v7 }, Lapp/personal/habits/Habit;->setLive(Ljava/time/LocalDate;D)V
    goto :L0
  :L1
  .line 21
    const/4 v4, 0
    const-wide/16 v6, 0
    invoke-virtual { v0, v4, v6, v7 }, Lapp/personal/habits/Habit;->setLive(Ljava/time/LocalDate;D)V
    goto :L0
  :L2
  .line 23
    return-void
.end method

.method static changed(Landroid/content/Context;)V
  .registers 1
  .prologue
  .line 353
    invoke-static { p0 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V
  .line 354
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->reschedule(Landroid/content/Context;)V
    invoke-static { p0 }, Lapp/personal/habits/Nudge;->tidy(Landroid/content/Context;)V
  .line 355
    return-void
.end method

.method static completeTodo(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/time/LocalDate;
  .catchall { :L0 .. :L7 } :L6
  .catchall { :L9 .. :L14 } :L6
  .registers 13
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 117
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 118
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 119
    invoke-virtual { v3, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v4
  .line 120
    if-nez v4, :L2
    monitor-exit v2
    move-object v0, v1
  :L1
  .line 147
    return-object v0
  :L2
  .line 121
    invoke-virtual { v3, v4 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v5
  .line 123
    invoke-virtual { v5 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v6
    if-nez v6, :L3
    iget-object v6, v3, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    new-instance v7, Lapp/personal/habits/Mind$Done;
    iget-object v8, v4, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    iget-object v9, v5, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-direct { v7, p2, v8, v9 }, Lapp/personal/habits/Mind$Done;-><init>(Ljava/time/LocalDate;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v6, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L3
  .line 124
    iget-boolean v6, v4, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v6, :L10
  .line 125
    iget-object v5, v4, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    invoke-virtual { p2, v5 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L4
    iget v0, v4, Lapp/personal/habits/Todo;->todayCount:I
    add-int/lit8 v0, v0, 1
  :L4
    iput v0, v4, Lapp/personal/habits/Todo;->todayCount:I
  .line 126
    iput-object p2, v4, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 127
    iget v0, v4, Lapp/personal/habits/Todo;->doneCount:I
    add-int/lit8 v0, v0, 1
    iput v0, v4, Lapp/personal/habits/Todo;->doneCount:I
  .line 128
    iget-object v0, v4, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    const/4 v5, 0
    iput-boolean v5, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    goto :L5
  :L6
  .line 148
    move-exception v0
    monitor-exit v2
  :L7
    throw v0
  :L8
    move-object v0, v1
  :L9
  .line 145
    invoke-static { v3, p2 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .line 146
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 147
    monitor-exit v2
    goto :L1
  :L10
  .line 129
    invoke-virtual { v5 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L11
  .line 130
    const/4 v0, 1
    iput-boolean v0, v4, Lapp/personal/habits/Todo;->checked:Z
  .line 131
    iput-object p2, v4, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 132
    iget v0, v4, Lapp/personal/habits/Todo;->doneCount:I
    add-int/lit8 v0, v0, 1
    iput v0, v4, Lapp/personal/habits/Todo;->doneCount:I
    move-object v0, v1
    goto :L9
  :L11
  .line 134
    invoke-virtual { v4, p2 }, Lapp/personal/habits/Todo;->nextDue(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v1
  .line 135
    if-nez v1, :L12
  .line 136
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    move-object v0, v1
    goto :L9
  :L12
  .line 138
    iput-object v1, v4, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 139
    iput-object p2, v4, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 140
    iget v0, v4, Lapp/personal/habits/Todo;->doneCount:I
    add-int/lit8 v0, v0, 1
    iput v0, v4, Lapp/personal/habits/Todo;->doneCount:I
  .line 141
    const-wide/16 v6, 0
    iput-wide v6, v4, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 142
    iget-object v0, v4, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L13
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L15
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    const/4 v5, 0
    iput-boolean v5, v0, Lapp/personal/habits/Todo$Sub;->done:Z
  :L14
    goto :L13
  :L15
    move-object v0, v1
    goto :L9
.end method

.method static daily(Landroid/content/Context;)V
  .catchall { :L0 .. :L10 } :L9
  .registers 9
  .prologue
    const/4 v1, 1
  .line 233
    const-class v3, Lapp/personal/habits/Store;
    monitor-enter v3
  :L0
  .line 234
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v4
  .line 235
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v5
  .line 236
    const/4 v2, 0
  .line 237
    iget-object v0, v5, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-boolean v7, v0, Lapp/personal/habits/Todo;->roll:Z
    if-eqz v7, :L11
    iget-object v7, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v7, :L11
    iget-object v7, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v7, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v7
    if-eqz v7, :L11
    iget-object v0, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v7, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v0, v7, :L11
    move v0, v1
  :L2
    move v2, v0
    goto :L1
  :L3
  .line 238
    iget-object v0, v5, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, v4 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, v5, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    const-wide/16 v6, 1
    invoke-virtual { v4, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v5
    invoke-virtual { v0, v5 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  :L4
    move v2, v1
  :L5
  .line 239
    if-nez v2, :L7
    monitor-exit v3
  :L6
  .line 243
    return-void
  :L7
  .line 240
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 241
    invoke-static { v0, v4 }, Lapp/personal/habits/Auto;->daily(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L8
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  :L8
  .line 242
    monitor-exit v3
    goto :L6
  :L9
    move-exception v0
    monitor-exit v3
  :L10
    throw v0
  :L11
    move v0, v2
    goto :L2
.end method

.method static dateOf(J)Ljava/time/LocalDate;
  .registers 4
  .prologue
  .line 12
    invoke-static { p0, p1 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v0
    return-object v0
.end method

.method static deleteWin(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L3 } :L2
  .catchall { :L4 .. :L5 } :L2
  .registers 6
  .prologue
  .line 296
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 297
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 298
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
    iget-object v0, v0, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->remove()V
    goto :L1
  :L2
  .line 300
    move-exception v0
    monitor-exit v1
  :L3
    throw v0
  :L4
  .line 299
    invoke-static { p0, v2 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 300
    monitor-exit v1
  :L5
  .line 301
    return-void
.end method

.method static moveTodo(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 9
  .prologue
  .line 331
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 332
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 333
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v2
  .line 334
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 339
    return-void
  :L2
  .line 335
    iput-object p2, v2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 336
    const-wide/16 v4, 0
    iput-wide v4, v2, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 337
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 338
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Day;",
      "Ljava/util/Map",
      "<",
      "Ljava/lang/String;",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;>;Z)",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L4
  .catchall { :L6 .. :L10 } :L4
  .registers 12
  .prologue
  .line 212
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 213
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 214
    if-eqz p2, :L1
    invoke-virtual { p2 }, Lapp/personal/habits/Mind$Day;->isEmpty()Z
    move-result v0
    if-eqz v0, :L6
  :L1
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 216
    if-eqz p3, :L7
  .line 217
    invoke-interface { p3 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L3
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 218
    iget-object v5, v3, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-direct { v6, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v5, v1, v6 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L3
  :L4
  .line 224
    move-exception v0
    monitor-exit v2
  :L5
    throw v0
  :L6
  .line 215
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { p2 }, Lapp/personal/habits/Mind$Day;->copy()Lapp/personal/habits/Mind$Day;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L7
  .line 219
    if-eqz p4, :L9
    if-eqz p2, :L9
    invoke-static { v3, p2, p1 }, Lapp/personal/habits/Auto;->pushToHabits(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Mind$Day;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
  :L8
  .line 221
    invoke-static { v3, p1 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .line 222
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 223
    monitor-exit v2
    return-object v0
  :L9
  .line 220
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L10
    goto :L8
.end method

.method static saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Day;",
      "Ljava/util/Map",
      "<",
      "Ljava/lang/String;",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 228
    const/4 v0, 0
    invoke-static { p0, p1, p2, p3, v0 }, Lapp/personal/habits/Actions;->saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;Z)Ljava/util/List;
  .line 229
    return-void
.end method

.method static saveEntry(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Entry;)V
  .catchall { :L0 .. :L8 } :L7
  .catchall { :L9 .. :L10 } :L7
  .registers 12
  .prologue
    const/4 v0, 1
  .line 194
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 195
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 196
    invoke-virtual { v3, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v4
  .line 197
    if-nez v4, :L2
    monitor-exit v2
  :L1
  .line 204
    return-void
  :L2
  .line 198
    if-eqz p3, :L3
    invoke-virtual { p3 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v1
    if-eqz v1, :L9
  :L3
    iget-object v1, v4, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v1, p2 }, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L4
  .line 200
    if-eqz p3, :L11
    invoke-virtual { p3 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v1
    const/4 v5, 1
    iget v6, v4, Lapp/personal/habits/Habit;->lines:I
    invoke-static { v5, v6 }, Ljava/lang/Math;->max(II)I
    move-result v5
    if-lt v1, v5, :L11
  :L5
  .line 201
    if-eqz v0, :L12
    const-wide/high16 v0, 16368
    invoke-virtual { v4 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v6
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
  :L6
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
  .line 202
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 203
    monitor-exit v2
    goto :L1
  :L7
    move-exception v0
    monitor-exit v2
  :L8
    throw v0
  :L9
  .line 199
    iget-object v1, v4, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { p3 }, Lapp/personal/habits/Mind$Entry;->copy()Lapp/personal/habits/Mind$Entry;
    move-result-object v5
    invoke-virtual { v1, p2, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L10
    goto :L4
  :L11
  .line 200
    const/4 v0, 0
    goto :L5
  :L12
  .line 201
    const-wide/16 v0, 0
    goto :L6
.end method

.method static setDayStart(Landroid/content/Context;I)V
  .catchall { :L0 .. :L2 } :L1
  .registers 4
  .prologue
  .line 255
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 256
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 257
    iput p1, v0, Lapp/personal/habits/Store$Data;->dayStart:I
  .line 258
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 259
    monitor-exit v1
  .line 260
    return-void
  :L1
  .line 259
    move-exception v0
    monitor-exit v1
  :L2
    throw v0
.end method

.method static setDrills(Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<[",
      "Ljava/time/LocalDate;",
      ">;)V"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .catchall { :L4 .. :L5 } :L2
  .registers 10
  .prologue
  .line 246
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 247
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 248
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 249
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    iget-object v4, v2, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    const/4 v5, 2
    new-array v5, v5, [Ljava/time/LocalDate;
    const/4 v6, 0
    const/4 v7, 0
    aget-object v7, v0, v7
    aput-object v7, v5, v6
    const/4 v6, 1
    const/4 v7, 1
    aget-object v0, v0, v7
    aput-object v0, v5, v6
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 251
    move-exception v0
    monitor-exit v1
  :L3
    throw v0
  :L4
  .line 250
    invoke-static { p0, v2 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 251
    monitor-exit v1
  :L5
  .line 252
    return-void
.end method

.method static setHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .catchall { :L0 .. :L4 } :L3
  .registers 12
  .prologue
  .line 83
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 84
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 85
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v2
  .line 86
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 90
    return-void
  :L2
  .line 87
    const-wide/16 v4, 0
    invoke-static { v4, v5, p3, p4 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v4
    invoke-virtual { v2, p2, v4, v5 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
  .line 88
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 89
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static setJournalTimes(Landroid/content/Context;II)V
  .catchall { :L0 .. :L2 } :L1
  .registers 5
  .prologue
  .line 263
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 264
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 265
    iput p1, v0, Lapp/personal/habits/Store$Data;->morningAt:I
  .line 266
    iput p2, v0, Lapp/personal/habits/Store$Data;->eveningAt:I
  .line 267
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 268
    monitor-exit v1
  .line 269
    return-void
  :L1
  .line 268
    move-exception v0
    monitor-exit v1
  :L2
    throw v0
.end method

.method static setLowDay(Landroid/content/Context;Ljava/time/LocalDate;Z)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
  .prologue
  .line 304
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 305
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 306
    if-eqz p2, :L2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v2, p1 }, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
  :L1
  .line 308
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 309
    monitor-exit v1
  .line 310
    return-void
  :L2
  .line 307
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v2, p1 }, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z
    goto :L1
  :L3
  .line 309
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static setMood(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Mood;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 7
  .prologue
  .line 272
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 273
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 274
    if-nez p2, :L2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v2, p1 }, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 279
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 280
    monitor-exit v1
  .line 281
    return-void
  :L2
  .line 276
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { p2 }, Lapp/personal/habits/Mind$Mood;->copy()Lapp/personal/habits/Mind$Mood;
    move-result-object v3
    invoke-virtual { v2, p1, v3 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 277
    invoke-static { v0, p1 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
    goto :L1
  :L3
  .line 280
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static snoozeTodo(Landroid/content/Context;Ljava/lang/String;J)V
  .catchall { :L0 .. :L4 } :L3
  .registers 8
  .prologue
  .line 342
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 343
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 344
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v2
  .line 345
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 349
    return-void
  :L2
  .line 346
    iput-wide p2, v2, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 347
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 348
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static stopTimer(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 10
  .prologue
  .line 75
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 76
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 77
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v2
  .line 78
    if-eqz v2, :L1
    iget-wide v4, v2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v3, v4, v6
    if-lez v3, :L1
    invoke-static { p0, v0, v2 }, Lapp/personal/habits/Actions;->toggleTimer(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
  :L1
  .line 79
    monitor-exit v1
  .line 80
    return-void
  :L2
  .line 79
    move-exception v0
    monitor-exit v1
  :L3
    throw v0
.end method

.method static tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
  .catchall { :L0 .. :L4 } :L3
  .catchall { :L5 .. :L18 } :L3
  .registers 13
  .prologue
  .line 30
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 31
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 32
    invoke-virtual { v3, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v4
  .line 33
    if-nez v4, :L2
    const/4 v0, 0
    monitor-exit v2
  :L1
  .line 54
    return v0
  :L2
  .line 34
    iget-boolean v0, v4, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L5
    const/4 v0, 0
    monitor-exit v2
    goto :L1
  :L3
  .line 55
    move-exception v0
    monitor-exit v2
  :L4
    throw v0
  :L5
  .line 35
    iget-boolean v0, v4, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L6
    iget v0, v4, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 2
    if-ne v0, v1, :L6
  .line 36
    invoke-static { p0, v3, v4 }, Lapp/personal/habits/Actions;->toggleTimer(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
  .line 37
    const/4 v0, 1
    monitor-exit v2
    goto :L1
  :L6
  .line 39
    invoke-virtual { v4, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v0
  .line 40
    iget-boolean v5, v4, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v5, :L12
  .line 41
    iget v5, v4, Lapp/personal/habits/Habit;->limit:I
    if-nez v5, :L10
    const-wide/high16 v6, 16368
    cmpl-double v0, v0, v6
    if-ltz v0, :L9
    const-wide/16 v0, 0
  :L7
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
  :L8
  .line 52
    invoke-static { v3, p2 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .line 53
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 54
    const/4 v0, 1
    monitor-exit v2
    goto :L1
  :L9
  .line 41
    const-wide/high16 v0, 16368
    goto :L7
  :L10
  .line 42
    iget v5, v4, Lapp/personal/habits/Habit;->limit:I
    int-to-double v6, v5
    cmpg-double v5, v0, v6
    if-gtz v5, :L11
    const-wide/high16 v6, 16368
    add-double/2addr v0, v6
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L8
  :L11
  .line 43
    const/4 v0, 0
    monitor-exit v2
    goto :L1
  :L12
  .line 44
    iget v5, v4, Lapp/personal/habits/Habit;->kind:I
    const/4 v6, 1
    if-ne v5, v6, :L13
  .line 45
    iget-wide v6, v4, Lapp/personal/habits/Habit;->step:D
    add-double/2addr v0, v6
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L8
  :L13
  .line 47
    invoke-virtual { v4 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v6
  .line 48
    const-wide/high16 v8, 16368
    cmpg-double v5, v6, v8
    if-gtz v5, :L16
    const-wide/high16 v6, 16368
    cmpl-double v0, v0, v6
    if-ltz v0, :L15
    const-wide/16 v0, 0
  :L14
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L8
  :L15
    const-wide/high16 v0, 16368
    goto :L14
  :L16
  .line 49
    cmpg-double v5, v0, v6
    if-gez v5, :L17
    const-wide/high16 v6, 16368
    add-double/2addr v0, v6
    invoke-virtual { v4, p2, v0, v1 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L8
  :L17
  .line 50
    const/4 v0, 0
    monitor-exit v2
  :L18
    goto :L1
.end method

.method static toggleFlag(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L5 } :L4
  .registers 6
  .prologue
  .line 321
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 322
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 323
    invoke-virtual { v2, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v3
  .line 324
    if-nez v3, :L2
    monitor-exit v1
  :L1
  .line 328
    return-void
  :L2
  .line 325
    iget-boolean v0, v3, Lapp/personal/habits/Todo;->flagged:Z
    if-nez v0, :L6
    const/4 v0, 1
  :L3
    iput-boolean v0, v3, Lapp/personal/habits/Todo;->flagged:Z
  .line 326
    invoke-static { p0, v2 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 327
    monitor-exit v1
    goto :L1
  :L4
    move-exception v0
    monitor-exit v1
  :L5
    throw v0
  :L6
  .line 325
    const/4 v0, 0
    goto :L3
.end method

.method static toggleSkip(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
  .prologue
  .line 103
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 104
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 105
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v2
  .line 106
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 110
    return-void
  :L2
  .line 107
    invoke-virtual { v2, p2 }, Lapp/personal/habits/Habit;->toggleSkip(Ljava/time/LocalDate;)V
  .line 108
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 109
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static toggleSub(Landroid/content/Context;Ljava/lang/String;I)V
  .catchall { :L0 .. :L6 } :L5
  .registers 7
  .prologue
  .line 182
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 183
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 184
    invoke-virtual { v3, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v0
  .line 185
    if-eqz v0, :L1
    if-ltz p2, :L1
    iget-object v1, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-lt p2, v1, :L3
  :L1
    monitor-exit v2
  :L2
  .line 190
    return-void
  :L3
  .line 186
    iget-object v0, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
  .line 187
    iget-boolean v1, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-nez v1, :L7
    const/4 v1, 1
  :L4
    iput-boolean v1, v0, Lapp/personal/habits/Todo$Sub;->done:Z
  .line 188
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 189
    monitor-exit v2
    goto :L2
  :L5
    move-exception v0
    monitor-exit v2
  :L6
    throw v0
  :L7
  .line 187
    const/4 v1, 0
    goto :L4
.end method

.method private static toggleTimer(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
  .registers 13
  .prologue
    const-wide/16 v8, 0
  .line 59
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 60
    iget-wide v2, p2, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v2, v2, v8
    if-lez v2, :L2
  .line 61
    iget-wide v2, p2, Lapp/personal/habits/Habit;->timerStart:J
    invoke-static { v2, v3 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v2
  .line 62
    const-wide/16 v4, 0
    iget-wide v6, p2, Lapp/personal/habits/Habit;->timerStart:J
    sub-long/2addr v0, v6
    long-to-double v0, v0
    const-wide v6, 4678479150791524352L
    div-double/2addr v0, v6
    invoke-static { v4, v5, v0, v1 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
  .line 63
    iput-wide v8, p2, Lapp/personal/habits/Habit;->timerStart:J
  .line 64
    const-wide/high16 v4, 16336
    cmpl-double v3, v0, v4
    if-ltz v3, :L0
    invoke-virtual { p2, v2, v0, v1 }, Lapp/personal/habits/Habit;->addRaw(Ljava/time/LocalDate;D)V
  :L0
  .line 65
    invoke-static { p0, p1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 66
    const/4 v0, 0
    invoke-static { p0, p2, v0 }, Lapp/personal/habits/Scheduler;->timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
  :L1
  .line 72
    return-void
  :L2
  .line 68
    iput-wide v0, p2, Lapp/personal/habits/Habit;->timerStart:J
  .line 69
    invoke-static { p0, p1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 70
    const/4 v0, 1
    invoke-static { p0, p2, v0 }, Lapp/personal/habits/Scheduler;->timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
    goto :L1
.end method

.method static uncheck(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
  .prologue
  .line 172
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 173
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 174
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v2
  .line 175
    if-nez v2, :L2
    monitor-exit v1
  :L1
  .line 179
    return-void
  :L2
  .line 176
    const/4 v3, 0
    iput-boolean v3, v2, Lapp/personal/habits/Todo;->checked:Z
  .line 177
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 178
    monitor-exit v1
    goto :L1
  :L3
    move-exception v0
    monitor-exit v1
  :L4
    throw v0
.end method

.method static unquest(Landroid/content/Context;Ljava/lang/String;)V
  .catchall { :L0 .. :L7 } :L6
  .registers 9
  .prologue
  .line 153
    const-class v2, Lapp/personal/habits/Store;
    monitor-enter v2
  :L0
  .line 154
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 155
    invoke-virtual { v3, p1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v4
  .line 156
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
  .line 157
    if-eqz v4, :L1
    invoke-virtual { v4, v5 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v0
    if-nez v0, :L3
  :L1
    monitor-exit v2
  :L2
  .line 169
    return-void
  :L3
  .line 158
    iget v0, v4, Lapp/personal/habits/Todo;->todayCount:I
    add-int/lit8 v0, v0, -1
    iput v0, v4, Lapp/personal/habits/Todo;->todayCount:I
  .line 159
    const/4 v0, 0
    iget v1, v4, Lapp/personal/habits/Todo;->doneCount:I
    add-int/lit8 v1, v1, -1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, v4, Lapp/personal/habits/Todo;->doneCount:I
  .line 160
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L4
    if-ltz v1, :L5
  .line 161
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
  .line 162
    iget-object v6, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v5, v6 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L8
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    iget-object v6, v4, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
  .line 163
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L5
  .line 167
    invoke-static { p0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 168
    monitor-exit v2
    goto :L2
  :L6
    move-exception v0
    monitor-exit v2
  :L7
    throw v0
  :L8
  .line 160
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L4
.end method
