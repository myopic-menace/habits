.class public final Lapp/personal/habits/Md;
.super Ljava/lang/Object;
.source "Md.java"

.field private final static DAY:Ljava/util/regex/Pattern;

.field final static DAYS:Ljava/lang/String; = "<!-- habits-app:days -->"

.field final static HEAD:Ljava/lang/String; = "<!-- habits-app:header -->"

.field final static REWRITE_DAYS:I = 7

.field private final static TITLE:Ljava/time/format/DateTimeFormatter;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 22
    const-string v0, "(?m)^<!-- day:(\\d{4}-\\d{2}-\\d{2}) -->$"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Md;->DAY:Ljava/util/regex/Pattern;
  .line 23
    const-string v0, "EEEE, MMMM d, yyyy"
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-static { v0, v1 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Md;->TITLE:Ljava/time/format/DateTimeFormatter;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static build(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 9
  .prologue
    const/16 v4, 10
  .line 252
    invoke-static { p1 }, Lapp/personal/habits/Md;->parseDays(Ljava/lang/String;)Ljava/util/TreeMap;
    move-result-object v1
  .line 254
    if-nez p2, :L0
    invoke-static { p0, p3 }, Lapp/personal/habits/Md;->firstDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object p2
  :L0
  .line 255
    invoke-virtual { p2, p3 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L6
  .line 256
    const-wide/16 v2, 6
    invoke-virtual { p3, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L3
    const/4 v0, 1
  :L1
  .line 257
    if-nez v0, :L4
    invoke-virtual { v1, p2 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  :L2
  .line 255
    const-wide/16 v2, 1
    invoke-virtual { p2, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object p2
    goto :L0
  :L3
  .line 256
    const/4 v0, 0
    goto :L1
  :L4
  .line 258
    invoke-static { p0, p2 }, Lapp/personal/habits/Md;->day(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v2
  .line 259
    if-eqz v2, :L5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "\n"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, p2, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L5
  .line 260
    if-eqz v0, :L2
    invoke-virtual { v1, p2 }, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L6
  .line 262
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-static { p0, p3 }, Lapp/personal/habits/Md;->header(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 263
    invoke-virtual { v1 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L7
  :L8
  .line 264
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 33
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    const-string v1, "\r"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "\n"
    const-string v2, " / "
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static day(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 22
  .prologue
  .line 55
    invoke-virtual/range { p0 .. p0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v9
  .line 56
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
  .line 57
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Mood;
  .line 58
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v3, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Day;
  .line 59
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 60
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L0
    const-string v4, "low day (only essentials)"
    invoke-interface { v5, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
  .line 61
    invoke-virtual/range { p0 .. p1 }, Lapp/personal/habits/Store$Data;->drill(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L1
    const-string v4, "drill day"
    invoke-interface { v5, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 62
    invoke-virtual/range { p0 .. p1 }, Lapp/personal/habits/Store$Data;->vacation(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L2
    const-string v4, "vacation"
    invoke-interface { v5, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
  .line 63
    if-eqz v2, :L4
  .line 64
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    iget v6, v2, Lapp/personal/habits/Mind$Mood;->score:I
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, "/5 ("
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v6, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget v7, v2, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v7, v7, -1
    aget-object v6, v6, v7
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, ")"
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  .line 65
    iget-object v6, v2, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v6 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v6
    if-nez v6, :L3
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, " \u00b7 "
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v6, v2, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-static { v6 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L3
  .line 66
    const-string v6, "Mood"
    invoke-static { v10, v6, v4 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 67
    const-string v4, "Mood note"
    iget-object v6, v2, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    invoke-static { v10, v4, v6 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L4
  .line 69
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L5
    const-string v4, "Day"
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v10, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L5
  .line 71
    if-eqz v3, :L8
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v4, :L8
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v4 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v4
    if-nez v4, :L8
  .line 72
    const-string v4, "\n**Morning gratitude**"
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 73
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v4, v4, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L6
    const-string v4, " (prompt: "
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v5, v5, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-static { v5 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 41
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L6
  .line 74
    const/16 v4, 10
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 75
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v4, v4, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L7
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L8
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :L7
    const-string v6, "- "
    invoke-virtual { v10, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-static { v4 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v6, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v6, 10
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L7
  :L8
  .line 78
    if-eqz v3, :L32
    iget-boolean v4, v3, Lapp/personal/habits/Mind$Day;->evening:Z
    if-nez v4, :L9
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v4
    if-lez v4, :L32
  :L9
  .line 79
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
  .line 80
    iget v4, v3, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v4, :L10
    const-string v4, "Sleep last night"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    iget v7, v3, Lapp/personal/habits/Mind$Day;->sleep:I
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v7, "/5 ("
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    sget-object v7, Lapp/personal/habits/Mind;->SLEEP_NAMES:[Ljava/lang/String;
    iget v8, v3, Lapp/personal/habits/Mind$Day;->sleep:I
    add-int/lit8 v8, v8, -1
    aget-object v7, v7, v8
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v7, ")"
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L10
  .line 81
    const-string v4, "Breakfast"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 82
    const-string v4, "Lunch"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 83
    const-string v4, "Dinner"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 84
    const-string v4, "Snacks"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 85
    const-string v4, "Drinks"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 86
    const-string v4, "Meal enjoyed most"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 87
    iget v4, v3, Lapp/personal/habits/Mind$Day;->cooked:I
    if-lez v4, :L12
    const-string v5, "Food from"
    iget v4, v3, Lapp/personal/habits/Mind$Day;->cooked:I
    const/4 v7, 1
    if-ne v4, v7, :L22
    const-string v4, "mostly home"
  :L11
    invoke-static { v6, v5, v4 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L12
  .line 88
    iget v4, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-ltz v4, :L15
  .line 89
    const-string v5, "Caffeine"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    iget v7, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    iget v4, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    const/4 v8, 1
    if-ne v4, v8, :L24
    const-string v4, " drink"
  :L13
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    iget v4, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-lez v4, :L25
    iget v4, v3, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    if-ltz v4, :L25
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, ", last at "
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v8, v3, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    invoke-static { v8 }, Lapp/personal/habits/Md;->time(I)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L14
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v6, v5, v4 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L15
  .line 90
    iget v4, v3, Lapp/personal/habits/Mind$Day;->huel:I
    if-ltz v4, :L16
    const-string v4, "Huel shakes"
    iget v5, v3, Lapp/personal/habits/Mind$Day;->huel:I
    invoke-static { v5 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L16
  .line 91
    iget v4, v3, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v5, 1
    if-ne v4, v5, :L17
    const-string v4, "Stayed vegan"
    const-string v5, "yes"
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L17
  .line 92
    iget v4, v3, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v5, 2
    if-ne v4, v5, :L19
    const-string v5, "Stayed vegan"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "slipped"
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L26
    const-string v4, ""
  :L18
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v6, v5, v4 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L19
  .line 93
    const-string v4, "Meds & supplements taken"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 94
    const-string v4, "Movement"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 95
    const-string v4, "Workout notes"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 96
    iget v4, v3, Lapp/personal/habits/Mind$Day;->outside:I
    if-ltz v4, :L28
  .line 97
    const/4 v5, 0
  .line 98
    const/4 v4, 0
  :L20
    sget-object v7, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
    array-length v7, v7
    if-ge v4, v7, :L27
    sget-object v7, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
    aget v7, v7, v4
    iget v8, v3, Lapp/personal/habits/Mind$Day;->outside:I
    if-ne v7, v8, :L21
    move v5, v4
  :L21
    add-int/lit8 v4, v4, 1
    goto :L20
  :L22
  .line 87
    iget v4, v3, Lapp/personal/habits/Mind$Day;->cooked:I
    const/4 v7, 2
    if-ne v4, v7, :L23
    const-string v4, "mix of home and out"
    goto/16 :L11
  :L23
    const-string v4, "mostly eating out"
    goto/16 :L11
  :L24
  .line 89
    const-string v4, " drinks"
    goto/16 :L13
  :L25
    const-string v4, ""
    goto/16 :L14
  :L26
  .line 92
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, " ("
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v8, v3, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    invoke-static { v8 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v8, ")"
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto :L18
  :L27
  .line 99
    const-string v4, "Time outside"
    sget-object v7, Lapp/personal/habits/Mind;->OUTSIDE_LABELS:[Ljava/lang/String;
    aget-object v5, v7, v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L28
  .line 101
    const-string v4, "Wins"
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v5
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 102
    const-string v4, "Small pleasure"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 103
    const-string v4, "Made me laugh"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 104
    const-string v4, "Kindness received"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 105
    const-string v4, "Kindness given"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 106
    const-string v4, "Talked to"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 107
    const-string v4, "Good interaction"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 108
    const-string v4, "Time with wife"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 109
    iget-object v4, v3, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    invoke-static { v4 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v4
  .line 110
    iget v5, v3, Lapp/personal/habits/Mind$Day;->learnMin:I
    if-lez v5, :L30
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L35
    const-string v4, ""
  :L29
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "about "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v5, v3, Lapp/personal/habits/Mind$Day;->learnMin:I
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " min"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L30
  .line 111
    const-string v5, "Learning & hobbies"
    invoke-static { v6, v5, v4 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 112
    const-string v4, "What I worked on"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 113
    const-string v4, "Notes"
    iget-object v5, v3, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    invoke-static { v6, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 114
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L32
  .line 115
    const-string v4, "\n**Evening wind-down**"
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-boolean v4, v3, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v4, :L36
    const-string v4, ""
  :L31
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 10
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L32
  .line 119
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct { v12 }, Ljava/util/ArrayList;-><init>()V
    new-instance v13, Ljava/util/ArrayList;
    invoke-direct { v13 }, Ljava/util/ArrayList;-><init>()V
  .line 120
    const/4 v4, 0
  .line 121
    move-object/from16 v0, p0
    iget-object v5, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v14
    move v6, v4
  :L33
    invoke-interface { v14 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L49
    invoke-interface { v14 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Habit;
  .line 122
    iget-object v5, v4, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    if-eqz v5, :L34
    iget-object v5, v4, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object/from16 v0, p1
    invoke-virtual { v0, v5 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L33
  :L34
  .line 123
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L33
  .line 124
    iget-object v5, v4, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v5 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 125
    move-object/from16 v0, p1
    invoke-virtual { v4, v0, v9 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v5
    if-eqz v5, :L37
  .line 126
    invoke-interface { v13, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L33
  :L35
  .line 110
    const-string v4, " \u00b7 "
    goto/16 :L29
  :L36
  .line 115
    const-string v4, " (not finished)"
    goto :L31
  :L37
  .line 129
    iget-boolean v5, v4, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v5, :L39
  .line 130
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L38
  .line 131
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " (slipped "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v4
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "\u00d7)"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface { v12, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 132
    const/4 v4, 1
    move v6, v4
    goto :L33
  :L38
  .line 134
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " (clean)"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface { v11, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L33
  :L39
  .line 137
    iget-boolean v5, v4, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v5, :L40
    iget-object v5, v4, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v5, v0 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L40
  .line 138
    iget-object v5, v4, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v5, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lapp/personal/habits/Mind$Entry;
  .line 139
    iget-object v5, v5, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
  .line 140
    invoke-virtual { v5 }, Ljava/lang/String;->isEmpty()Z
    move-result v8
    if-nez v8, :L40
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v8, ": \""
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v7, "\""
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    move-object v7, v5
  :L40
  .line 142
    iget v5, v4, Lapp/personal/habits/Habit;->kind:I
    if-nez v5, :L45
    invoke-virtual { v4 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v16
    const-wide/high16 v18, 16368
    cmpl-double v5, v16, v18
    if-lez v5, :L44
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, " ("
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v8
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v8, "/"
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v4 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v16
    move-wide/from16 v0, v16
    double-to-int v8, v0
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v8, ")"
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    move-object v8, v5
  :L41
  .line 144
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v16
    const-wide/16 v18, 0
    cmpl-double v5, v16, v18
    if-lez v5, :L59
    const/4 v5, 1
  :L42
  .line 145
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v6
    if-eqz v6, :L47
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v16
    const-wide/16 v18, 0
    cmpl-double v6, v16, v18
    if-lez v6, :L47
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface { v11, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L43
    move v6, v5
  .line 149
    goto/16 :L33
  :L44
  .line 142
    const-string v5, ""
    move-object v8, v5
    goto :L41
  :L45
  .line 143
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v16
    const-wide/16 v18, 0
    cmpl-double v5, v16, v18
    if-lez v5, :L46
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, " ("
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v16
    move-wide/from16 v0, v16
    invoke-virtual { v4, v0, v1 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v8, ")"
    invoke-virtual { v5, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    move-object v8, v5
    goto :L41
  :L46
    const-string v5, ""
    move-object v8, v5
    goto :L41
  :L47
  .line 146
    invoke-virtual { v4 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v6
    if-eqz v6, :L48
  .line 147
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v16
    const-wide/16 v18, 0
    cmpl-double v4, v16, v18
    if-lez v4, :L43
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface { v11, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L43
  :L48
  .line 148
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-interface { v12, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L43
  :L49
  .line 150
    invoke-interface { v11 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-eqz v4, :L50
    invoke-interface { v12 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L51
  :L50
  .line 151
    const-string v4, "\n**Habits**\n"
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 152
    const-string v4, "Done"
    invoke-static { v11 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v10, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 153
    const-string v4, "Not done"
    invoke-static { v12 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v10, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 154
    const-string v4, "Paused"
    invoke-static { v13 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v10, v4, v5 }, Lapp/personal/habits/Md;->item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  :L51
  .line 156
    invoke-virtual/range { p0 .. p1 }, Lapp/personal/habits/Store$Data;->doneOn(Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v5
  .line 157
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L52
    const-string v4, "\n**Checked off**\n- "
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static { v5 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v7, 10
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L52
  .line 158
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct { v7 }, Ljava/util/ArrayList;-><init>()V
  .line 159
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v8
  :L53
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L54
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Mind$Win;
    iget-object v9, v4, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    move-object/from16 v0, p1
    invoke-virtual { v0, v9 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :L53
    iget-object v4, v4, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    invoke-interface { v7, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L53
  :L54
  .line 160
    invoke-interface { v7 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L55
    const-string v4, "\n**Added to the wins jar**\n- "
    invoke-virtual { v10, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static { v7 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v8, 10
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L55
  .line 162
    if-nez v2, :L58
    if-eqz v3, :L56
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Day;->isEmpty()Z
    move-result v2
    if-eqz v2, :L58
  :L56
    if-nez v6, :L58
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L58
    invoke-interface { v7 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L58
    const/4 v2, 0
  :L57
  .line 163
    return-object v2
  :L58
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "<!-- day:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " -->\n## "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    sget-object v3, Lapp/personal/habits/Md;->TITLE:Ljava/time/format/DateTimeFormatter;
    move-object/from16 v0, p1
    invoke-virtual { v0, v3 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v10 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "^\n+"
    const-string v5, ""
    invoke-virtual { v3, v4, v5 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L57
  :L59
    move v5, v6
    goto/16 :L42
.end method

.method static firstDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/time/LocalDate;
  .registers 8
  .prologue
    const-wide/16 v4, 5
    const/4 v2, 0
  .line 269
  .line 270
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L8
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L8
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    move-object v1, v0
  :L0
  .line 271
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    move-object v1, v0
  :L1
  .line 272
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
    iget-object v1, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
  :L2
  .line 273
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
    move-object v2, v1
  :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-object v1, v0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v1 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v1
    if-nez v1, :L7
    iget-object v1, v0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v1 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-virtual { v1, v2 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v1
    if-eqz v1, :L7
    iget-object v0, v0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    move-object v1, v0
  :L4
    move-object v2, v1
    goto :L3
  :L5
  .line 274
    invoke-virtual { p1, v4, v5 }, Ljava/time/LocalDate;->minusYears(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L6
    invoke-virtual { p1, v4, v5 }, Ljava/time/LocalDate;->minusYears(J)Ljava/time/LocalDate;
    move-result-object v2
  :L6
  .line 275
    return-object v2
  :L7
    move-object v1, v2
    goto :L4
  :L8
    move-object v1, p1
    goto/16 :L0
.end method

.method static header(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 16
  .prologue
  .line 169
    invoke-virtual { p0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v2
  .line 170
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
  .line 171
    const-string v0, "# Habits journal\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "<!-- habits-app:header -->"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 172
    const-string v0, "> Written automatically by Ev's Habits app (Android). One section per day is added at the bottom and kept forever until he resets the file; the part above \"Days\" is rewritten on every export. Mood and sleep are rated 1 (worst) to 5 (best). \"Low day\" means he chose to do only the essentials; \"drill day\" is military reserve duty. Habits marked paused didn't count that day. Use this to spot patterns and suggest changes that would help.\n\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 177
    const-string v0, "Last updated: "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lapp/personal/habits/Md;->TITLE:Ljava/time/format/DateTimeFormatter;
    invoke-virtual { p1, v1 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\n\n"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 178
    const-string v0, "## Habits right now\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 179
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    const-string v0, "- (none)\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
  .line 180
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 181
    const-string v1, "- "
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v4, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v4 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, " \u2014 "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v4, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Habit;->scheduleText(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 182
    invoke-virtual { v0, p1, v2 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v1
    invoke-virtual { v0, p1, v2 }, Lapp/personal/habits/Habit;->rate(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v4
  .line 183
    const-string v5, " \u00b7 streak "
    invoke-virtual { v8, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const/16 v6, 32
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Habit;->unit(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 184
    if-ltz v4, :L3
    const-string v1, " \u00b7 "
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "% over the last "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v1
    if-eqz v1, :L5
    const-string v1, "12 weeks"
  :L2
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
  .line 185
    iget-boolean v0, v0, Lapp/personal/habits/Habit;->essential:Z
    if-eqz v0, :L4
    const-string v0, " \u00b7 essential"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 186
    const/16 v0, 10
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L1
  :L5
  .line 184
    const-string v1, "30 days"
    goto :L2
  :L6
  .line 188
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 189
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-boolean v3, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v3, :L7
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-static { v4 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " ("
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget v0, v0, Lapp/personal/habits/Todo;->doneCount:I
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "\u00d7 total)"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L7
  :L8
  .line 190
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L9
    const-string v0, "- Side quests (optional, no due date): "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v1 }, Lapp/personal/habits/Md;->join(Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L9
  .line 192
    const-string v0, "\n## Last 30 days at a glance\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 193
    const-wide/16 v0, 29
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v9
  .line 194
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-static { v0, v9, p1 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v0
  .line 195
    iget-object v2, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    const/4 v3, 1
    const/4 v4, 1
    invoke-virtual { v2, v9, v3, p1, v4 }, Ljava/util/TreeMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/NavigableMap;->size()I
    move-result v2
  .line 196
    invoke-static { v0, v1 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v3
    if-nez v3, :L10
    const-string v3, "- Mood average: "
    invoke-virtual { v8, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v5, "%.1f"
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    const/4 v7, 0
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v0
    aput-object v0, v6, v7
    invoke-static { v4, v5, v6 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/5 over "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 197
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " check-ins\n"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L10
  .line 198
    const/4 v6, 0
    const/4 v5, 0
    const/4 v7, 0
    const/4 v4, 0
  .line 199
    const-wide/16 v0, 0
  .line 200
    iget-object v2, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    const/4 v3, 1
    const/4 v10, 1
    invoke-virtual { v2, v9, v3, p1, v10 }, Ljava/util/TreeMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/NavigableMap;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v10
    move-wide v2, v0
  :L11
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L15
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 201
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v1 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v1
    if-eqz v1, :L12
    add-int/lit8 v6, v6, 1
  :L12
  .line 202
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    iget-boolean v1, v1, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v1, :L13
    add-int/lit8 v5, v5, 1
  :L13
  .line 203
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    iget v1, v1, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v1, :L28
  .line 204
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->sleep:I
    int-to-double v0, v0
    add-double/2addr v0, v2
  .line 205
    add-int/lit8 v4, v4, 1
  :L14
    move-wide v2, v0
  .line 207
    goto :L11
  :L15
  .line 208
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0 }, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;
    move-result-object v10
    move v1, v7
  :L16
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L18
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0, v9 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v7
    if-nez v7, :L27
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L27
    add-int/lit8 v1, v1, 1
    move v0, v1
  :L17
    move v1, v0
    goto :L16
  :L18
  .line 209
    const-string v0, "- Morning gratitude: "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, " of 30 days \u00b7 evening wind-down: "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, " of 30\n"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 210
    if-lez v4, :L19
    const-string v0, "- Sleep average: "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v6, "%.1f"
    const/4 v7, 1
    new-array v7, v7, [Ljava/lang/Object;
    const/4 v10, 0
    int-to-double v12, v4
    div-double/2addr v2, v12
    invoke-static { v2, v3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v2
    aput-object v2, v7, v10
    invoke-static { v5, v6, v7 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "/5\n"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L19
  .line 211
    if-lez v1, :L20
    const-string v0, "- Low days: "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L20
  .line 212
    const/4 v0, 0
  .line 213
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v1, v0
  :L21
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L23
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
    iget-object v3, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v3, v9 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L26
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L26
    add-int/lit8 v1, v1, 1
    move v0, v1
  :L22
    move v1, v0
    goto :L21
  :L23
  .line 214
    const-string v0, "- Tasks and side quests checked off: "
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 215
    invoke-static { p0, p1 }, Lapp/personal/habits/Mind;->insights(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
  .line 216
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L25
  .line 217
    const-string v1, "- Patterns the app noticed (from his own check-ins, not proof):\n"
    invoke-virtual { v8, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 218
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L24
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L25
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Insight;
    const-string v2, "  - "
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v0, v0, Lapp/personal/habits/Mind$Insight;->text:Ljava/lang/String;
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v2, 10
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L24
  :L25
  .line 220
    const-string v0, "\n## Days\n"
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "<!-- habits-app:days -->"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 221
    invoke-virtual { v8 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L26
    move v0, v1
    goto :L22
  :L27
    move v0, v1
    goto/16 :L17
  :L28
    move-wide v0, v2
    goto/16 :L14
.end method

.method private static item(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 37
    if-eqz p2, :L0
    invoke-virtual { p2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 39
    return-void
  :L1
  .line 38
    const-string v0, "- "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ": "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p2 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L0
.end method

.method private static join(Ljava/lang/Iterable;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable",
      "<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 5
  .prologue
  .line 42
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 43
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 44
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L0
  .line 45
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L1
    const-string v3, ", "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 46
    invoke-static { v0 }, Lapp/personal/habits/Md;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L0
  :L2
  .line 48
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static parseDays(Ljava/lang/String;)Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 10
  .prologue
    const/4 v7, 1
    const/4 v2, 0
  .line 228
    new-instance v3, Ljava/util/TreeMap;
    invoke-direct { v3 }, Ljava/util/TreeMap;-><init>()V
  .line 229
    if-nez p0, :L1
    move-object v0, v3
  :L0
  .line 244
    return-object v0
  :L1
  .line 230
    const-string v0, "<!-- habits-app:days -->"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v0
  .line 231
    if-ltz v0, :L2
    const-string v1, "<!-- habits-app:days -->"
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L2
  .line 232
    sget-object v0, Lapp/personal/habits/Md;->DAY:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 233
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 234
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  :L3
  .line 235
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :L4
  .line 236
    new-array v1, v7, [I
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v6
    aput v6, v1, v2
    invoke-interface { v4, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 237
    invoke-virtual { v0, v7 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-interface { v5, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L4
    move v1, v2
  :L5
  .line 239
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L8
  .line 240
    invoke-interface { v4, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [I
    aget v6, v0, v2
    add-int/lit8 v0, v1, 1
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v7
    if-ge v0, v7, :L7
    add-int/lit8 v0, v1, 1
    invoke-interface { v4, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [I
    aget v0, v0, v2
  :L6
  .line 241
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, v6, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    const-string v6, "\\s+$"
    const-string v8, ""
    invoke-virtual { v0, v6, v8 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "\n\n"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
  .line 242
    invoke-interface { v5, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v3, v0, v6 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 239
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L5
  :L7
  .line 240
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    goto :L6
  :L8
    move-object v0, v3
  .line 244
    goto/16 :L0
.end method

.method static time(I)Ljava/lang/String;
  .registers 6
  .prologue
    const/16 v1, 12
  .line 28
    div-int/lit8 v0, p0, 60
    rem-int/lit8 v2, v0, 24
    rem-int/lit8 v3, p0, 60
  .line 29
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    rem-int/lit8 v0, v2, 12
    if-nez v0, :L3
    move v0, v1
  :L0
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, ":"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v0, 10
    if-ge v3, v0, :L4
    const-string v0, "0"
  :L1
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    if-ge v2, v1, :L5
    const-string v0, " AM"
  :L2
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L3
    rem-int/lit8 v0, v2, 12
    goto :L0
  :L4
    const-string v0, ""
    goto :L1
  :L5
    const-string v0, " PM"
    goto :L2
.end method
