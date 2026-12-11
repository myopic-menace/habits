.class final Lapp/personal/habits/Ring$Look;
.super Ljava/lang/Object;
.source "Ring.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Ring;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Look"
.end annotation

.field badge:I

.field color:I

.field done:Z

.field emoji:Ljava/lang/String;

.field icon:Ljava/lang/String;

.field letter:Ljava/lang/String;

.field progress:F

.field running:Z

.field slipped:Z

.method constructor <init>()V
  .registers 2
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    iput v0, p0, Lapp/personal/habits/Ring$Look;->color:I
  .line 28
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Ring$Look;->letter:Ljava/lang/String;
    return-void
.end method

.method static of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
  .registers 11
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 31
    new-instance v3, Lapp/personal/habits/Ring$Look;
    invoke-direct { v3 }, Lapp/personal/habits/Ring$Look;-><init>()V
  .line 32
    iget v0, p0, Lapp/personal/habits/Habit;->color:I
    iput v0, v3, Lapp/personal/habits/Ring$Look;->color:I
  .line 33
    iget-object v0, p0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    if-nez v0, :L8
    const-string v0, ""
  :L0
    iput-object v0, v3, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
  .line 34
    iget-object v0, p0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    if-nez v0, :L9
    const-string v0, ""
  :L1
    iput-object v0, v3, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
  .line 35
    iget-object v0, p0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 36
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L10
    const-string v0, ""
  :L2
    iput-object v0, v3, Lapp/personal/habits/Ring$Look;->letter:Ljava/lang/String;
  .line 37
    iget-wide v4, p0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v0, v4, v6
    if-lez v0, :L11
    move v0, v1
  :L3
    iput-boolean v0, v3, Lapp/personal/habits/Ring$Look;->running:Z
  .line 38
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L14
  .line 39
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v0
    iput-boolean v0, v3, Lapp/personal/habits/Ring$Look;->slipped:Z
  .line 40
    iget-boolean v0, v3, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-nez v0, :L12
  :L4
    iput-boolean v1, v3, Lapp/personal/habits/Ring$Look;->done:Z
  .line 41
    iget-boolean v0, v3, Lapp/personal/habits/Ring$Look;->done:Z
    if-eqz v0, :L13
    const/high16 v0, 16256
  :L5
    iput v0, v3, Lapp/personal/habits/Ring$Look;->progress:F
  :L6
  .line 52
    iget-boolean v0, v3, Lapp/personal/habits/Ring$Look;->running:Z
    if-eqz v0, :L7
    iput-boolean v2, v3, Lapp/personal/habits/Ring$Look;->done:Z
  :L7
  .line 53
    return-object v3
  :L8
  .line 33
    iget-object v0, p0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    goto :L0
  :L9
  .line 34
    iget-object v0, p0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    goto :L1
  :L10
  .line 36
    invoke-virtual { v0, v2, v1 }, Ljava/lang/String;->offsetByCodePoints(II)I
    move-result v4
    invoke-virtual { v0, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L11
    move v0, v2
  .line 37
    goto :L3
  :L12
    move v1, v2
  .line 40
    goto :L4
  :L13
  .line 41
    const/4 v0, 0
    goto :L5
  :L14
  .line 42
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v4, 3
    if-ne v0, v4, :L17
  .line 43
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
    move-result-wide v4
    double-to-float v0, v4
    iput v0, v3, Lapp/personal/habits/Ring$Look;->progress:F
  .line 44
    iget v0, v3, Lapp/personal/habits/Ring$Look;->progress:F
    const v4, 1065351538
    cmpl-float v0, v0, v4
    if-ltz v0, :L16
  :L15
    iput-boolean v1, v3, Lapp/personal/habits/Ring$Look;->done:Z
    goto :L6
  :L16
    move v1, v2
    goto :L15
  :L17
  .line 45
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L18
  .line 46
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->weekProgress(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)D
    move-result-wide v0
    double-to-float v0, v0
    iput v0, v3, Lapp/personal/habits/Ring$Look;->progress:F
  .line 47
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    iput-boolean v0, v3, Lapp/personal/habits/Ring$Look;->done:Z
    goto :L6
  :L18
  .line 49
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->dayProgress(Ljava/time/LocalDate;)D
    move-result-wide v0
    double-to-float v0, v0
    iput v0, v3, Lapp/personal/habits/Ring$Look;->progress:F
  .line 50
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    iput-boolean v0, v3, Lapp/personal/habits/Ring$Look;->done:Z
    goto :L6
.end method

.method static plain(I)Lapp/personal/habits/Ring$Look;
  .registers 2
  .prologue
  .line 57
    new-instance v0, Lapp/personal/habits/Ring$Look;
    invoke-direct { v0 }, Lapp/personal/habits/Ring$Look;-><init>()V
  .line 58
    iput p0, v0, Lapp/personal/habits/Ring$Look;->color:I
  .line 59
    return-object v0
.end method
