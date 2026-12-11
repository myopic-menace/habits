.class public final Lapp/personal/habits/Store$Data;
.super Ljava/lang/Object;
.source "Store.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Store;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Data"
.end annotation

.field public accent:Ljava/lang/String;

.field public final chips:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/lang/String;",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field public dayStart:I

.field public final drills:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<[",
      "Ljava/time/LocalDate;",
      ">;"
    }
  .end annotation
.end field

.field private env:Lapp/personal/habits/Habit$Env;

.field public eveningAt:I

.field public final habits:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/Habit;",
      ">;"
    }
  .end annotation
.end field

.field public final journal:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Day;",
      ">;"
    }
  .end annotation
.end field

.field public final lists:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/TodoList;",
      ">;"
    }
  .end annotation
.end field

.field public final log:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/Mind$Done;",
      ">;"
    }
  .end annotation
.end field

.field public final lowDays:Ljava/util/TreeSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeSet",
      "<",
      "Ljava/time/LocalDate;",
      ">;"
    }
  .end annotation
.end field

.field public final moodTags:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final moods:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Mood;",
      ">;"
    }
  .end annotation
.end field

.field public morningAt:I

.field public final todos:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;"
    }
  .end annotation
.end field

.field public final vacations:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<[",
      "Ljava/time/LocalDate;",
      ">;"
    }
  .end annotation
.end field

.field public weekStart:Ljava/time/DayOfWeek;

.field public final wins:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/Mind$Win;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
  .prologue
    const/4 v1, -1
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 57
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
  .line 58
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
  .line 59
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
  .line 60
    sget-object v0, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
  .line 62
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
  .line 64
    const-string v0, "cyan"
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  .line 66
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
  .line 68
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
  .line 69
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
  .line 71
    new-instance v0, Ljava/util/TreeSet;
    invoke-direct { v0 }, Ljava/util/TreeSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
  .line 73
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
  .line 75
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
  .line 77
    iput v1, p0, Lapp/personal/habits/Store$Data;->morningAt:I
    iput v1, p0, Lapp/personal/habits/Store$Data;->eveningAt:I
  .line 79
    const/16 v0, 180
    iput v0, p0, Lapp/personal/habits/Store$Data;->dayStart:I
  .line 81
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
  .line 83
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    return-void
.end method

.method public chips(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 7
  .prologue
  .line 109
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
  .line 110
    if-nez v0, :L2
  .line 111
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 112
    if-eqz p2, :L1
    array-length v2, p2
    const/4 v1, 0
  :L0
    if-ge v1, v2, :L1
    aget-object v3, p2, v1
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 113
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-virtual { v1, p1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 115
    return-object v0
.end method

.method public copy()Lapp/personal/habits/Store$Data;
  .registers 10
  .prologue
    const/4 v8, 2
    const/4 v7, 1
    const/4 v6, 0
  .line 121
    new-instance v2, Lapp/personal/habits/Store$Data;
    invoke-direct { v2 }, Lapp/personal/habits/Store$Data;-><init>()V
  .line 122
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Lapp/personal/habits/Habit;->copy()Lapp/personal/habits/Habit;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 123
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Lapp/personal/habits/Todo;->copy()Lapp/personal/habits/Todo;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 124
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->copy()Lapp/personal/habits/TodoList;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L4
  :L5
  .line 125
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    iput-object v0, v2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
  .line 126
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    new-array v4, v8, [Ljava/time/LocalDate;
    aget-object v5, v0, v6
    aput-object v5, v4, v6
    aget-object v0, v0, v7
    aput-object v0, v4, v7
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L6
  :L7
  .line 127
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  .line 128
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L8
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    iget-object v4, v2, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Mood;->copy()Lapp/personal/habits/Mind$Mood;
    move-result-object v0
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L8
  :L9
  .line 129
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 130
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L10
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Win;->copy()Lapp/personal/habits/Mind$Win;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L10
  :L11
  .line 131
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0, v1 }, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z
  .line 132
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L12
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    iget-object v4, v2, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Day;->copy()Lapp/personal/habits/Mind$Day;
    move-result-object v0
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L12
  :L13
  .line 133
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L14
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L15
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    iget-object v4, v2, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    new-instance v5, Ljava/util/ArrayList;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-direct { v5, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v4, v1, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L14
  :L15
  .line 134
    iget v0, p0, Lapp/personal/habits/Store$Data;->morningAt:I
    iput v0, v2, Lapp/personal/habits/Store$Data;->morningAt:I
  .line 135
    iget v0, p0, Lapp/personal/habits/Store$Data;->eveningAt:I
    iput v0, v2, Lapp/personal/habits/Store$Data;->eveningAt:I
  .line 136
    iget v0, p0, Lapp/personal/habits/Store$Data;->dayStart:I
    iput v0, v2, Lapp/personal/habits/Store$Data;->dayStart:I
  .line 137
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L16
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L17
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    iget-object v3, v2, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    new-array v4, v8, [Ljava/time/LocalDate;
    aget-object v5, v0, v6
    aput-object v5, v4, v6
    aget-object v0, v0, v7
    aput-object v0, v4, v7
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L16
  :L17
  .line 138
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 139
    return-object v2
.end method

.method public day(Ljava/time/LocalDate;)Lapp/personal/habits/Mind$Day;
  .registers 4
  .prologue
  .line 100
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 101
    if-nez v0, :L0
  .line 102
    new-instance v0, Lapp/personal/habits/Mind$Day;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Day;-><init>()V
  .line 103
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v1, p1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 105
    return-object v0
.end method

.method public doneOn(Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 8
  .prologue
    const/4 v2, 1
  .line 92
    new-instance v1, Ljava/util/LinkedHashMap;
    invoke-direct { v1 }, Ljava/util/LinkedHashMap;-><init>()V
  .line 93
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
    iget-object v4, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { p1, v4 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L0
    iget-object v4, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    iget-object v5, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    invoke-virtual { v1, v5 }, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/lit8 v0, v0, 1
  :L1
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v1, v4, v0 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L2
    move v0, v2
    goto :L1
  :L3
  .line 94
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 95
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    if-le v1, v2, :L6
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v5, " \u00d7"
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L5
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L4
  :L6
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L5
  :L7
  .line 96
    return-object v3
.end method

.method public drill(Ljava/time/LocalDate;)Z
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 86
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    aget-object v4, v0, v2
    invoke-virtual { p1, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
    if-nez v4, :L0
    aget-object v0, v0, v1
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L0
    move v0, v1
  :L1
  .line 87
    return v0
  :L2
    move v0, v2
    goto :L1
.end method

.method public env()Lapp/personal/habits/Habit$Env;
  .registers 2
  .prologue
  .line 192
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->env:Lapp/personal/habits/Habit$Env;
    if-nez v0, :L0
  .line 193
    new-instance v0, Lapp/personal/habits/Store$Data$1;
    invoke-direct { v0, p0 }, Lapp/personal/habits/Store$Data$1;-><init>(Lapp/personal/habits/Store$Data;)V
    iput-object v0, p0, Lapp/personal/habits/Store$Data;->env:Lapp/personal/habits/Habit$Env;
  :L0
  .line 200
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->env:Lapp/personal/habits/Habit$Env;
    return-object v0
.end method

.method public habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
  .registers 5
  .prologue
  .line 150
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
    iget-object v2, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  :L1
  .line 151
    return-object v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
  .registers 5
  .prologue
  .line 160
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    iget-object v2, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  :L1
  .line 161
    return-object v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
  .registers 4
  .prologue
  .line 165
    iget-object v0, p1, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
  .line 166
    if-eqz v0, :L1
  :L0
    return-object v0
  :L1
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    goto :L0
.end method

.method public nextOrder(Ljava/lang/String;)J
  .registers 7
  .prologue
  .line 144
    const-wide/16 v0, 0
  .line 145
    iget-object v2, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move-wide v2, v0
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v1, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
    iget-wide v0, v0, Lapp/personal/habits/Todo;->order:J
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
  :L1
    move-wide v2, v0
    goto :L0
  :L2
  .line 146
    const-wide/16 v0, 1
    add-long/2addr v0, v2
    return-wide v0
  :L3
    move-wide v0, v2
    goto :L1
.end method

.method public onVacation()Z
  .registers 4
  .prologue
    const/4 v1, 1
  .line 176
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    iget-object v2, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    aget-object v0, v0, v1
    if-nez v0, :L1
    move v0, v1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public setVacation(ZLjava/time/LocalDate;)V
  .registers 9
  .prologue
    const/4 v5, 0
    const/4 v4, 1
  .line 180
    invoke-virtual { p0 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v0
    if-ne p1, v0, :L1
  :L0
  .line 188
    return-void
  :L1
  .line 181
    if-eqz p1, :L2
  .line 182
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    const/4 v1, 2
    new-array v1, v1, [Ljava/time/LocalDate;
    aput-object p2, v1, v5
    const/4 v2, 0
    aput-object v2, v1, v4
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 184
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
  .line 185
    const-wide/16 v2, 1
    invoke-virtual { p2, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    aput-object v1, v0, v4
  .line 186
    aget-object v1, v0, v4
    aget-object v0, v0, v5
    invoke-virtual { v1, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :L0
.end method

.method public todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
  .registers 5
  .prologue
  .line 155
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v2, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  :L1
  .line 156
    return-object v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public vacation(Ljava/time/LocalDate;)Z
  .registers 7
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 170
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
  .line 171
    aget-object v4, v0, v2
    invoke-virtual { p1, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
    if-nez v4, :L0
    aget-object v4, v0, v1
    if-eqz v4, :L1
    aget-object v0, v0, v1
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L0
  :L1
    move v0, v1
  :L2
  .line 172
    return v0
  :L3
    move v0, v2
    goto :L2
.end method
