.class public final Lapp/personal/habits/Auto;
.super Ljava/lang/Object;
.source "Auto.java"

.field private final static MOVE_WORDS:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 46
    const/16 v0, 13
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "walk"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "run"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "exercise"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "workout"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "work out"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "gym"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "yoga"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "bike"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "cycle"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "stretch"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "swim"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "lift"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "hike"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Auto;->MOVE_WORDS:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static addTo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 213
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 214
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 215
    return-object p1
  :L1
    const-string v1, ","
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
    move-object p1, v0
    goto :L0
  :L3
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method public static applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .registers 8
  .prologue
    const/4 v1, 0
  .line 140
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
  .line 141
    if-nez v0, :L1
  :L0
  .line 151
    return v1
  :L1
  .line 143
    invoke-static { p0, p1 }, Lapp/personal/habits/Auto;->tagsFor(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/LinkedHashSet;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v2, v1
  :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 144
    iget-object v3, v0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    invoke-virtual { v3, v1 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L2
  .line 145
    iget-object v2, v0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    invoke-virtual { v2, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  .line 146
    const/4 v2, 1
  .line 147
    const-string v3, "Slept well"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L5
    const-string v3, "Slept badly"
  :L3
  .line 148
    if-eqz v3, :L4
    iget-object v5, v0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    invoke-virtual { v5, v3 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L4
    iget-object v5, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v5, v3 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
  :L4
  .line 149
    iget-object v3, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v3, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto :L2
  :L5
  .line 147
    const-string v3, "Slept badly"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
    const-string v3, "Slept well"
    goto :L3
  :L6
    const/4 v3, 0
    goto :L3
  :L7
    move v1, v2
  .line 151
    goto :L0
.end method

.method public static daily(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
  .registers 6
  .prologue
  .line 222
    invoke-static { p0, p1 }, Lapp/personal/habits/Auto;->rollForward(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
  :L0
  .line 223
    invoke-static { p0, p1 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
    move-result v1
    or-int/2addr v0, v1
  .line 224
    const-wide/16 v2, 1
    invoke-virtual { p1, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { p0, v1 }, Lapp/personal/habits/Auto;->applyTags(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
    move-result v1
    or-int/2addr v0, v1
  .line 225
    return v0
  :L1
  .line 222
    const/4 v0, 0
    goto :L0
.end method

.method public static field(Lapp/personal/habits/Mind$Day;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 158
    const/4 v0, -1
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    sparse-switch v1, :L14
  :L0
    packed-switch v0, :L15
  .line 165
    const-string v0, ""
  :L1
    return-object v0
  :L2
  .line 158
    const-string v1, "breakfast"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 0
    goto :L0
  :L3
    const-string v1, "lunch"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
    goto :L0
  :L4
    const-string v1, "dinner"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 2
    goto :L0
  :L5
    const-string v1, "snacks"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 3
    goto :L0
  :L6
    const-string v1, "drinks"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 4
    goto :L0
  :L7
    const-string v1, "favMeal"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 5
    goto :L0
  :L8
  .line 159
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    goto :L1
  :L9
  .line 160
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    goto :L1
  :L10
  .line 161
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    goto :L1
  :L11
  .line 162
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    goto :L1
  :L12
  .line 163
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    goto :L1
  :L13
  .line 164
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
    goto :L1
  .line 158
  :L14
  .sparse-switch
    -1897424421 -> :L2
    -1331696526 -> :L4
    -1323533605 -> :L6
    -1075507842 -> :L7
    -898039323 -> :L5
    103334698 -> :L3
  .end sparse-switch
  :L15
  .packed-switch 0
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method

.method private static varargs has(Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 41
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v1 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
  .line 42
    array-length v3, p1
    move v1, v0
  :L0
    if-ge v1, v3, :L1
    aget-object v4, p1, v1
    invoke-virtual { v2, v4 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L2
    const/4 v0, 1
  :L1
  .line 43
    return v0
  :L2
  .line 42
    add-int/lit8 v1, v1, 1
    goto :L0
.end method

.method public static prefill(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Mind$Day;Ljava/time/LocalDate;)V
  .registers 14
  .prologue
    const/4 v10, 4
    const/4 v9, 3
    const/4 v8, 2
    const/4 v7, 0
    const/4 v6, 1
  .line 60
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 61
    iget-boolean v2, v0, Lapp/personal/habits/Habit;->journal:Z
    if-nez v2, :L0
  .line 62
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "huel"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
    iget v2, p1, Lapp/personal/habits/Mind$Day;->huel:I
    if-gez v2, :L1
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    const-wide/16 v4, 0
    cmpl-double v2, v2, v4
    if-lez v2, :L1
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->round(D)J
    move-result-wide v2
    long-to-int v2, v2
    iput v2, p1, Lapp/personal/habits/Mind$Day;->huel:I
  :L1
  .line 63
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "vegan"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L2
    iget v2, p1, Lapp/personal/habits/Mind$Day;->vegan:I
    if-nez v2, :L2
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L2
  .line 64
    iget-boolean v2, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v2, :L3
  .line 65
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L2
    iput v8, p1, Lapp/personal/habits/Mind$Day;->vegan:I
  :L2
  .line 68
    iget-boolean v2, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v2, :L0
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L0
  .line 69
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "walk"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Walk"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 66
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L2
    iput v6, p1, Lapp/personal/habits/Mind$Day;->vegan:I
    goto :L2
  :L4
  .line 70
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v10, [Ljava/lang/String;
    const-string v4, "workout"
    aput-object v4, v3, v7
    const-string v4, "work out"
    aput-object v4, v3, v6
    const-string v4, "exercise"
    aput-object v4, v3, v8
    const-string v4, "gym"
    aput-object v4, v3, v9
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Workout"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L5
  .line 71
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "run"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Run"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L6
  .line 72
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "yoga"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L7
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Yoga"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L7
  .line 73
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "stretch"
    aput-object v4, v3, v7
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Stretch"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L8
  .line 74
    iget-object v0, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    new-array v2, v8, [Ljava/lang/String;
    const-string v3, "bike"
    aput-object v3, v2, v7
    const-string v3, "cycle"
    aput-object v3, v2, v6
    invoke-static { v0, v2 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Bike"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L9
  .line 77
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L10
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
  .line 78
    iget-object v2, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { p2, v2 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L10
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    new-array v2, v10, [Ljava/lang/String;
    const-string v3, "exercise"
    aput-object v3, v2, v7
    const-string v3, "workout"
    aput-object v3, v2, v6
    const-string v3, "work out"
    aput-object v3, v2, v8
    const-string v3, "gym"
    aput-object v3, v2, v9
    invoke-static { v0, v2 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
    iget-object v0, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "Workout"
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto :L10
  :L11
  .line 79
    return-void
.end method

.method public static pushToHabits(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Mind$Day;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Lapp/personal/habits/Mind$Day;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 15
  .prologue
  .line 86
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 87
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L12
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 88
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->journal:Z
    if-nez v1, :L0
    iget v1, v0, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 2
    if-eq v1, v2, :L0
  .line 89
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v6
  .line 90
    iget-object v1, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v5, 0
    const-string v8, "huel"
    aput-object v8, v2, v5
    invoke-static { v1, v2 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
    iget v1, p1, Lapp/personal/habits/Mind$Day;->huel:I
    if-lez v1, :L2
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v1, :L2
  .line 91
    iget v1, p1, Lapp/personal/habits/Mind$Day;->huel:I
    int-to-double v8, v1
    cmpl-double v1, v8, v6
    if-lez v1, :L1
    iget v1, p1, Lapp/personal/habits/Mind$Day;->huel:I
    int-to-double v8, v1
    invoke-virtual { v0, p2, v8, v9 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
  :L1
  .line 105
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v8
    cmpl-double v1, v8, v6
    if-eqz v1, :L0
    iget-object v0, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 92
    iget-object v1, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v5, 0
    const-string v8, "vegan"
    aput-object v8, v2, v5
    invoke-static { v1, v2 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
  .line 93
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v1, :L3
  .line 94
    iget v1, p1, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v2, 2
    if-ne v1, v2, :L1
    const-wide/high16 v8, 16368
    cmpg-double v1, v6, v8
    if-gez v1, :L1
    const-wide/high16 v8, 16368
    invoke-virtual { v0, p2, v8, v9 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L1
  :L3
  .line 95
    iget v1, p1, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v2, 1
    if-ne v1, v2, :L1
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v1
    if-nez v1, :L1
    const-wide/high16 v8, 16368
    invoke-virtual { v0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v10
    invoke-static { v8, v9, v10, v11 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v8
    invoke-virtual { v0, p2, v8, v9 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L1
  :L4
  .line 96
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v1, :L1
    iget v1, v0, Lapp/personal/habits/Habit;->kind:I
    if-nez v1, :L1
  .line 97
    const/4 v1, 0
  .line 98
    iget-object v2, p1, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-virtual { v2 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v2
    if-nez v2, :L8
  .line 99
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/4 v5, 5
    new-array v5, v5, [Ljava/lang/String;
    const/4 v8, 0
    const-string v9, "meds"
    aput-object v9, v5, v8
    const/4 v8, 1
    const-string v9, "medication"
    aput-object v9, v5, v8
    const/4 v8, 2
    const-string v9, "medicine"
    aput-object v9, v5, v8
    const/4 v8, 3
    const-string v9, "vitamin"
    aput-object v9, v5, v8
    const/4 v8, 4
    const-string v9, "supplement"
    aput-object v9, v5, v8
    invoke-static { v2, v5 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
    const/4 v1, 1
  :L5
  .line 100
    iget-object v2, p1, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-virtual { v2 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v2, v1
  :L6
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L9
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    iget-object v8, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v8 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v8, v1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L13
    const/4 v1, 1
  :L7
    move v2, v1
    goto :L6
  :L8
    move v2, v1
  :L9
  .line 102
    iget-object v1, p1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L10
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L11
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    iget-object v8, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v8, v1 }, Lapp/personal/habits/Auto;->sameThing(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L10
    const/4 v2, 1
    goto :L10
  :L11
  .line 103
    if-eqz v2, :L1
    const-wide/high16 v8, 16368
    cmpg-double v1, v6, v8
    if-gez v1, :L1
    const-wide/high16 v8, 16368
    invoke-static { v6, v7, v8, v9 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v8
    invoke-virtual { v0, p2, v8, v9 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto/16 :L1
  :L12
  .line 107
    return-object v3
  :L13
    move v1, v2
    goto :L7
.end method

.method public static rollForward(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)I
  .registers 8
  .prologue
  .line 28
    const/4 v0, 0
  .line 29
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
    move v1, v0
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 30
    iget-boolean v2, v0, Lapp/personal/habits/Todo;->roll:Z
    if-eqz v2, :L0
    iget-boolean v2, v0, Lapp/personal/habits/Todo;->quest:Z
    if-nez v2, :L0
    iget-object v2, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v4, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v2, v4, :L0
    iget-object v2, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v2, :L0
    iget-object v2, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v2, p1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-eqz v2, :L0
  .line 31
    iget-object v2, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v4, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-ne v2, v4, :L2
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Todo;->firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v2
  :L1
    iput-object v2, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 32
    const-wide/16 v4, 0
    iput-wide v4, v0, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 33
    add-int/lit8 v0, v1, 1
    move v1, v0
  .line 34
    goto :L0
  :L2
    move-object v2, p1
  .line 31
    goto :L1
  :L3
  .line 35
    return v1
.end method

.method static rollable(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
  .registers 7
  .prologue
  .line 230
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L2
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v0
    if-nez v0, :L2
  .line 231
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
    move-result-wide v0
    const-wide/high16 v2, 16368
    cmpl-double v0, v0, v2
    if-gez v0, :L2
  :L0
    iget-wide v0, p0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-gtz v0, :L2
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->inDice()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 1
  :L1
  .line 230
    return v0
  :L2
  .line 231
    const/4 v0, 0
    goto :L1
.end method

.method static rollable(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;)Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 236
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v1
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-nez v1, :L0
    iget-boolean v1, p1, Lapp/personal/habits/Todo;->quest:Z
    if-nez v1, :L1
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 238
    return v0
  :L1
  .line 237
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v1, p2 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    iget-boolean v1, p1, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v1, :L0
  :L2
  .line 238
    invoke-virtual { p1 }, Lapp/personal/habits/Todo;->inDice()Z
    move-result v0
    goto :L0
.end method

.method private static sameThing(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 51
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v2 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v3 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
  .line 52
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L1
  :L0
  .line 55
    return v0
  :L1
  .line 53
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L2
    invoke-virtual { v2, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L3
  :L2
    move v0, v1
    goto :L0
  :L3
  .line 54
    const-string v4, "workout"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
    const/4 v3, 4
    new-array v3, v3, [Ljava/lang/String;
    const-string v4, "workout"
    aput-object v4, v3, v0
    const-string v0, "work out"
    aput-object v0, v3, v1
    const/4 v0, 2
    const-string v1, "exercise"
    aput-object v1, v3, v0
    const/4 v0, 3
    const-string v1, "gym"
    aput-object v1, v3, v0
    invoke-static { v2, v3 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    goto :L0
.end method

.method public static suggestions(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;Ljava/lang/String;I)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/lang/String;",
      "Ljava/time/LocalDate;",
      "Ljava/lang/String;",
      "I)",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 18
  .prologue
  .line 174
    new-instance v4, Ljava/util/HashMap;
    invoke-direct { v4 }, Ljava/util/HashMap;-><init>()V
  .line 175
    new-instance v5, Ljava/util/HashMap;
    invoke-direct { v5 }, Ljava/util/HashMap;-><init>()V
  .line 176
    const/4 v1, 0
  .line 177
    iget-object v2, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v2 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v3, v1
  :L0
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 178
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/time/LocalDate;
    invoke-virtual { v2, p2 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
  .line 179
    add-int/lit8 v2, v3, 1
  .line 180
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    invoke-static { v1, p1 }, Lapp/personal/habits/Auto;->field(Lapp/personal/habits/Mind$Day;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v3, ","
    invoke-virtual { v1, v3 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v7
    array-length v8, v7
    const/4 v1, 0
    move v3, v1
  :L1
    if-ge v3, v8, :L5
    aget-object v1, v7, v3
  .line 181
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
  .line 182
    invoke-virtual { v9 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L2
    invoke-virtual { v9 }, Ljava/lang/String;->length()I
    move-result v1
    const/16 v10, 40
    if-le v1, v10, :L3
  :L2
  .line 180
    add-int/lit8 v1, v3, 1
    move v3, v1
    goto :L1
  :L3
  .line 183
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v9, v1 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v10
  .line 184
    invoke-interface { v4, v10 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [I
  .line 185
    if-nez v1, :L4
    const/4 v1, 2
    new-array v1, v1, [I
    invoke-interface { v4, v10, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
  .line 186
    const/4 v11, 0
    aget v12, v1, v11
    add-int/lit8 v12, v12, 1
    aput v12, v1, v11
  .line 187
    const/4 v11, 1
    aput v2, v1, v11
  .line 188
    invoke-interface { v5, v10, v9 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L5
    move v3, v2
  .line 190
    goto :L0
  :L6
  .line 191
    new-instance v2, Ljava/util/LinkedHashSet;
    invoke-direct { v2 }, Ljava/util/LinkedHashSet;-><init>()V
  .line 192
    const-string v1, ","
    move-object/from16 v0, p3
    invoke-virtual { v0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    array-length v6, v3
    const/4 v1, 0
  :L7
    if-ge v1, v6, :L8
    aget-object v7, v3, v1
    invoke-virtual { v7 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v7, v8 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v2, v7 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L7
  :L8
  .line 193
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface { v4 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v3
    invoke-direct { v1, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 194
    invoke-interface { v1, v2 }, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z
  .line 195
    new-instance v2, Lapp/personal/habits/Auto$1;
    invoke-direct { v2, v4 }, Lapp/personal/habits/Auto$1;-><init>(Ljava/util/Map;)V
    invoke-static { v1, v2 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 203
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 204
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L9
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L10
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 205
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v4
    move/from16 v0, p4
    if-lt v4, v0, :L11
  :L10
  .line 208
    return-object v2
  :L11
  .line 206
    invoke-interface { v5, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L9
.end method

.method public static tagsFor(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 15
  .prologue
    const/4 v12, 2
    const/4 v3, 0
    const/4 v2, 1
  .line 114
    new-instance v5, Ljava/util/LinkedHashSet;
    invoke-direct { v5 }, Ljava/util/LinkedHashSet;-><init>()V
  .line 115
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 116
    if-eqz v0, :L3
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L3
    move v1, v2
  :L0
  .line 117
    iget-object v4, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v4, v1
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
  .line 118
    iget-boolean v7, v1, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v7, :L14
    iget-boolean v7, v1, Lapp/personal/habits/Habit;->journal:Z
    if-nez v7, :L14
    iget-object v7, v1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    sget-object v8, Lapp/personal/habits/Auto;->MOVE_WORDS:[Ljava/lang/String;
    invoke-static { v7, v8 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L14
    invoke-virtual { v1, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v8
    const-wide/16 v10, 0
    cmpl-double v7, v8, v10
    if-lez v7, :L14
    invoke-virtual { v1, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L14
    move v1, v2
  :L2
    move v4, v1
    goto :L1
  :L3
    move v1, v3
  .line 116
    goto :L0
  :L4
  .line 120
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L5
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Done;
  .line 121
    iget-object v7, v1, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { p1, v7 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L5
  .line 122
    add-int/lit8 v3, v3, 1
  .line 123
    iget-object v1, v1, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    sget-object v7, Lapp/personal/habits/Auto;->MOVE_WORDS:[Ljava/lang/String;
    invoke-static { v1, v7 }, Lapp/personal/habits/Auto;->has(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    move v4, v2
    goto :L5
  :L6
  .line 125
    if-eqz v4, :L7
    const-string v1, "Exercised"
    invoke-virtual { v5, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L7
  .line 126
    if-eqz v0, :L8
    iget v1, v0, Lapp/personal/habits/Mind$Day;->sleep:I
    const/4 v4, 4
    if-lt v1, v4, :L8
    const-string v1, "Slept well"
    invoke-virtual { v5, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L8
  .line 127
    if-eqz v0, :L9
    iget v1, v0, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lt v1, v2, :L9
    iget v1, v0, Lapp/personal/habits/Mind$Day;->sleep:I
    if-gt v1, v12, :L9
    const-string v1, "Slept badly"
    invoke-virtual { v5, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L9
  .line 128
    if-eqz v0, :L10
    iget v1, v0, Lapp/personal/habits/Mind$Day;->outside:I
    const/16 v2, 30
    if-lt v1, v2, :L10
    const-string v1, "Outside"
    invoke-virtual { v5, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L10
  .line 129
    if-eqz v0, :L11
    iget-object v0, v0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->size()I
    move-result v0
    if-lt v0, v12, :L11
    const-string v0, "Social"
    invoke-virtual { v5, v0 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L11
  .line 130
    const/4 v0, 5
    if-lt v3, v0, :L12
    const-string v0, "Productive"
    invoke-virtual { v5, v0 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L12
  .line 131
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->drill(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L13
    const-string v0, "Drill"
    invoke-virtual { v5, v0 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L13
  .line 132
    return-object v5
  :L14
    move v1, v4
    goto :L2
.end method
