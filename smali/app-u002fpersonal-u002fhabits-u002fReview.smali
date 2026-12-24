.class public final Lapp/personal/habits/Review;
.super Ljava/lang/Object;
.source "Review.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Review$Line;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static diff(DD)Ljava/lang/String;
  .registers 8
  .prologue
  .line 126
    invoke-static { p2, p3 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v0
    if-nez v0, :L0
    sub-double v0, p0, p2
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4594572339843380019L
    cmpg-double v0, v0, v2
    if-gez v0, :L2
  :L0
    const-string v0, "mood-smile"
  :L1
  .line 127
    return-object v0
  :L2
    cmpl-double v0, p0, p2
    if-lez v0, :L3
    const-string v0, "trending-up"
    goto :L1
  :L3
    const-string v0, "trending-down"
    goto :L1
.end method

.method private static f1(D)Ljava/lang/String;
  .registers 8
  .prologue
  .line 34
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v1, "%.1f"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v4
    aput-object v4, v2, v3
    invoke-static { v0, v1, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static reviewTime(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .registers 6
  .prologue
  .line 30
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    const-wide/16 v2, 1
    invoke-virtual { v1, v2, v3 }, Ljava/time/DayOfWeek;->minus(J)Ljava/time/DayOfWeek;
    move-result-object v1
    if-eq v0, v1, :L0
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    if-ne v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public static week(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Review$Line;",
      ">;"
    }
  .end annotation
  .registers 26
  .prologue
  .line 39
    const-wide/16 v2, 6
    move-object/from16 v0, p1
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v14
    const-wide/16 v2, 7
    invoke-virtual { v14, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v2
    const-wide/16 v4, 1
    invoke-virtual { v14, v4, v5 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v3
  .line 40
    invoke-virtual/range { p0 .. p0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v15
  .line 41
    new-instance v16, Ljava/util/ArrayList;
    invoke-direct/range { v16 .. v16 }, Ljava/util/ArrayList;-><init>()V
  .line 43
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-static { v4, v14, v0 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v4
    move-object/from16 v0, p0
    iget-object v6, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-static { v6, v2, v3 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v6
  .line 44
    invoke-static { v4, v5 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v2
    if-nez v2, :L2
  .line 45
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { v4, v5 }, Lapp/personal/habits/Review;->f1(D)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " / 5"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 46
    invoke-static { v6, v7 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v3
    if-nez v3, :L1
  .line 47
    sub-double v8, v4, v6
  .line 48
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static { v8, v9 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v10
    const-wide v12, 4594572339843380019L
    cmpg-double v2, v10, v12
    if-gez v2, :L6
    const-string v2, " \u00b7 about the same as last week"
  :L0
  .line 49
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  :L1
  .line 51
    new-instance v3, Lapp/personal/habits/Review$Line;
    invoke-static { v4, v5, v6, v7 }, Lapp/personal/habits/Review;->diff(DD)Ljava/lang/String;
    move-result-object v4
    const-string v5, "Mood"
    invoke-direct { v3, v4, v5, v2 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
  .line 54
    const/4 v12, 0
    const/4 v5, 0
  .line 55
    const/4 v4, 0
    const/4 v8, 0
  .line 56
    const-wide/high16 v2, -16400
    const-wide/high16 v6, 16384
  .line 57
    move-object/from16 v0, p0
    iget-object v9, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v9 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v17
    move-wide v10, v2
    move-object v9, v4
    move v13, v12
  :L3
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L14
    invoke-interface/range { v17 .. v17 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
  .line 58
    const/4 v12, 0
    const/4 v4, 0
    move-object v3, v14
  :L4
  .line 59
    move-object/from16 v0, p1
    invoke-virtual { v3, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v18
    if-nez v18, :L9
  .line 60
    iget-object v0, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object/from16 v18, v0
    if-eqz v18, :L8
    iget-object v0, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object/from16 v18, v0
    move-object/from16 v0, v18
    invoke-virtual { v3, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v18
    if-eqz v18, :L8
  :L5
  .line 59
    const-wide/16 v18, 1
    move-wide/from16 v0, v18
    invoke-virtual { v3, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    goto :L4
  :L6
  .line 49
    const-wide/16 v10, 0
    cmpl-double v2, v8, v10
    if-lez v2, :L7
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, " \u00b7 up "
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v8, v9 }, Lapp/personal/habits/Review;->f1(D)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v8, " from last week"
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L0
  :L7
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, " \u00b7 down "
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    neg-double v8, v8
    invoke-static { v8, v9 }, Lapp/personal/habits/Review;->f1(D)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v8, " from last week"
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto/16 :L0
  :L8
  .line 61
    invoke-virtual { v2, v3 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v18
    if-eqz v18, :L5
    invoke-static { v2, v3, v15 }, Lapp/personal/habits/Care;->excused(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v18
    if-nez v18, :L5
    invoke-virtual { v2 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v18
    if-nez v18, :L5
  .line 62
    add-int/lit8 v4, v4, 1
  .line 63
    invoke-virtual { v2, v3 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v18
    if-eqz v18, :L5
    add-int/lit8 v12, v12, 1
    goto :L5
  :L9
  .line 65
    invoke-virtual { v2 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v3
    if-eqz v3, :L56
  .line 66
    move-object/from16 v0, p1
    invoke-static { v2, v0, v15 }, Lapp/personal/habits/Care;->weeks(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v4
  .line 67
    move-object/from16 v0, p1
    invoke-virtual { v2, v0, v15 }, Lapp/personal/habits/Habit;->weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
    move-result-wide v18
    const-wide v20, 4607181518080091934L
    cmpl-double v3, v18, v20
    if-ltz v3, :L13
    const/4 v3, 1
  :L10
  .line 69
    if-eqz v4, :L3
  .line 70
    add-int/2addr v13, v3
  .line 71
    add-int v12, v5, v4
  .line 72
    int-to-double v0, v3
    move-wide/from16 v18, v0
    int-to-double v4, v4
    div-double v4, v18, v4
  .line 73
    cmpl-double v3, v4, v10
    if-lez v3, :L11
    iget-object v9, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    move-wide v10, v4
  :L11
  .line 74
    cmpg-double v3, v4, v6
    if-gez v3, :L55
    iget-object v6, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    move-wide v2, v4
    move-object v8, v6
  :L12
    move-wide v6, v2
    move v5, v12
  .line 75
    goto/16 :L3
  :L13
  .line 67
    const/4 v3, 0
    goto :L10
  :L14
  .line 76
    if-lez v5, :L15
  .line 77
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "flame"
    const-string v4, "Habits kept"
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct { v12 }, Ljava/lang/StringBuilder;-><init>()V
    const-wide/high16 v18, 16473
    int-to-double v0, v13
    move-wide/from16 v20, v0
    mul-double v18, v18, v20
    int-to-double v0, v5
    move-wide/from16 v20, v0
    div-double v18, v18, v20
    invoke-static/range { v18 .. v19 }, Ljava/lang/Math;->round(D)J
    move-result-wide v18
    move-wide/from16 v0, v18
    invoke-virtual { v12, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v12, "% of the time"
    invoke-virtual { v5, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v2, v3, v4, v5 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 78
    if-eqz v9, :L15
    if-eqz v8, :L15
    invoke-virtual { v9, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L15
    cmpl-double v2, v10, v6
    if-lez v2, :L15
  .line 79
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "target"
    const-string v4, "Strongest \u00b7 needs love"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " \u00b7 "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v2, v3, v4, v5 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L15
  .line 82
    const/4 v10, 0
    const/4 v9, 0
    const/4 v8, 0
    const/4 v7, 0
    const/4 v2, 0
  .line 83
    const-wide/16 v4, 0
  .line 84
    new-instance v13, Ljava/util/HashMap;
    invoke-direct { v13 }, Ljava/util/HashMap;-><init>()V
  .line 85
    new-instance v15, Ljava/util/HashMap;
    invoke-direct { v15 }, Ljava/util/HashMap;-><init>()V
    move-object v3, v14
    move v6, v2
  :L16
  .line 86
    move-object/from16 v0, p1
    invoke-virtual { v3, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L30
  .line 87
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v2, v3 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Day;
  .line 88
    if-nez v2, :L18
  :L17
  .line 86
    const-wide/16 v18, 1
    move-wide/from16 v0, v18
    invoke-virtual { v3, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v2
    move-object v3, v2
    goto :L16
  :L18
  .line 89
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v11
    if-eqz v11, :L19
    add-int/lit8 v10, v10, 1
  :L19
  .line 90
    iget-boolean v11, v2, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v11, :L20
    add-int/lit8 v9, v9, 1
  :L20
  .line 91
    iget v11, v2, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v11, :L21
    iget v11, v2, Lapp/personal/habits/Mind$Day;->sleep:I
    int-to-double v0, v11
    move-wide/from16 v18, v0
    add-double v4, v4, v18
    add-int/lit8 v8, v8, 1
  :L21
  .line 92
    iget v11, v2, Lapp/personal/habits/Mind$Day;->outside:I
    if-lez v11, :L22
    iget v11, v2, Lapp/personal/habits/Mind$Day;->outside:I
    add-int/2addr v7, v11
  :L22
  .line 93
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v11
    invoke-interface { v11 }, Ljava/util/List;->size()I
    move-result v11
    add-int/2addr v6, v11
  .line 94
    const/4 v11, 4
    new-array v0, v11, [Ljava/lang/String;
    move-object/from16 v17, v0
    const/4 v11, 0
    iget-object v12, v2, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    aput-object v12, v17, v11
    const/4 v11, 1
    iget-object v12, v2, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    aput-object v12, v17, v11
    const/4 v11, 2
    iget-object v12, v2, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    aput-object v12, v17, v11
    const/4 v11, 3
    iget-object v2, v2, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    aput-object v2, v17, v11
    move-object/from16 v0, v17
    array-length v0, v0
    move/from16 v18, v0
    const/4 v2, 0
    move v12, v2
  :L23
    move/from16 v0, v18
    if-ge v12, v0, :L17
    aget-object v2, v17, v12
  .line 95
    const-string v11, ","
    invoke-virtual { v2, v11 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v19
    move-object/from16 v0, v19
    array-length v0, v0
    move/from16 v20, v0
    const/4 v2, 0
    move v11, v2
  :L24
    move/from16 v0, v20
    if-ge v11, v0, :L29
    aget-object v21, v19, v11
  .line 96
    invoke-virtual/range { v21 .. v21 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    sget-object v22, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    move-object/from16 v0, v22
    invoke-virtual { v2, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v22
  .line 97
    invoke-virtual/range { v22 .. v22 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L25
    invoke-virtual/range { v22 .. v22 }, Ljava/lang/String;->length()I
    move-result v2
    const/16 v23, 40
    move/from16 v0, v23
    if-le v2, v0, :L26
  :L25
  .line 95
    add-int/lit8 v2, v11, 1
    move v11, v2
    goto :L24
  :L26
  .line 98
    move-object/from16 v0, v22
    invoke-interface { v13, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L28
    move-object/from16 v0, v22
    invoke-interface { v13, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    add-int/lit8 v2, v2, 1
  :L27
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    move-object/from16 v0, v22
    invoke-interface { v13, v0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 99
    invoke-virtual/range { v21 .. v21 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    move-object/from16 v0, v22
    invoke-interface { v15, v0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L25
  :L28
  .line 98
    const/4 v2, 1
    goto :L27
  :L29
  .line 94
    add-int/lit8 v2, v12, 1
    move v12, v2
    goto :L23
  :L30
  .line 102
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L31
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L32
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Win;
    iget-object v11, v2, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    invoke-virtual { v11, v14 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v11
    if-nez v11, :L31
    iget-object v2, v2, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L31
    add-int/lit8 v6, v6, 1
    goto :L31
  :L32
  .line 103
    add-int v2, v10, v9
    if-lez v2, :L33
  .line 104
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "notebook"
    const-string v11, "Journal"
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct { v12 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v17, "gratitude "
    move-object/from16 v0, v17
    invoke-virtual { v12, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual { v12, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v10
    const-string v12, " of 7 \u00b7 wind-down "
    invoke-virtual { v10, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    invoke-virtual { v10, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " of 7"
    invoke-virtual { v9, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-direct { v2, v3, v11, v9 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L33
  .line 105
    if-lez v8, :L34
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "moon"
    const-string v9, "Sleep"
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
    int-to-double v0, v8
    move-wide/from16 v18, v0
    div-double v4, v4, v18
    invoke-static { v4, v5 }, Lapp/personal/habits/Review;->f1(D)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " / 5"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct { v2, v3, v9, v4 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L34
  .line 106
    if-lez v7, :L35
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "sun"
    const-string v4, "Outside"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "about "
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    int-to-double v8, v7
    invoke-static { v8, v9 }, Lapp/personal/habits/Habit;->minutes(D)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v2, v3, v4, v5 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L35
  .line 107
    if-lez v6, :L36
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v3, "sparkles"
    const-string v4, "Wins written down"
    invoke-static { v6 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-direct { v2, v3, v4, v5 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L36
  .line 108
    const/4 v2, 0
  .line 109
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v3, v2
  :L37
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L39
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Done;
    iget-object v5, v2, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v5, v14 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L54
    iget-object v2, v2, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L54
    add-int/lit8 v3, v3, 1
    move v2, v3
  :L38
    move v3, v2
    goto :L37
  :L39
  .line 110
    if-lez v3, :L41
    new-instance v4, Lapp/personal/habits/Review$Line;
    const-string v5, "checklist"
    const-string v6, "Checked off"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    const/4 v2, 1
    if-ne v3, v2, :L45
    const-string v2, " task"
  :L40
    invoke-virtual { v7, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v4, v5, v6, v2 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L41
  .line 111
    const/4 v5, 0
  .line 112
    const/4 v4, 1
  .line 113
    invoke-interface { v13 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L42
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L46
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 114
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-gt v3, v4, :L43
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-ne v3, v4, :L53
    if-eqz v5, :L53
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v3, v5 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v3
    if-gez v3, :L53
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    const/4 v7, 1
    if-le v3, v7, :L53
  :L43
  .line 115
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
  .line 116
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
  :L44
    move v4, v2
    move-object v5, v3
  .line 114
    goto :L42
  :L45
  .line 110
    const-string v2, " tasks"
    goto :L40
  :L46
  .line 118
    if-eqz v5, :L47
    new-instance v3, Lapp/personal/habits/Review$Line;
    const-string v6, "tools-kitchen-2"
    const-string v7, "Ate most"
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { v15, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, " ("
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, "\u00d7)"
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v3, v6, v7, v2 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L47
  .line 119
    const/4 v2, 0
  .line 120
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v3 }, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v3, v2
  :L48
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L50
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/time/LocalDate;
    invoke-virtual { v2, v14 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L52
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L52
    add-int/lit8 v3, v3, 1
    move v2, v3
  :L49
    move v3, v2
    goto :L48
  :L50
  .line 121
    if-lez v3, :L51
    new-instance v2, Lapp/personal/habits/Review$Line;
    const-string v4, "battery-2"
    const-string v5, "Low days"
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v4, v5, v3 }, Lapp/personal/habits/Review$Line;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L51
  .line 122
    return-object v16
  :L52
    move v2, v3
    goto :L49
  :L53
    move v2, v4
    move-object v3, v5
    goto :L44
  :L54
    move v2, v3
    goto/16 :L38
  :L55
    move-wide v2, v6
    goto/16 :L12
  :L56
    move v3, v12
    goto/16 :L10
.end method
