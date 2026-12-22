.class public final Lapp/personal/habits/Mind;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Mind$Pack;,
    Lapp/personal/habits/Mind$Mood;,
    Lapp/personal/habits/Mind$Insight;,
    Lapp/personal/habits/Mind$Day;,
    Lapp/personal/habits/Mind$DayTest;,
    Lapp/personal/habits/Mind$Entry;,
    Lapp/personal/habits/Mind$Memory;,
    Lapp/personal/habits/Mind$Win;,
    Lapp/personal/habits/Mind$Done;
  }
.end annotation

.field public final static COOKED_NAMES:[Ljava/lang/String;

.field public final static CUSTOM:Lapp/personal/habits/Mind$Pack;

.field public final static DEFAULT_LEARNING:[Ljava/lang/String;

.field public final static DEFAULT_MOVES:[Ljava/lang/String;

.field public final static DEFAULT_TAGS:[Ljava/lang/String;

.field public final static EVENING_OK:Lapp/personal/habits/Mind$DayTest;

.field public final static GRATITUDE:Lapp/personal/habits/Mind$Pack;

.field public final static HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;

.field final static MIN_DAYS:I = 4

.field final static MIN_DIFF:D = 0.4D

.field public final static MOOD_COLORS:[I

.field public final static MOOD_ICONS:[Ljava/lang/String;

.field public final static MOOD_NAMES:[Ljava/lang/String;

.field public final static MORNING_OK:Lapp/personal/habits/Mind$DayTest;

.field public final static OUTSIDE_LABELS:[Ljava/lang/String;

.field public final static OUTSIDE_MINS:[I

.field public final static REFLECT:Lapp/personal/habits/Mind$Pack;

.field public final static SLEEP_NAMES:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 13
  .prologue
    const/4 v12, 5
    const/4 v11, 2
    const/4 v3, 3
    const/4 v7, 1
    const/4 v10, 0
  .line 57
    new-instance v0, Lapp/personal/habits/Mind$Pack;
    const-string v1, "gratitude"
    const-string v2, "Gratitude"
    const/16 v4, 30
    new-array v4, v4, [Ljava/lang/String;
    const-string v5, "Three things you're grateful for today"
    aput-object v5, v4, v10
    const-string v5, "Someone who made your life easier lately"
    aput-object v5, v4, v7
    const-string v5, "Something small that went right"
    aput-object v5, v4, v11
    const-string v5, "A comfort you'd miss if it were gone"
    aput-object v5, v4, v3
    const/4 v5, 4
    const-string v6, "Something about your home you appreciate"
    aput-object v6, v4, v5
    const-string v5, "A skill or ability you're glad you have"
    aput-object v5, v4, v12
    const/4 v5, 6
    const-string v6, "Something you're looking forward to"
    aput-object v6, v4, v5
    const/4 v5, 7
    const-string v6, "A moment from this week you'd keep"
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "Something your body did for you"
    aput-object v6, v4, v5
    const/16 v5, 9
    const-string v6, "A person who taught you something"
    aput-object v6, v4, v5
    const/16 v5, 10
    const-string v6, "Something in nature you noticed"
    aput-object v6, v4, v5
    const/16 v5, 11
    const-string v6, "A problem that's easier than it used to be"
    aput-object v6, v4, v5
    const/16 v5, 12
    const-string v6, "Something one of the cats did"
    aput-object v6, v4, v5
    const/16 v5, 13
    const-string v6, "A food or drink you really enjoyed"
    aput-object v6, v4, v5
    const/16 v5, 14
    const-string v6, "Something at work that went okay"
    aput-object v6, v4, v5
    const/16 v5, 15
    const-string v6, "A tool or app that saves you time"
    aput-object v6, v4, v5
    const/16 v5, 16
    const-string v6, "A memory that still makes you smile"
    aput-object v6, v4, v5
    const/16 v5, 17
    const-string v6, "Something you got to choose today"
    aput-object v6, v4, v5
    const/16 v5, 18
    const-string v6, "A kind thing someone said or did"
    aput-object v6, v4, v5
    const/16 v5, 19
    const-string v6, "Something you learned recently"
    aput-object v6, v4, v5
    const/16 v5, 20
    const-string v6, "A place you're glad exists"
    aput-object v6, v4, v5
    const/16 v5, 21
    const-string v6, "Something you have now that past-you wanted"
    aput-object v6, v4, v5
    const/16 v5, 22
    const-string v6, "A song, show or game you're enjoying"
    aput-object v6, v4, v5
    const/16 v5, 23
    const-string v6, "Something you did for yourself"
    aput-object v6, v4, v5
    const/16 v5, 24
    const-string v6, "A hard thing you got through"
    aput-object v6, v4, v5
    const/16 v5, 25
    const-string v6, "Something ordinary that's actually great"
    aput-object v6, v4, v5
    const/16 v5, 26
    const-string v6, "A way someone showed up for you"
    aput-object v6, v4, v5
    const/16 v5, 27
    const-string v6, "Something that made you laugh"
    aput-object v6, v4, v5
    const/16 v5, 28
    const-string v6, "A freedom you have that others don't"
    aput-object v6, v4, v5
    const/16 v5, 29
    const-string v6, "Something you're proud of, even a little"
    aput-object v6, v4, v5
    const/4 v5, 0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Pack;-><init>(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
    sput-object v0, Lapp/personal/habits/Mind;->GRATITUDE:Lapp/personal/habits/Mind$Pack;
  .line 90
    new-instance v4, Lapp/personal/habits/Mind$Pack;
    const-string v5, "reflect"
    const-string v6, "Reflection"
    const/16 v0, 15
    new-array v8, v0, [Ljava/lang/String;
    const-string v0, "What's taking up the most room in your head right now?"
    aput-object v0, v8, v10
    const-string v0, "What would you tell a friend who had your day?"
    aput-object v0, v8, v7
    const-string v0, "What's one thing in your control this week?"
    aput-object v0, v8, v11
    const-string v0, "What drained you today, and what gave you energy?"
    aput-object v0, v8, v3
    const/4 v0, 4
    const-string v1, "What are you avoiding, and what's the smallest first step?"
    aput-object v1, v8, v0
    const-string v0, "What story are you telling yourself? Is there a fairer version?"
    aput-object v0, v8, v12
    const/4 v0, 6
    const-string v1, "What went better than you expected?"
    aput-object v1, v8, v0
    const/4 v0, 7
    const-string v1, "What do you need more of this week?"
    aput-object v1, v8, v0
    const/16 v0, 8
    const-string v1, "When did you feel most like yourself recently?"
    aput-object v1, v8, v0
    const/16 v0, 9
    const-string v1, "What would make tomorrow 10% easier?"
    aput-object v1, v8, v0
    const/16 v0, 10
    const-string v1, "What's something you're worrying about that might not happen?"
    aput-object v1, v8, v0
    const/16 v0, 11
    const-string v1, "Who would you like to reach out to, and why?"
    aput-object v1, v8, v0
    const/16 v0, 12
    const-string v1, "What did you handle well under pressure?"
    aput-object v1, v8, v0
    const/16 v0, 13
    const-string v1, "What boundary do you need to hold?"
    aput-object v1, v8, v0
    const/16 v0, 14
    const-string v1, "What are you learning about yourself lately?"
    aput-object v1, v8, v0
    const/4 v9, 0
    invoke-direct/range { v4 .. v9 }, Lapp/personal/habits/Mind$Pack;-><init>(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
    sput-object v4, Lapp/personal/habits/Mind;->REFLECT:Lapp/personal/habits/Mind$Pack;
  .line 108
    new-instance v0, Lapp/personal/habits/Mind$Pack;
    const-string v1, ""
    const-string v2, "Plain"
    new-array v4, v10, [Ljava/lang/String;
    const/4 v5, 0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Pack;-><init>(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
    sput-object v0, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
  .line 111
    new-array v0, v11, [Lapp/personal/habits/Mind$Pack;
    sget-object v1, Lapp/personal/habits/Mind;->REFLECT:Lapp/personal/habits/Mind$Pack;
    aput-object v1, v0, v10
    sget-object v1, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
    aput-object v1, v0, v7
    sput-object v0, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
  .line 134
    new-array v0, v12, [Ljava/lang/String;
    const-string v1, "mood-cry"
    aput-object v1, v0, v10
    const-string v1, "mood-sad"
    aput-object v1, v0, v7
    const-string v1, "mood-empty"
    aput-object v1, v0, v11
    const-string v1, "mood-smile"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "mood-happy"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Mind;->MOOD_ICONS:[Ljava/lang/String;
  .line 135
    new-array v0, v12, [Ljava/lang/String;
    const-string v1, "Rough"
    aput-object v1, v0, v10
    const-string v1, "Low"
    aput-object v1, v0, v7
    const-string v1, "Okay"
    aput-object v1, v0, v11
    const-string v1, "Good"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "Great"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
  .line 137
    new-array v0, v12, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/Mind;->MOOD_COLORS:[I
  .line 138
    const/16 v0, 12
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "Slept well"
    aput-object v1, v0, v10
    const-string v1, "Slept badly"
    aput-object v1, v0, v7
    const-string v1, "Exercised"
    aput-object v1, v0, v11
    const-string v1, "Outside"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "Social"
    aput-object v2, v0, v1
    const-string v1, "Alone time"
    aput-object v1, v0, v12
    const/4 v1, 6
    const-string v2, "Drill"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "Gamed a lot"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "Productive"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "Stressed"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "Sick"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "Ate well"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Mind;->DEFAULT_TAGS:[Ljava/lang/String;
  .line 411
    new-array v0, v12, [Ljava/lang/String;
    const-string v1, "None"
    aput-object v1, v0, v10
    const-string v1, "< 15 min"
    aput-object v1, v0, v7
    const-string v1, "15\u201330 min"
    aput-object v1, v0, v11
    const-string v1, "30\u201360 min"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "1 hr +"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Mind;->OUTSIDE_LABELS:[Ljava/lang/String;
  .line 412
    new-array v0, v12, [I
    fill-array-data v0, :L1
    sput-object v0, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
  .line 413
    new-array v0, v12, [Ljava/lang/String;
    const-string v1, "Awful"
    aput-object v1, v0, v10
    const-string v1, "Poor"
    aput-object v1, v0, v7
    const-string v1, "Okay"
    aput-object v1, v0, v11
    const-string v1, "Good"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "Great"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Mind;->SLEEP_NAMES:[Ljava/lang/String;
  .line 414
    new-array v0, v3, [Ljava/lang/String;
    const-string v1, "Home"
    aput-object v1, v0, v10
    const-string v1, "Mix"
    aput-object v1, v0, v7
    const-string v1, "Out"
    aput-object v1, v0, v11
    sput-object v0, Lapp/personal/habits/Mind;->COOKED_NAMES:[Ljava/lang/String;
  .line 415
    const/4 v0, 6
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "Walk"
    aput-object v1, v0, v10
    const-string v1, "Workout"
    aput-object v1, v0, v7
    const-string v1, "Run"
    aput-object v1, v0, v11
    const-string v1, "Bike"
    aput-object v1, v0, v3
    const/4 v1, 4
    const-string v2, "Stretch"
    aput-object v2, v0, v1
    const-string v1, "Yoga"
    aput-object v1, v0, v12
    sput-object v0, Lapp/personal/habits/Mind;->DEFAULT_MOVES:[Ljava/lang/String;
  .line 416
    const/4 v0, 4
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "Chemistry"
    aput-object v1, v0, v10
    const-string v1, "Mandarin"
    aput-object v1, v0, v7
    const-string v1, "Duolingo"
    aput-object v1, v0, v11
    const-string v1, "Reading"
    aput-object v1, v0, v3
    sput-object v0, Lapp/personal/habits/Mind;->DEFAULT_LEARNING:[Ljava/lang/String;
  .line 434
    new-instance v0, Lapp/personal/habits/Mind$2;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$2;-><init>()V
    sput-object v0, Lapp/personal/habits/Mind;->MORNING_OK:Lapp/personal/habits/Mind$DayTest;
  .line 437
    new-instance v0, Lapp/personal/habits/Mind$3;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$3;-><init>()V
    sput-object v0, Lapp/personal/habits/Mind;->EVENING_OK:Lapp/personal/habits/Mind$DayTest;
    return-void
  .line 137
  .line 412
  :L0
  .array-data 4
    -56t -88t -17t -1t
    -24t -69t -60t -1t
    -75t -86t -93t -1t
    -53t -36t -122t -1t
    -14t -28t -88t -1t
  .end array-data
  :L1
  .array-data 4
    0t 0t 0t 0t
    10t 0t 0t 0t
    20t 0t 0t 0t
    45t 0t 0t 0t
    75t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Mood;",
      ">;",
      "Ljava/time/LocalDate;",
      "Ljava/time/LocalDate;",
      ")D"
    }
  .end annotation
  .registers 11
  .prologue
    const/4 v1, 1
  .line 177
    const-wide/16 v2, 0
  .line 178
    const/4 v0, 0
  .line 179
    invoke-virtual { p0, p1, v1, p2, v1 }, Ljava/util/TreeMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/NavigableMap;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v1, v0
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 180
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
    iget v0, v0, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v6, v0
    add-double/2addr v2, v6
  .line 181
    add-int/lit8 v0, v1, 1
    move v1, v0
  .line 182
    goto :L0
  :L1
  .line 183
    if-nez v1, :L3
    const-wide/high16 v0, 32760
  :L2
    return-wide v0
  :L3
    int-to-double v0, v1
    div-double v0, v2, v0
    goto :L2
.end method

.method static fmt(D)Ljava/lang/String;
  .registers 8
  .prologue
  .line 292
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v1, "%.1f pts"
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

.method public static insights(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Mind$Insight;",
      ">;"
    }
  .end annotation
  .registers 20
  .prologue
  .line 204
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct { v12 }, Ljava/util/ArrayList;-><init>()V
  .line 205
    move-object/from16 v0, p0
    iget-object v13, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
  .line 206
    invoke-virtual { v13 }, Ljava/util/TreeMap;->size()I
    move-result v2
    const/16 v3, 8
    if-ge v2, v3, :L1
  :L0
  .line 287
    return-object v12
  :L1
  .line 207
    invoke-virtual/range { p0 .. p0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v7
  .line 208
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v14
  :L2
    invoke-interface { v14 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L12
    invoke-interface { v14 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
  .line 209
    const-wide/16 v10, 0
    const-wide/16 v8, 0
  .line 210
    const/4 v4, 0
    const/4 v3, 0
  .line 211
    invoke-virtual { v13 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface { v5 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v15
    move v5, v3
    move v6, v4
  :L3
    invoke-interface { v15 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v15 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 212
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/time/LocalDate;
  .line 213
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v16
    if-nez v16, :L3
  .line 215
    invoke-virtual { v2, v4 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v16
    if-eqz v16, :L3
    invoke-virtual { v2, v4, v7 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v16
    if-nez v16, :L3
  .line 216
    iget-object v0, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object/from16 v16, v0
    if-eqz v16, :L4
    iget-object v0, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object/from16 v16, v0
    move-object/from16 v0, v16
    invoke-virtual { v4, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v16
    if-nez v16, :L3
  :L4
  .line 217
    invoke-virtual { v2, v4 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v4
  .line 218
    if-eqz v4, :L6
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Mood;
    iget v3, v3, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v10, v10, v16
    add-int/lit8 v4, v6, 1
    move v3, v5
  :L5
    move v5, v3
    move v6, v4
  .line 219
    goto :L3
  :L6
  .line 218
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Mood;
    iget v3, v3, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v8, v8, v16
    add-int/lit8 v3, v5, 1
    move v4, v6
    goto :L5
  :L7
  .line 220
    const/4 v3, 4
    if-lt v6, v3, :L2
    const/4 v3, 4
    if-lt v5, v3, :L2
  .line 221
    int-to-double v0, v6
    move-wide/from16 v16, v0
    div-double v10, v10, v16
    int-to-double v0, v5
    move-wide/from16 v16, v0
    div-double v8, v8, v16
    sub-double v8, v10, v8
  .line 222
    invoke-static { v8, v9 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v10
    const-wide v16, 4600877379321698714L
    cmpg-double v3, v10, v16
    if-ltz v3, :L2
  .line 223
    iget-boolean v3, v2, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v3, :L10
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "days you stay clear of \u201c"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\u201d"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  :L8
  .line 224
    new-instance v4, Lapp/personal/habits/Mind$Insight;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "Mood is "
    invoke-virtual { v3, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static { v8, v9 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v10
    invoke-static { v10, v11 }, Lapp/personal/habits/Mind;->fmt(D)Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v3, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    const-wide/16 v16, 0
    cmpl-double v3, v8, v16
    if-lez v3, :L11
    const-string v3, " higher"
  :L9
    invoke-virtual { v10, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v10, " on "
    invoke-virtual { v3, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    add-int v3, v6, v5
    invoke-direct { v4, v2, v8, v9, v3 }, Lapp/personal/habits/Mind$Insight;-><init>(Ljava/lang/String;DI)V
    invoke-interface { v12, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L2
  :L10
  .line 223
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "days you do \u201c"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\u201d"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L8
  :L11
  .line 224
    const-string v3, " lower"
    goto :L9
  :L12
  .line 227
    new-instance v14, Ljava/util/LinkedHashSet;
    invoke-direct { v14 }, Ljava/util/LinkedHashSet;-><init>()V
  .line 228
    invoke-virtual { v13 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L13
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L14
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Mood;
    iget-object v2, v2, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v14, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    goto :L13
  :L14
  .line 229
    invoke-virtual { v14 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v10
  :L15
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L22
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 230
    const-wide/16 v8, 0
    const-wide/16 v6, 0
  .line 231
    const/4 v5, 0
    const/4 v3, 0
  .line 232
    invoke-virtual { v13 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v4
    invoke-interface { v4 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v11
    move v4, v3
  :L16
    invoke-interface { v11 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L19
    invoke-interface { v11 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Mood;
  .line 233
    iget-object v15, v3, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v15, v2 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v15
    if-eqz v15, :L18
    iget v3, v3, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v8, v8, v16
    add-int/lit8 v5, v5, 1
    move v3, v4
  :L17
    move v4, v3
  .line 234
    goto :L16
  :L18
  .line 233
    iget v3, v3, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v6, v6, v16
    add-int/lit8 v3, v4, 1
    goto :L17
  :L19
  .line 235
    const/4 v3, 4
    if-lt v5, v3, :L15
    const/4 v3, 4
    if-lt v4, v3, :L15
  .line 236
    int-to-double v0, v5
    move-wide/from16 v16, v0
    div-double v8, v8, v16
    int-to-double v0, v4
    move-wide/from16 v16, v0
    div-double v6, v6, v16
    sub-double v6, v8, v6
  .line 237
    invoke-static { v6, v7 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v8
    const-wide v16, 4600877379321698714L
    cmpg-double v3, v8, v16
    if-ltz v3, :L15
  .line 238
    new-instance v4, Lapp/personal/habits/Mind$Insight;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Mood is "
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static { v6, v7 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v8
    invoke-static { v8, v9 }, Lapp/personal/habits/Mind;->fmt(D)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    const-wide/16 v16, 0
    cmpl-double v3, v6, v16
    if-lez v3, :L21
    const-string v3, " higher"
  :L20
    invoke-virtual { v8, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v8, " on \u201c"
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\u201d days"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v4, v2, v6, v7, v5 }, Lapp/personal/habits/Mind$Insight;-><init>(Ljava/lang/String;DI)V
    invoke-interface { v12, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L15
  :L21
    const-string v3, " lower"
    goto :L20
  :L22
  .line 242
    const/16 v2, 8
    new-array v7, v2, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "you got 30+ min outside"
    aput-object v3, v7, v2
    const/4 v2, 1
    const-string v3, "you worked out or ran"
    aput-object v3, v7, v2
    const/4 v2, 2
    const-string v3, "you mostly ate out"
    aput-object v3, v7, v2
    const/4 v2, 3
    const-string v3, "you slept well the night before"
    aput-object v3, v7, v2
    const/4 v2, 4
    const-string v3, "you spent time with your wife"
    aput-object v3, v7, v2
    const/4 v2, 5
    const-string v3, "you made time to learn"
    aput-object v3, v7, v2
    const/4 v2, 6
    const-string v3, "you had caffeine after 2 PM"
    aput-object v3, v7, v2
    const/4 v2, 7
    const-string v3, "you stayed vegan"
    aput-object v3, v7, v2
  .line 244
    const/4 v2, 0
    move v4, v2
  :L23
    array-length v2, v7
    if-ge v4, v2, :L63
  .line 245
    const-wide/16 v10, 0
    const-wide/16 v8, 0
  .line 246
    const/4 v3, 0
    const/4 v2, 0
  .line 247
    invoke-virtual { v13 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface { v5 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v15
    move v5, v2
    move v6, v3
  :L24
    invoke-interface { v15 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L58
    invoke-interface { v15 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 248
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v16
    move-object/from16 v0, v16
    invoke-virtual { v3, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Day;
  .line 249
    if-eqz v3, :L24
    iget-boolean v0, v3, Lapp/personal/habits/Mind$Day;->evening:Z
    move/from16 v16, v0
    if-eqz v16, :L24
  .line 251
    packed-switch v4, :L74
  .line 259
    iget v0, v3, Lapp/personal/habits/Mind$Day;->vegan:I
    move/from16 v16, v0
    if-nez v16, :L54
    const/4 v3, 0
  :L25
  .line 261
    if-eqz v3, :L24
  .line 262
    invoke-virtual { v3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v3
    if-eqz v3, :L57
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Mood;
    iget v2, v2, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v2, v2
    add-double/2addr v10, v2
    add-int/lit8 v3, v6, 1
    move v2, v5
  :L26
    move v5, v2
    move v6, v3
  .line 263
    goto :L24
  :L27
  .line 252
    iget v0, v3, Lapp/personal/habits/Mind$Day;->outside:I
    move/from16 v16, v0
    if-gez v16, :L28
    const/4 v3, 0
    goto :L25
  :L28
    iget v3, v3, Lapp/personal/habits/Mind$Day;->outside:I
    const/16 v16, 30
    move/from16 v0, v16
    if-lt v3, v0, :L30
    const/4 v3, 1
  :L29
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto :L25
  :L30
    const/4 v3, 0
    goto :L29
  :L31
  .line 253
    iget-object v0, v3, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    move-object/from16 v16, v0
    const-string v17, "Workout"
    invoke-virtual/range { v16 .. v17 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v16
    if-nez v16, :L32
    iget-object v3, v3, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v16, "Run"
    move-object/from16 v0, v16
    invoke-virtual { v3, v0 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L34
  :L32
    const/4 v3, 1
  :L33
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto :L25
  :L34
    const/4 v3, 0
    goto :L33
  :L35
  .line 254
    iget v0, v3, Lapp/personal/habits/Mind$Day;->cooked:I
    move/from16 v16, v0
    if-nez v16, :L36
    const/4 v3, 0
    goto :L25
  :L36
    iget v3, v3, Lapp/personal/habits/Mind$Day;->cooked:I
    const/16 v16, 3
    move/from16 v0, v16
    if-ne v3, v0, :L38
    const/4 v3, 1
  :L37
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto :L25
  :L38
    const/4 v3, 0
    goto :L37
  :L39
  .line 255
    iget v0, v3, Lapp/personal/habits/Mind$Day;->sleep:I
    move/from16 v16, v0
    if-nez v16, :L40
    const/4 v3, 0
    goto :L25
  :L40
    iget v3, v3, Lapp/personal/habits/Mind$Day;->sleep:I
    const/16 v16, 4
    move/from16 v0, v16
    if-lt v3, v0, :L42
    const/4 v3, 1
  :L41
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto :L25
  :L42
    const/4 v3, 0
    goto :L41
  :L43
  .line 256
    iget-object v3, v3, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L45
    const/4 v3, 1
  :L44
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto/16 :L25
  :L45
    const/4 v3, 0
    goto :L44
  :L46
  .line 257
    iget-object v0, v3, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    move-object/from16 v16, v0
    invoke-virtual/range { v16 .. v16 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v16
    if-eqz v16, :L47
    iget v3, v3, Lapp/personal/habits/Mind$Day;->learnMin:I
    if-lez v3, :L49
  :L47
    const/4 v3, 1
  :L48
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto/16 :L25
  :L49
    const/4 v3, 0
    goto :L48
  :L50
  .line 258
    iget v0, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    move/from16 v16, v0
    if-gez v16, :L51
    const/4 v3, 0
    goto/16 :L25
  :L51
    iget v0, v3, Lapp/personal/habits/Mind$Day;->caffeine:I
    move/from16 v16, v0
    if-lez v16, :L53
    iget v3, v3, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    const/16 v16, 840
    move/from16 v0, v16
    if-lt v3, v0, :L53
    const/4 v3, 1
  :L52
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto/16 :L25
  :L53
    const/4 v3, 0
    goto :L52
  :L54
  .line 259
    iget v3, v3, Lapp/personal/habits/Mind$Day;->vegan:I
    const/16 v16, 1
    move/from16 v0, v16
    if-ne v3, v0, :L56
    const/4 v3, 1
  :L55
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    goto/16 :L25
  :L56
    const/4 v3, 0
    goto :L55
  :L57
  .line 262
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Mood;
    iget v2, v2, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v2, v2
    add-double/2addr v8, v2
    add-int/lit8 v2, v5, 1
    move v3, v6
    goto/16 :L26
  :L58
  .line 264
    const/4 v2, 4
    if-lt v6, v2, :L59
    const/4 v2, 4
    if-ge v5, v2, :L60
  :L59
  .line 244
    add-int/lit8 v2, v4, 1
    move v4, v2
    goto/16 :L23
  :L60
  .line 265
    int-to-double v2, v6
    div-double v2, v10, v2
    int-to-double v10, v5
    div-double/2addr v8, v10
    sub-double v8, v2, v8
  .line 266
    invoke-static { v8, v9 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v2
    const-wide v10, 4600877379321698714L
    cmpg-double v2, v2, v10
    if-ltz v2, :L59
  .line 267
    new-instance v3, Lapp/personal/habits/Mind$Insight;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "Mood is "
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v8, v9 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v10
    invoke-static { v10, v11 }, Lapp/personal/habits/Mind;->fmt(D)Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    const-wide/16 v16, 0
    cmpl-double v2, v8, v16
    if-lez v2, :L62
    const-string v2, " higher"
  :L61
    invoke-virtual { v10, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v10, " on days "
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v10, v7, v4
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    add-int/2addr v5, v6
    invoke-direct { v3, v2, v8, v9, v5 }, Lapp/personal/habits/Mind$Insight;-><init>(Ljava/lang/String;DI)V
    invoke-interface { v12, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L59
  :L62
    const-string v2, " lower"
    goto :L61
  :L63
  .line 270
    invoke-virtual { v14 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L64
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L71
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 271
    const-wide/16 v10, 0
    const-wide/16 v8, 0
  .line 272
    const/4 v4, 0
    const/4 v3, 0
  .line 273
    invoke-virtual { v13 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface { v5 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v14
    move v5, v3
    move v6, v4
  :L65
    invoke-interface { v14 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L68
    invoke-interface { v14 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 274
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/time/LocalDate;
    const-wide/16 v16, 1
    move-wide/from16 v0, v16
    invoke-virtual { v4, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v4
    invoke-virtual { v13, v4 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Mind$Mood;
  .line 275
    if-eqz v4, :L65
  .line 276
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Mood;
    iget-object v3, v3, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v3, v2 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L67
    iget v3, v4, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v10, v10, v16
    add-int/lit8 v4, v6, 1
    move v3, v5
  :L66
    move v5, v3
    move v6, v4
  .line 277
    goto :L65
  :L67
  .line 276
    iget v3, v4, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-double v0, v3
    move-wide/from16 v16, v0
    add-double v8, v8, v16
    add-int/lit8 v3, v5, 1
    move v4, v6
    goto :L66
  :L68
  .line 278
    const/4 v3, 4
    if-lt v6, v3, :L64
    const/4 v3, 4
    if-lt v5, v3, :L64
  .line 279
    int-to-double v14, v6
    div-double/2addr v10, v14
    int-to-double v4, v5
    div-double v4, v8, v4
    sub-double v4, v10, v4
  .line 280
    invoke-static { v4, v5 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v8
    const-wide/high16 v10, 16352
    cmpg-double v3, v8, v10
    if-ltz v3, :L64
  .line 281
    new-instance v3, Lapp/personal/habits/Mind$Insight;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "The day after \u201c"
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v8, "\u201d, mood tends to be "
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v4, v5 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v8
    invoke-static { v8, v9 }, Lapp/personal/habits/Mind;->fmt(D)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
  .line 282
    const-wide/16 v10, 0
    cmpl-double v2, v4, v10
    if-lez v2, :L70
    const-string v2, " higher"
  :L69
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-wide v8, 4606281698874543309L
    mul-double/2addr v4, v8
    invoke-direct { v3, v2, v4, v5, v6 }, Lapp/personal/habits/Mind$Insight;-><init>(Ljava/lang/String;DI)V
  .line 281
    invoke-interface { v12, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L64
  :L70
  .line 282
    const-string v2, " lower"
    goto :L69
  :L71
  .line 284
    new-instance v2, Lapp/personal/habits/Mind$1;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$1;-><init>()V
    invoke-static { v12, v2 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 287
    invoke-interface { v12 }, Ljava/util/List;->size()I
    move-result v2
    const/16 v3, 8
    if-le v2, v3, :L73
    const/4 v2, 0
    const/16 v3, 8
    invoke-interface { v12, v2, v3 }, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v2
  :L72
    move-object v12, v2
    goto/16 :L0
  :L73
    move-object v2, v12
    goto :L72
  .line 251
  :L74
  .packed-switch 0
    :L27
    :L31
    :L35
    :L39
    :L43
    :L46
    :L50
  .end packed-switch
.end method

.method public static journalStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;Lapp/personal/habits/Mind$DayTest;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Day;",
      ">;",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$DayTest;",
      ")I"
    }
  .end annotation
  .registers 11
  .prologue
    const/4 v3, 0
  .line 422
    invoke-virtual { p0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 431
    return v3
  :L1
    move-object v1, p1
    move v2, v3
    move v4, v3
  :L2
  .line 424
    invoke-virtual { p0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/chrono/ChronoLocalDate;
    invoke-virtual { v1, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L5
  .line 425
    invoke-virtual { p0, v1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 426
    if-eqz v0, :L4
    invoke-interface { p2, v0 }, Lapp/personal/habits/Mind$DayTest;->ok(Lapp/personal/habits/Mind$Day;)Z
    move-result v0
    if-eqz v0, :L4
  .line 427
    add-int/lit8 v4, v4, 1
    move v2, v3
  :L3
  .line 424
    const-wide/16 v6, 1
    invoke-virtual { v1, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    move-object v1, v0
    goto :L2
  :L4
  .line 429
    invoke-virtual { v1, p1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    add-int/lit8 v2, v2, 1
    const/4 v0, 3
    if-lt v2, v0, :L3
  :L5
    move v3, v4
  .line 431
    goto :L0
.end method

.method public static label(Lapp/personal/habits/Mind$Pack;I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 127
    iget-object v0, p0, Lapp/personal/habits/Mind$Pack;->labels:[Ljava/lang/String;
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Mind$Pack;->labels:[Ljava/lang/String;
    array-length v0, v0
    if-ge p1, v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Mind$Pack;->labels:[Ljava/lang/String;
    aget-object v0, v0, p1
  :L0
  .line 129
    return-object v0
  :L1
  .line 128
    sget-object v0, Lapp/personal/habits/Mind;->REFLECT:Lapp/personal/habits/Mind$Pack;
    if-ne p0, v0, :L2
    const-string v0, "Write as much or as little as you like"
    goto :L0
  :L2
  .line 129
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    add-int/lit8 v1, p1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method public static moodColor(I)I
  .registers 4
  .prologue
  .line 160
    sget-object v0, Lapp/personal/habits/Mind;->MOOD_COLORS:[I
    const/4 v1, 1
    const/4 v2, 5
    invoke-static { v2, p0 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    add-int/lit8 v1, v1, -1
    aget v0, v0, v1
    return v0
.end method

.method public static moodStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Mood;",
      ">;",
      "Ljava/time/LocalDate;",
      ")I"
    }
  .end annotation
  .registers 10
  .prologue
    const/4 v3, 0
  .line 165
  .line 166
    invoke-virtual { p0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
    move-object v0, p1
  :L0
    move-object v1, p1
    move v2, v3
    move v4, v3
  :L1
  .line 167
    invoke-virtual { v1, v0 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L5
  .line 168
    invoke-virtual { p0, v1 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L4
  .line 169
    add-int/lit8 v4, v4, 1
    move v2, v3
  :L2
  .line 167
    const-wide/16 v6, 1
    invoke-virtual { v1, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    goto :L1
  :L3
  .line 166
    invoke-virtual { p0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    goto :L0
  :L4
  .line 171
    invoke-virtual { v1, p1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L2
    add-int/lit8 v2, v2, 1
    const/4 v5, 3
    if-lt v2, v5, :L2
  :L5
  .line 173
    return v4
.end method

.method public static onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Lapp/personal/habits/Mind$Memory;
  .registers 13
  .prologue
    const/4 v10, 1
    const v4, -0x3c2b01
    const-wide/16 v8, 1
    const/4 v0, 0
    const/4 v5, 0
  .line 460
    const/4 v1, 5
    new-array v2, v1, [Ljava/time/LocalDate;
    invoke-virtual { p1, v8, v9 }, Ljava/time/LocalDate;->minusYears(J)Ljava/time/LocalDate;
    move-result-object v1
    aput-object v1, v2, v0
    const-wide/16 v6, 6
    invoke-virtual { p1, v6, v7 }, Ljava/time/LocalDate;->minusMonths(J)Ljava/time/LocalDate;
    move-result-object v1
    aput-object v1, v2, v10
    const/4 v1, 2
    const-wide/16 v6, 3
    invoke-virtual { p1, v6, v7 }, Ljava/time/LocalDate;->minusMonths(J)Ljava/time/LocalDate;
    move-result-object v3
    aput-object v3, v2, v1
    const/4 v1, 3
    invoke-virtual { p1, v8, v9 }, Ljava/time/LocalDate;->minusMonths(J)Ljava/time/LocalDate;
    move-result-object v3
    aput-object v3, v2, v1
    const/4 v1, 4
    invoke-virtual { p1, v8, v9 }, Ljava/time/LocalDate;->minusWeeks(J)Ljava/time/LocalDate;
    move-result-object v3
    aput-object v3, v2, v1
  .line 461
    const/4 v1, 5
    new-array v7, v1, [Ljava/lang/String;
    const-string v1, "A year ago today"
    aput-object v1, v7, v0
    const-string v1, "Six months ago"
    aput-object v1, v7, v10
    const/4 v1, 2
    const-string v3, "Three months ago"
    aput-object v3, v7, v1
    const/4 v1, 3
    const-string v3, "A month ago"
    aput-object v3, v7, v1
    const/4 v1, 4
    const-string v3, "A week ago"
    aput-object v3, v7, v1
    move v1, v0
  :L0
  .line 462
    array-length v0, v2
    if-ge v1, v0, :L13
  .line 463
    aget-object v8, v2, v1
  .line 464
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, v8 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    move-object v6, v0
    check-cast v6, Lapp/personal/habits/Mind$Day;
  .line 465
    if-eqz v6, :L4
    iget-object v0, v6, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v0, :L4
    iget-object v0, v6, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
  .line 466
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 467
    iget-object v0, v6, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v0, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L1
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 468
    new-instance v0, Lapp/personal/habits/Mind$Memory;
    aget-object v1, v7, v1
    const-string v2, "Grateful for"
    const v4, -0x450710
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Memory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
  :L3
  .line 483
    return-object v0
  :L4
  .line 470
    if-eqz v6, :L5
    invoke-virtual { v6 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L5
    new-instance v0, Lapp/personal/habits/Mind$Memory;
    aget-object v1, v7, v1
    const-string v2, "Wins"
    invoke-virtual { v6 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v3
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Memory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
    goto :L3
  :L5
  .line 471
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L6
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    move-object v6, v0
    check-cast v6, Lapp/personal/habits/Habit;
  .line 472
    iget-boolean v0, v6, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L6
  .line 473
    iget-object v0, v6, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0, v8 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Entry;
  .line 474
    if-eqz v0, :L6
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v9
    if-nez v9, :L6
  .line 475
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 476
    iget-object v0, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L7
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L7
  :L8
  .line 477
    new-instance v0, Lapp/personal/habits/Mind$Memory;
    aget-object v1, v7, v1
    iget-object v2, v6, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    iget v4, v6, Lapp/personal/habits/Habit;->color:I
    iget-object v5, v6, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Memory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
    goto :L3
  :L9
  .line 479
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 480
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L10
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
    iget-object v9, v0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    invoke-virtual { v8, v9 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :L10
    iget-object v0, v0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L10
  :L11
  .line 481
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L12
    new-instance v0, Lapp/personal/habits/Mind$Memory;
    aget-object v1, v7, v1
    const-string v2, "Wins jar"
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Mind$Memory;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
    goto/16 :L3
  :L12
  .line 462
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto/16 :L0
  :L13
    move-object v0, v5
  .line 483
    goto/16 :L3
.end method

.method public static pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
  .registers 6
  .prologue
  .line 114
    sget-object v2, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v3, v2
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v3, :L3
    aget-object v0, v2, v1
    iget-object v4, v0, Lapp/personal/habits/Mind$Pack;->key:Ljava/lang/String;
    invoke-virtual { v4, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  :L1
  .line 115
    return-object v0
  :L2
  .line 114
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 115
    sget-object v0, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
    goto :L1
.end method

.method public static prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
  .registers 8
  .prologue
  .line 120
    iget-object v0, p0, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    array-length v0, v0
    if-nez v0, :L1
    const-string v0, ""
  :L0
  .line 122
    return-object v0
  :L1
  .line 121
    invoke-virtual { p2 }, Ljava/time/LocalDate;->toEpochDay()J
    move-result-wide v0
    const-wide/16 v2, 7
    mul-long/2addr v2, v0
    if-nez p1, :L3
    const/4 v0, 0
  :L2
    int-to-long v0, v0
    add-long/2addr v0, v2
    iget-object v2, p0, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    array-length v2, v2
    int-to-long v2, v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->floorMod(JJ)J
    move-result-wide v0
    long-to-int v0, v0
  .line 122
    iget-object v1, p0, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    add-int/2addr v0, p3
    iget-object v2, p0, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    array-length v2, v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->floorMod(II)I
    move-result v0
    aget-object v0, v1, v0
    goto :L0
  :L3
  .line 121
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v0
    goto :L2
.end method
