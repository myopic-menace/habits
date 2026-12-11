.class public final Lapp/personal/habits/Habit;
.super Ljava/lang/Object;
.source "Habit.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Habit$Env;
  }
.end annotation

.field public final static AFTERNOON:I = 2

.field public final static AMOUNT:I = 1

.field public final static ANYTIME:I = 0

.field public final static CHECK:I = 0

.field private final static EPS:D = 1.0E-9D

.field public final static EVENING:I = 3

.field public final static EVERY_DAY:I = 0

.field public final static MORNING:I = 1

.field public final static PER_WEEK:I = 2

.field public final static TIMER:I = 2

.field public final static WEEKDAYS:I = 1

.field public final static WEEK_TOTAL:I = 3

.field public avoid:Z

.field public breath:Z

.field public color:I

.field public created:Ljava/time/LocalDate;

.field public dayMask:I

.field public dice:I

.field public drill:Z

.field public emoji:Ljava/lang/String;

.field public final entries:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Entry;",
      ">;"
    }
  .end annotation
.end field

.field public essential:Z

.field public gentle:Z

.field public goal:D

.field public icon:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public journal:Z

.field public kind:I

.field public limit:I

.field public lines:I

.field private live:D

.field private liveDay:Ljava/time/LocalDate;

.field private memoBest:I

.field private memoDay:Ljava/time/LocalDate;

.field private memoEnv:Lapp/personal/habits/Habit$Env;

.field private memoMod:I

.field private memoRate:I

.field private memoStreak:I

.field private mod:I

.field public nag:I

.field public name:Ljava/lang/String;

.field public pack:Ljava/lang/String;

.field public pattern:I

.field public perDay:I

.field public perWeek:I

.field public final reminders:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field public sched:I

.field public final skips:Ljava/util/TreeSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeSet",
      "<",
      "Ljava/time/LocalDate;",
      ">;"
    }
  .end annotation
.end field

.field public step:D

.field public timerStart:J

.field public tod:I

.field public unit:Ljava/lang/String;

.field public final values:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 7
  .prologue
    const/4 v5, 3
    const/4 v4, -1
    const-wide/high16 v2, 16368
    const/4 v1, 0
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 24
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
  .line 26
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  .line 31
    iput v1, p0, Lapp/personal/habits/Habit;->limit:I
  .line 32
    iput v1, p0, Lapp/personal/habits/Habit;->kind:I
  .line 33
    iput v1, p0, Lapp/personal/habits/Habit;->sched:I
  .line 35
    const/16 v0, 127
    iput v0, p0, Lapp/personal/habits/Habit;->dayMask:I
  .line 37
    iput v5, p0, Lapp/personal/habits/Habit;->perWeek:I
  .line 39
    const/4 v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->perDay:I
  .line 41
    iput-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
  .line 43
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  .line 45
    iput-wide v2, p0, Lapp/personal/habits/Habit;->step:D
  .line 46
    iput v1, p0, Lapp/personal/habits/Habit;->tod:I
  .line 48
    iput v1, p0, Lapp/personal/habits/Habit;->nag:I
  .line 50
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
  .line 51
    new-instance v0, Ljava/util/TreeSet;
    invoke-direct { v0 }, Ljava/util/TreeSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
  .line 53
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
  .line 59
    iput v5, p0, Lapp/personal/habits/Habit;->lines:I
  .line 60
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
  .line 61
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
  .line 68
    iput v1, p0, Lapp/personal/habits/Habit;->pattern:I
  .line 90
    iput v4, p0, Lapp/personal/habits/Habit;->memoMod:I
    iput v4, p0, Lapp/personal/habits/Habit;->memoBest:I
    const/4 v0, -2
    iput v0, p0, Lapp/personal/habits/Habit;->memoRate:I
    return-void
.end method

.method public static bit(Ljava/time/DayOfWeek;)I
  .registers 3
  .prologue
  .line 178
    const/4 v0, 1
    invoke-virtual { p0 }, Ljava/time/DayOfWeek;->getValue()I
    move-result v1
    add-int/lit8 v1, v1, -1
    shl-int/2addr v0, v1
    return v0
.end method

.method private computeBest(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 13
  .prologue
    const-wide/16 v8, 1
    const/4 v2, 0
  .line 335
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v4
  .line 337
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L3
  .line 338
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v5
  .line 339
    invoke-static { v4, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v0
    move v1, v2
    move v3, v2
  :L0
    invoke-virtual { v0, v5 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v6
    if-nez v6, :L11
  .line 340
    invoke-virtual { p0, v0, p2, v4 }, Lapp/personal/habits/Habit;->weekResult(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Ljava/time/LocalDate;)I
    move-result v6
  .line 341
    if-lez v6, :L2
  .line 342
    add-int/lit8 v3, v3, 1
  .line 343
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(II)I
    move-result v1
  :L1
  .line 339
    invoke-virtual { v0, v8, v9 }, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L2
  .line 344
    if-gez v6, :L1
    invoke-virtual { v0, v5 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :L1
    move v3, v2
    goto :L1
  :L3
    move-object v0, v4
    move v1, v2
    move v3, v2
    move v5, v2
  :L4
  .line 349
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
    if-nez v4, :L10
  .line 350
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L12
    invoke-virtual { p0, v0, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v4
    if-eqz v4, :L6
    move v4, v5
  :L5
  .line 349
    invoke-virtual { v0, v8, v9 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    move v5, v4
    goto :L4
  :L6
  .line 351
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L7
  .line 352
    add-int/lit8 v5, v5, 1
  .line 354
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v3
    move v1, v2
    move v4, v5
    goto :L5
  :L7
  .line 355
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L8
    iget-boolean v4, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v4, :L12
  :L8
  .line 356
    iget-boolean v4, p0, Lapp/personal/habits/Habit;->gentle:Z
    if-eqz v4, :L9
    iget-boolean v4, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v4, :L9
    add-int/lit8 v1, v1, 1
    const/4 v4, 3
    if-ge v1, v4, :L9
    move v4, v5
    goto :L5
  :L9
    move v1, v2
    move v4, v2
  .line 358
    goto :L5
  :L10
    move v1, v3
  :L11
  .line 361
    return v1
  :L12
    move v4, v5
    goto :L5
.end method

.method private computeRate(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 11
  .prologue
    const/4 v3, 0
  .line 372
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v4
  .line 374
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L6
  .line 375
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v5
    move v2, v3
    move v0, v3
    move v1, v3
  :L0
  .line 376
    const/16 v3, 12
    if-ge v2, v3, :L1
  .line 377
    int-to-long v6, v2
    invoke-virtual { v5, v6, v7 }, Ljava/time/LocalDate;->minusWeeks(J)Ljava/time/LocalDate;
    move-result-object v3
  .line 378
    const-wide/16 v6, 6
    invoke-virtual { v3, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v6
    invoke-virtual { v6, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v6
    if-eqz v6, :L3
  :L1
  .line 395
    if-nez v0, :L11
    const/4 v0, -1
  :L2
    return v0
  :L3
  .line 379
    invoke-virtual { p0, v3, p2, v4 }, Lapp/personal/habits/Habit;->weekResult(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Ljava/time/LocalDate;)I
    move-result v3
  .line 380
    if-eqz v3, :L4
    if-gez v3, :L5
    if-nez v2, :L5
  :L4
  .line 376
    add-int/lit8 v3, v2, 1
    move v2, v3
    goto :L0
  :L5
  .line 381
    add-int/lit8 v0, v0, 1
  .line 382
    if-lez v3, :L4
    add-int/lit8 v1, v1, 1
    goto :L4
  :L6
    move v2, v3
    move v0, v3
    move v1, v3
  :L7
  .line 385
    const/16 v3, 30
    if-ge v2, v3, :L1
  .line 386
    int-to-long v6, v2
    invoke-virtual { p1, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v3
  .line 387
    invoke-virtual { v3, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L1
  .line 388
    invoke-virtual { p0, v3 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L8
    invoke-virtual { p0, v3, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v5
    if-eqz v5, :L9
  :L8
  .line 385
    add-int/lit8 v2, v2, 1
    goto :L7
  :L9
  .line 389
    invoke-virtual { p0, v3 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v3
  .line 390
    if-nez v3, :L10
    if-nez v2, :L10
    iget-boolean v5, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v5, :L8
  :L10
  .line 391
    add-int/lit8 v0, v0, 1
  .line 392
    if-eqz v3, :L8
    add-int/lit8 v1, v1, 1
    goto :L8
  :L11
  .line 395
    const/high16 v2, 17096
    int-to-float v1, v1
    mul-float/2addr v1, v2
    int-to-float v0, v0
    div-float v0, v1, v0
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    goto :L2
.end method

.method private computeStreak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 13
  .prologue
    const-wide/16 v8, 1
    const/4 v2, 0
  .line 303
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v4
  .line 305
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L4
  .line 306
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    move-object v0, v1
  :L0
  .line 307
    const-wide/16 v6, 6
    invoke-virtual { v0, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L3
  .line 308
    invoke-virtual { p0, v0, p2, v4 }, Lapp/personal/habits/Habit;->weekResult(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Ljava/time/LocalDate;)I
    move-result v3
  .line 309
    if-lez v3, :L2
    add-int/lit8 v2, v2, 1
  :L1
  .line 307
    invoke-virtual { v0, v8, v9 }, Ljava/time/LocalDate;->minusWeeks(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L2
  .line 310
    if-gez v3, :L1
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L1
  :L3
  .line 325
    return v2
  :L4
    move-object v0, p1
    move v1, v2
    move v3, v2
  :L5
  .line 315
    invoke-virtual { v0, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-nez v5, :L10
  .line 316
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L6
    invoke-virtual { p0, v0, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v5
    if-eqz v5, :L7
  :L6
  .line 315
    invoke-virtual { v0, v8, v9 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L5
  :L7
  .line 317
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L8
  .line 318
    add-int/lit8 v3, v3, 1
    move v1, v2
  .line 319
    goto :L6
  :L8
  .line 320
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L9
    iget-boolean v5, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v5, :L6
  :L9
  .line 321
    iget-boolean v5, p0, Lapp/personal/habits/Habit;->gentle:Z
    if-eqz v5, :L10
    iget-boolean v5, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v5, :L10
    add-int/lit8 v1, v1, 1
    const/4 v5, 3
    if-lt v1, v5, :L6
  :L10
    move v2, v3
  .line 325
    goto :L3
.end method

.method public static dayName(Ljava/time/DayOfWeek;)Ljava/lang/String;
  .registers 3
  .prologue
  .line 477
    sget-object v0, Ljava/time/format/TextStyle;->SHORT:Ljava/time/format/TextStyle;
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Ljava/time/DayOfWeek;->getDisplayName(Ljava/time/format/TextStyle;Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static daysText(ILjava/time/DayOfWeek;)Ljava/lang/String;
  .registers 6
  .prologue
  .line 481
    const/16 v0, 127
    if-ne p0, v0, :L1
    const-string v0, "Every day"
  :L0
  .line 492
    return-object v0
  :L1
  .line 482
    const/16 v0, 31
    if-ne p0, v0, :L2
    const-string v0, "Weekdays"
    goto :L0
  :L2
  .line 483
    const/16 v0, 96
    if-ne p0, v0, :L3
    const-string v0, "Weekends"
    goto :L0
  :L3
  .line 484
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 485
    const/4 v0, 0
  :L4
    const/4 v2, 7
    if-ge v0, v2, :L7
  .line 486
    int-to-long v2, v0
    invoke-virtual { p1, v2, v3 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v2
  .line 487
    invoke-static { v2 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v3
    and-int/2addr v3, p0
    if-eqz v3, :L6
  .line 488
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L5
    const-string v3, ", "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 489
    invoke-static { v2 }, Lapp/personal/habits/Habit;->dayName(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 485
    add-int/lit8 v0, v0, 1
    goto :L4
  :L7
  .line 492
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method static inDice(IZ)Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 75
    if-eq p0, v0, :L0
    if-nez p0, :L1
    if-nez p1, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private mask()I
  .registers 2
  .prologue
  .line 230
    iget v0, p0, Lapp/personal/habits/Habit;->dayMask:I
    if-nez v0, :L1
    const/16 v0, 127
  :L0
    return v0
  :L1
    iget v0, p0, Lapp/personal/habits/Habit;->dayMask:I
    goto :L0
.end method

.method private memo(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .registers 5
  .prologue
  .line 158
    iget-object v0, p0, Lapp/personal/habits/Habit;->memoDay:Ljava/time/LocalDate;
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Habit;->memoEnv:Lapp/personal/habits/Habit$Env;
    if-ne p2, v0, :L1
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    iget v1, p0, Lapp/personal/habits/Habit;->memoMod:I
    if-ne v0, v1, :L1
  :L0
  .line 165
    return-void
  :L1
  .line 159
    iput-object p1, p0, Lapp/personal/habits/Habit;->memoDay:Ljava/time/LocalDate;
  .line 160
    iput-object p2, p0, Lapp/personal/habits/Habit;->memoEnv:Lapp/personal/habits/Habit$Env;
  .line 161
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    iput v0, p0, Lapp/personal/habits/Habit;->memoMod:I
  .line 162
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->computeStreak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Habit;->memoStreak:I
  .line 163
    const/4 v0, -1
    iput v0, p0, Lapp/personal/habits/Habit;->memoBest:I
  .line 164
    const/4 v0, -2
    iput v0, p0, Lapp/personal/habits/Habit;->memoRate:I
    goto :L0
.end method

.method public static minutes(D)Ljava/lang/String;
  .registers 8
  .prologue
    const-wide/16 v4, 60
  .line 431
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
  .line 432
    cmp-long v2, v0, v4
    if-gez v2, :L1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "m"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 434
    return-object v0
  :L1
  .line 433
    div-long v2, v0, v4
    rem-long/2addr v0, v4
  .line 434
    const-wide/16 v4, 0
    cmp-long v4, v0, v4
    if-nez v4, :L2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "h"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "h "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "m"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method public static num(D)Ljava/lang/String;
  .registers 8
  .prologue
    const/4 v4, 0
  .line 424
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    long-to-double v0, v0
    sub-double v0, p0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4572414629676717179L
    cmpg-double v0, v0, v2
    if-gez v0, :L1
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 427
    return-object v0
  :L1
  .line 425
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v1, "%.2f"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v3
    aput-object v3, v2, v4
    invoke-static { v0, v1, v2 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 426
    const-string v1, "0"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v4, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method public static todName(I)Ljava/lang/String;
  .registers 2
  .prologue
  .line 468
    packed-switch p0, :L4
  .line 472
    const-string v0, "Anytime"
  :L0
    return-object v0
  :L1
  .line 469
    const-string v0, "Morning"
    goto :L0
  :L2
  .line 470
    const-string v0, "Afternoon"
    goto :L0
  :L3
  .line 471
    const-string v0, "Evening"
    goto :L0
  .line 468
  :L4
  .packed-switch 1
    :L1
    :L2
    :L3
  .end packed-switch
.end method

.method public static weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
  .registers 3
  .prologue
  .line 245
    invoke-interface { p1 }, Lapp/personal/habits/Habit$Env;->weekStart()Ljava/time/DayOfWeek;
    move-result-object v0
    invoke-static { v0 }, Ljava/time/temporal/TemporalAdjusters;->previousOrSame(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->with(Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDate;
    move-result-object v0
    return-object v0
.end method

.method public addRaw(Ljava/time/LocalDate;D)V
  .registers 8
  .prologue
  .line 132
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Double;
  .line 133
    iget-object v2, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    if-nez v0, :L1
    const-wide/16 v0, 0
  :L0
    add-double/2addr v0, p2
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v0
    invoke-virtual { v2, p1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 134
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->mod:I
  .line 135
    return-void
  :L1
  .line 133
    invoke-virtual { v0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    goto :L0
.end method

.method public best(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 4
  .prologue
  .line 329
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->memo(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .line 330
    iget v0, p0, Lapp/personal/habits/Habit;->memoBest:I
    if-gez v0, :L0
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->computeBest(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Habit;->memoBest:I
  :L0
  .line 331
    iget v0, p0, Lapp/personal/habits/Habit;->memoBest:I
    return v0
.end method

.method public clearValues()V
  .registers 2
  .prologue
  .line 152
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
  .line 153
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->mod:I
  .line 154
    return-void
.end method

.method public complete(Ljava/time/LocalDate;)Z
  .registers 10
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const-wide v6, 4472406533629990549L
  .line 219
    iget-boolean v2, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v2, :L2
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    iget v4, p0, Lapp/personal/habits/Habit;->limit:I
    int-to-double v4, v4
    add-double/2addr v4, v6
    cmpg-double v2, v2, v4
    if-gtz v2, :L1
  :L0
  .line 221
    return v0
  :L1
    move v0, v1
  .line 219
    goto :L0
  :L2
  .line 220
    iget v2, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v3, 3
    if-ne v2, v3, :L3
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    cmpl-double v2, v2, v6
    if-gtz v2, :L0
    move v0, v1
    goto :L0
  :L3
  .line 221
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v4
    sub-double/2addr v4, v6
    cmpl-double v2, v2, v4
    if-gez v2, :L0
    move v0, v1
    goto :L0
.end method

.method public copy()Lapp/personal/habits/Habit;
  .registers 6
  .prologue
  .line 94
    new-instance v2, Lapp/personal/habits/Habit;
    invoke-direct { v2 }, Lapp/personal/habits/Habit;-><init>()V
  .line 95
    iget-object v0, p0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 96
    iget-object v0, p0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 97
    iget-object v0, p0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
  .line 98
    iget-object v0, p0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  .line 99
    iget v0, p0, Lapp/personal/habits/Habit;->color:I
    iput v0, v2, Lapp/personal/habits/Habit;->color:I
  .line 100
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->avoid:Z
  .line 101
    iget v0, p0, Lapp/personal/habits/Habit;->limit:I
    iput v0, v2, Lapp/personal/habits/Habit;->limit:I
  .line 102
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    iput v0, v2, Lapp/personal/habits/Habit;->kind:I
  .line 103
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    iput v0, v2, Lapp/personal/habits/Habit;->sched:I
  .line 104
    iget v0, p0, Lapp/personal/habits/Habit;->dayMask:I
    iput v0, v2, Lapp/personal/habits/Habit;->dayMask:I
  .line 105
    iget v0, p0, Lapp/personal/habits/Habit;->perWeek:I
    iput v0, v2, Lapp/personal/habits/Habit;->perWeek:I
  .line 106
    iget v0, p0, Lapp/personal/habits/Habit;->perDay:I
    iput v0, v2, Lapp/personal/habits/Habit;->perDay:I
  .line 107
    iget-wide v0, p0, Lapp/personal/habits/Habit;->goal:D
    iput-wide v0, v2, Lapp/personal/habits/Habit;->goal:D
  .line 108
    iget-object v0, p0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  .line 109
    iget-wide v0, p0, Lapp/personal/habits/Habit;->step:D
    iput-wide v0, v2, Lapp/personal/habits/Habit;->step:D
  .line 110
    iget v0, p0, Lapp/personal/habits/Habit;->tod:I
    iput v0, v2, Lapp/personal/habits/Habit;->tod:I
  .line 111
    iget v0, p0, Lapp/personal/habits/Habit;->nag:I
    iput v0, v2, Lapp/personal/habits/Habit;->nag:I
  .line 112
    iget-object v0, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    iget-object v1, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0, v1 }, Ljava/util/TreeMap;->putAll(Ljava/util/Map;)V
  .line 113
    iget-object v0, v2, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    iget-object v1, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, v1 }, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z
  .line 114
    iget-object v0, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 115
    iget-object v0, p0, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    iput-object v0, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
  .line 116
    iget-wide v0, p0, Lapp/personal/habits/Habit;->timerStart:J
    iput-wide v0, v2, Lapp/personal/habits/Habit;->timerStart:J
  .line 117
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->journal:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->journal:Z
  .line 118
    iget v0, p0, Lapp/personal/habits/Habit;->lines:I
    iput v0, v2, Lapp/personal/habits/Habit;->lines:I
  .line 119
    iget-object v0, p0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    iput-object v0, v2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
  .line 120
    iget-object v0, p0, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    iget-object v4, v2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->copy()Lapp/personal/habits/Mind$Entry;
    move-result-object v0
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
  .line 121
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->gentle:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->gentle:Z
  .line 122
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->essential:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->essential:Z
  .line 123
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->breath:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->breath:Z
  .line 124
    iget v0, p0, Lapp/personal/habits/Habit;->pattern:I
    iput v0, v2, Lapp/personal/habits/Habit;->pattern:I
  .line 125
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->drill:Z
    iput-boolean v0, v2, Lapp/personal/habits/Habit;->drill:Z
  .line 126
    iget v0, p0, Lapp/personal/habits/Habit;->dice:I
    iput v0, v2, Lapp/personal/habits/Habit;->dice:I
  .line 127
    return-object v2
.end method

.method public count(Ljava/time/LocalDate;)I
  .registers 4
  .prologue
  .line 199
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    long-to-int v0, v0
    return v0
.end method

.method public dayProgress(Ljava/time/LocalDate;)D
  .registers 8
  .prologue
    const-wide/high16 v0, 16368
    const-wide/16 v2, 0
  .line 269
    iget-boolean v4, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v4, :L2
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L1
  :L0
  .line 271
    return-wide v0
  :L1
    move-wide v0, v2
  .line 269
    goto :L0
  :L2
  .line 270
    iget v4, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v5, 3
    if-ne v4, v5, :L3
    move-wide v0, v2
    goto :L0
  :L3
  .line 271
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v4
    div-double/2addr v2, v4
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v0
    goto :L0
.end method

.method public dayTarget()D
  .registers 5
  .prologue
    const-wide/16 v0, 0
  .line 187
    iget-boolean v2, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v2, :L1
  :L0
  .line 189
    return-wide v0
  :L1
  .line 188
    iget v2, p0, Lapp/personal/habits/Habit;->kind:I
    if-nez v2, :L3
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L2
    const-wide/high16 v0, 16368
    goto :L0
  :L2
    const/4 v0, 1
    iget v1, p0, Lapp/personal/habits/Habit;->perDay:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-double v0, v0
    goto :L0
  :L3
  .line 189
    iget v2, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v3, 3
    if-eq v2, v3, :L0
    const-wide v0, 4472406533629990549L
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
    goto :L0
.end method

.method public daysDone(Ljava/time/LocalDate;)I
  .registers 6
  .prologue
    const/4 v1, 0
  .line 400
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L2
  .line 402
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
  :L0
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L4
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L1
    add-int/lit8 v1, v1, 1
  :L1
    const-wide/16 v2, 1
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L2
  .line 406
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L3
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L3
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
  .line 407
    return v1
.end method

.method public doneInWeek(Ljava/time/LocalDate;)I
  .registers 6
  .prologue
    const/4 v2, 0
  .line 249
    move v1, v2
    move v0, v2
  :L0
  .line 250
    const/4 v2, 7
    if-ge v1, v2, :L2
    int-to-long v2, v1
    invoke-virtual { p1, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { p0, v2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L1
    add-int/lit8 v0, v0, 1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 251
    return v0
.end method

.method public excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
  .registers 4
  .prologue
  .line 234
    iget-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    invoke-interface { p2, p1 }, Lapp/personal/habits/Habit$Env;->vacation(Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->essential:Z
    if-nez v0, :L0
    invoke-interface { p2, p1 }, Lapp/personal/habits/Habit$Env;->lowDay(Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L1
  :L0
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->drill:Z
    if-eqz v0, :L3
    invoke-interface { p2, p1 }, Lapp/personal/habits/Habit$Env;->drill(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L3
  :L1
    const/4 v0, 1
  :L2
    return v0
  :L3
    const/4 v0, 0
    goto :L2
.end method

.method public floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
  .registers 4
  .prologue
  .line 239
    iget-object v0, p0, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    if-eqz v0, :L3
    iget-object v0, p0, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    move-object v1, v0
  :L0
  .line 240
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    move-object v1, v0
  :L1
  .line 241
    invoke-virtual { v1, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L4
  :L2
    return-object p1
  :L3
    move-object v1, p1
  .line 239
    goto :L0
  :L4
    move-object p1, v1
  .line 241
    goto :L2
.end method

.method public fmt(D)Ljava/lang/String;
  .registers 6
  .prologue
  .line 439
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 2
    if-ne v0, v1, :L1
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->minutes(D)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 441
    return-object v0
  :L1
  .line 440
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 1
    if-ne v0, v1, :L2
    iget-object v0, p0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
  .line 441
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method public goalText()Ljava/lang/String;
  .registers 5
  .prologue
  .line 445
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L2
    iget v0, p0, Lapp/personal/habits/Habit;->lines:I
    const/4 v1, 1
    if-ne v0, v1, :L1
    const-string v0, "Write a little"
  :L0
  .line 447
    return-object v0
  :L1
  .line 445
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Write "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->lines:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " lines"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
  .line 446
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-nez v0, :L3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lapp/personal/habits/Habit;->perDay:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u00d7 a day"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 447
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v2, 3
    if-ne v0, v2, :L5
    const-string v0, " a week"
  :L4
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L5
    const-string v0, " a day"
    goto :L4
.end method

.method public inDice()Z
  .registers 3
  .prologue
  .line 71
    iget v1, p0, Lapp/personal/habits/Habit;->dice:I
    iget-object v0, p0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-static { v1, v0 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public rate(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 5
  .prologue
  .line 366
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->memo(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .line 367
    iget v0, p0, Lapp/personal/habits/Habit;->memoRate:I
    const/4 v1, -2
    if-ne v0, v1, :L0
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->computeRate(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Habit;->memoRate:I
  :L0
  .line 368
    iget v0, p0, Lapp/personal/habits/Habit;->memoRate:I
    return v0
.end method

.method public scheduleText(Ljava/time/DayOfWeek;)Ljava/lang/String;
  .registers 6
  .prologue
    const/4 v3, 2
    const/4 v2, 1
  .line 451
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L2
    iget v0, p0, Lapp/personal/habits/Habit;->limit:I
    if-nez v0, :L1
    const-string v0, "Avoid"
  :L0
  .line 464
    return-object v0
  :L1
  .line 451
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Avoid \u00b7 up to "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->limit:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " a day"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
  .line 453
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L3
  .line 454
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->goalText()Ljava/lang/String;
    move-result-object v0
  .line 455
    iget v1, p0, Lapp/personal/habits/Habit;->sched:I
    if-ne v1, v2, :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " \u00b7 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-direct { p0 }, Lapp/personal/habits/Habit;->mask()I
    move-result v1
    invoke-static { v1, p1 }, Lapp/personal/habits/Habit;->daysText(ILjava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 458
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    if-ne v0, v3, :L7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u00d7 a week"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
  .line 461
    iget v1, p0, Lapp/personal/habits/Habit;->sched:I
    if-eq v1, v3, :L5
    iget v1, p0, Lapp/personal/habits/Habit;->perDay:I
    if-le v1, v2, :L5
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " \u00b7 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->perDay:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u00d7 a day"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L5
  .line 462
    iget-boolean v1, p0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v1, :L6
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Journal \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L6
  .line 463
    iget-boolean v1, p0, Lapp/personal/habits/Habit;->gentle:Z
    if-eqz v1, :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " \u00b7 gentle"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L7
  .line 459
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    if-ne v0, v2, :L8
    invoke-direct { p0 }, Lapp/personal/habits/Habit;->mask()I
    move-result v0
    invoke-static { v0, p1 }, Lapp/personal/habits/Habit;->daysText(ILjava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v0
    goto :L4
  :L8
  .line 460
    const-string v0, "Every day"
    goto :L4
.end method

.method public scheduled(Ljava/time/LocalDate;)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 225
    iget-boolean v1, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v1, :L0
    iget v1, p0, Lapp/personal/habits/Habit;->sched:I
    if-ne v1, v0, :L0
    invoke-direct { p0 }, Lapp/personal/habits/Habit;->mask()I
    move-result v1
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v2
    and-int/2addr v1, v2
    if-eqz v1, :L1
  :L0
  .line 226
    return v0
  :L1
  .line 225
    const/4 v0, 0
    goto :L0
.end method

.method public setLive(Ljava/time/LocalDate;D)V
  .registers 8
  .prologue
  .line 139
    if-nez p1, :L0
    const-wide/16 p2, 0
  :L0
  .line 140
    iget-object v0, p0, Lapp/personal/habits/Habit;->liveDay:Ljava/time/LocalDate;
    invoke-static { p1, v0 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-wide v0, p0, Lapp/personal/habits/Habit;->live:D
    sub-double v0, p2, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4517329193108106637L
    cmpg-double v0, v0, v2
    if-gez v0, :L2
  :L1
  .line 144
    return-void
  :L2
  .line 141
    iput-object p1, p0, Lapp/personal/habits/Habit;->liveDay:Ljava/time/LocalDate;
  .line 142
    iput-wide p2, p0, Lapp/personal/habits/Habit;->live:D
  .line 143
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->mod:I
    goto :L1
.end method

.method public setValue(Ljava/time/LocalDate;D)V
  .registers 8
  .prologue
  .line 203
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->mod:I
  .line 204
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L0
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-nez v0, :L0
    invoke-static { p2, p3 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    long-to-double v0, v0
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->min(DD)D
    move-result-wide p2
  :L0
  .line 205
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L1
    invoke-static { p2, p3 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    const-wide/16 v2, 99
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v0
    long-to-double p2, v0
  :L1
  .line 206
    const-wide v0, 4472406533629990549L
    cmpg-double v0, p2, v0
    if-gtz v0, :L3
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 211
    return-void
  :L3
  .line 208
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 209
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L2
    iget-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z
    goto :L2
.end method

.method public slipped(Ljava/time/LocalDate;)Z
  .registers 8
  .prologue
  .line 214
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L1
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v0
    iget v2, p0, Lapp/personal/habits/Habit;->limit:I
    int-to-double v2, v2
    const-wide v4, 4472406533629990549L
    add-double/2addr v2, v4
    cmpl-double v0, v0, v2
    if-lez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
  .registers 4
  .prologue
  .line 298
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/Habit;->memo(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .line 299
    iget v0, p0, Lapp/personal/habits/Habit;->memoStreak:I
    return v0
.end method

.method public toggleSkip(Ljava/time/LocalDate;)V
  .registers 3
  .prologue
  .line 147
    iget-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
  :L0
  .line 148
    iget v0, p0, Lapp/personal/habits/Habit;->mod:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lapp/personal/habits/Habit;->mod:I
  .line 149
    return-void
.end method

.method public total()D
  .registers 6
  .prologue
  .line 411
    const-wide/16 v0, 0
  .line 412
    iget-object v2, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v2 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move-wide v2, v0
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Double;
    invoke-virtual { v0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    add-double/2addr v0, v2
    move-wide v2, v0
    goto :L0
  :L1
  .line 413
    return-wide v2
.end method

.method public unit(I)Ljava/lang/String;
  .registers 4
  .prologue
    const/4 v1, 1
  .line 417
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L2
    if-ne p1, v1, :L1
    const-string v0, "week"
  :L0
  .line 418
    return-object v0
  :L1
  .line 417
    const-string v0, "weeks"
    goto :L0
  :L2
  .line 418
    if-ne p1, v1, :L3
    const-string v0, "day"
    goto :L0
  :L3
    const-string v0, "days"
    goto :L0
.end method

.method public value(Ljava/time/LocalDate;)D
  .registers 8
  .prologue
    const-wide/16 v2, 0
  .line 193
    iget-object v0, p0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Double;
  .line 194
    if-nez v0, :L2
    move-wide v0, v2
  :L0
  .line 195
    iget-wide v4, p0, Lapp/personal/habits/Habit;->live:D
    cmpl-double v2, v4, v2
    if-lez v2, :L1
    iget-object v2, p0, Lapp/personal/habits/Habit;->liveDay:Ljava/time/LocalDate;
    invoke-virtual { p1, v2 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
    iget-wide v2, p0, Lapp/personal/habits/Habit;->live:D
    add-double/2addr v0, v2
  :L1
    return-wide v0
  :L2
  .line 194
    invoke-virtual { v0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    goto :L0
.end method

.method public weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
  .registers 11
  .prologue
    const-wide/high16 v6, 16368
  .line 262
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v0
  .line 263
    iget v1, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v2, 3
    if-ne v1, v2, :L1
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v0
    const-wide v2, 4472406533629990549L
    iget-wide v4, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v2
    div-double/2addr v0, v2
    invoke-static { v6, v7, v0, v1 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v0
  :L0
  .line 264
    return-wide v0
  :L1
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v0
    int-to-double v0, v0
    const/4 v2, 1
    iget v3, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    int-to-double v2, v2
    div-double/2addr v0, v2
    invoke-static { v6, v7, v0, v1 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v0
    goto :L0
.end method

.method weekResult(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Ljava/time/LocalDate;)I
  .registers 15
  .prologue
    const/4 v10, 7
    const/4 v3, -1
    const-wide v8, 4472406533629990549L
    const/4 v1, 1
    const/4 v2, 0
  .line 276
    move v4, v2
    move v0, v2
  :L0
  .line 277
    if-ge v4, v10, :L3
  .line 278
    int-to-long v6, v4
    invoke-virtual { p1, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v5
  .line 279
    invoke-virtual { v5, p3 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v6
    if-nez v6, :L1
    invoke-virtual { p0, v5, p2 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v5
    if-eqz v5, :L2
  :L1
    add-int/lit8 v0, v0, 1
  :L2
  .line 277
    add-int/lit8 v4, v4, 1
    goto :L0
  :L3
  .line 281
    iget v4, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v5, 3
    if-ne v4, v5, :L8
  .line 282
    iget-wide v4, p0, Lapp/personal/habits/Habit;->goal:D
    rsub-int/lit8 v0, v0, 7
    int-to-double v6, v0
    mul-double/2addr v4, v6
    const-wide/high16 v6, 16412
    div-double/2addr v4, v6
  .line 283
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v6
  .line 284
    cmpg-double v0, v4, v8
    if-gtz v0, :L7
    cmpl-double v0, v6, v8
    if-lez v0, :L6
    move v0, v1
  :L4
    move v1, v0
  :L5
  .line 290
    return v1
  :L6
    move v0, v2
  .line 284
    goto :L4
  :L7
  .line 285
    const-wide v8, 4517329193108106637L
    sub-double/2addr v4, v8
    cmpl-double v0, v6, v4
    if-gez v0, :L5
    move v1, v3
    goto :L5
  :L8
  .line 287
    iget v4, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-static { v4, v10 }, Ljava/lang/Math;->min(II)I
    move-result v4
    sub-int v0, v4, v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 288
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v4
  .line 289
    if-nez v0, :L9
    if-gtz v4, :L5
    move v1, v2
    goto :L5
  :L9
  .line 290
    if-ge v4, v0, :L5
    move v1, v3
    goto :L5
.end method

.method public weekSum(Ljava/time/LocalDate;)D
  .registers 8
  .prologue
  .line 255
    const-wide/16 v2, 0
  .line 256
    const/4 v0, 0
  :L0
    const/4 v1, 7
    if-ge v0, v1, :L1
    int-to-long v4, v0
    invoke-virtual { p1, v4, v5 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
    add-double/2addr v2, v4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 257
    return-wide v2
.end method

.method public weekly()Z
  .registers 3
  .prologue
  .line 182
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L2
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-eq v0, v1, :L0
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 3
    if-ne v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
