.class public final Lapp/personal/habits/Clock;
.super Ljava/lang/Object;
.source "Clock.java"

.field public static volatile dayStart:I

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 16
    const/16 v0, 180
    sput v0, Lapp/personal/habits/Clock;->dayStart:I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dateOf(J)Ljava/time/LocalDate;
  .registers 6
  .prologue
  .line 24
    invoke-static { p0, p1 }, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;
    move-result-object v0
    invoke-static { }, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;
    move-result-object v0
    sget v1, Lapp/personal/habits/Clock;->dayStart:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Ljava/time/ZonedDateTime;->minusMinutes(J)Ljava/time/ZonedDateTime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;
    move-result-object v0
    return-object v0
.end method

.method public static evening()Z
  .registers 2
  .prologue
  .line 41
    invoke-static { }, Lapp/personal/habits/Clock;->hour()I
    move-result v0
  .line 42
    const/16 v1, 18
    if-ge v0, v1, :L0
    mul-int/lit8 v0, v0, 60
    sget v1, Lapp/personal/habits/Clock;->dayStart:I
    if-ge v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public static hour()I
  .registers 1
  .prologue
  .line 36
    invoke-static { }, Ljava/time/ZonedDateTime;->now()Ljava/time/ZonedDateTime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->getHour()I
    move-result v0
    return v0
.end method

.method public static minutesIntoDay()I
  .registers 2
  .prologue
  .line 29
    invoke-static { }, Ljava/time/ZonedDateTime;->now()Ljava/time/ZonedDateTime;
    move-result-object v0
  .line 30
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->getHour()I
    move-result v1
    mul-int/lit8 v1, v1, 60
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->getMinute()I
    move-result v0
    add-int/2addr v0, v1
    sget v1, Lapp/personal/habits/Clock;->dayStart:I
    sub-int/2addr v0, v1
  .line 31
    if-gez v0, :L0
    add-int/lit16 v0, v0, 1440
  :L0
    return v0
.end method

.method public static today()Ljava/time/LocalDate;
  .registers 2
  .prologue
  .line 19
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v0
    return-object v0
.end method
