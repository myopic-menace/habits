.class final Lapp/personal/habits/FocusPlan;
.super Ljava/lang/Object;
.source "FocusPlan.java"

.field final static BREAK:I = 1

.field final static BREAK_ENDED:I = 2

.field final static FINISHED:I = 3

.field final static FOCUS:I = 0

.field final static FOCUS_ENDED:I = 1

.field final static LATE_MS:J = 120000L

.field final static NONE:I

.field brk:I

.field focus:I

.field phase:I

.field phaseStart:J

.field round:I

.field rounds:I

.field running:Z

.method constructor <init>()V
  .registers 2
  .prologue
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    const/16 v0, 25
    iput v0, p0, Lapp/personal/habits/FocusPlan;->focus:I
    const/4 v0, 5
    iput v0, p0, Lapp/personal/habits/FocusPlan;->brk:I
  .line 17
    const/4 v0, 0
    iput v0, p0, Lapp/personal/habits/FocusPlan;->phase:I
    const/4 v0, 1
    iput v0, p0, Lapp/personal/habits/FocusPlan;->round:I
    return-void
.end method

.method static describe(II)Ljava/lang/String;
  .registers 4
  .prologue
  .line 105
    if-nez p1, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "a nudge every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " min"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
  :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " min focus, "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " min break"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method static load(Ljava/lang/String;)Lapp/personal/habits/FocusPlan;
  .catch Ljava/lang/RuntimeException; { :L1 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 79
    new-instance v0, Lapp/personal/habits/FocusPlan;
    invoke-direct { v0 }, Lapp/personal/habits/FocusPlan;-><init>()V
  .line 80
    if-eqz p0, :L0
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L1
  :L0
  .line 93
    return-object v0
  :L1
  .line 82
    const-string v3, "\\|"
    invoke-virtual { p0, v3 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
  .line 83
    const/4 v4, 1
    const/4 v5, 0
    aget-object v5, v3, v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, v0, Lapp/personal/habits/FocusPlan;->focus:I
  .line 84
    const/4 v4, 0
    const/4 v5, 1
    aget-object v5, v3, v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, v0, Lapp/personal/habits/FocusPlan;->brk:I
  .line 85
    const/4 v4, 0
    const/4 v5, 2
    aget-object v5, v3, v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, v0, Lapp/personal/habits/FocusPlan;->rounds:I
  .line 86
    const/4 v4, 3
    aget-object v4, v3, v4
    const-string v5, "1"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    iput-boolean v4, v0, Lapp/personal/habits/FocusPlan;->running:Z
  .line 87
    const/4 v4, 4
    aget-object v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    if-ne v4, v1, :L5
  :L2
    iput v1, v0, Lapp/personal/habits/FocusPlan;->phase:I
  .line 88
    const/4 v1, 1
    const/4 v4, 5
    aget-object v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-static { v1, v4 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/FocusPlan;->round:I
  .line 89
    const/4 v1, 6
    aget-object v1, v3, v1
    invoke-static { v1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v4
    iput-wide v4, v0, Lapp/personal/habits/FocusPlan;->phaseStart:J
  :L3
    goto :L0
  :L4
  .line 90
    move-exception v1
  .line 91
    iput-boolean v2, v0, Lapp/personal/habits/FocusPlan;->running:Z
    goto :L0
  :L5
    move v1, v2
  .line 87
    goto :L2
.end method

.method static start(IIIJ)Lapp/personal/habits/FocusPlan;
  .registers 10
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 21
    new-instance v0, Lapp/personal/habits/FocusPlan;
    invoke-direct { v0 }, Lapp/personal/habits/FocusPlan;-><init>()V
  .line 22
    invoke-static { v3, p0 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/FocusPlan;->focus:I
  .line 23
    invoke-static { v2, p1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/FocusPlan;->brk:I
  .line 24
    invoke-static { v2, p2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/FocusPlan;->rounds:I
  .line 25
    iput-boolean v3, v0, Lapp/personal/habits/FocusPlan;->running:Z
  .line 26
    iput-wide p3, v0, Lapp/personal/habits/FocusPlan;->phaseStart:J
  .line 27
    return-object v0
.end method

.method private step()I
  .registers 6
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 59
    iget v0, p0, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L1
    iget v0, p0, Lapp/personal/habits/FocusPlan;->brk:I
    if-lez v0, :L1
  .line 60
    iput v1, p0, Lapp/personal/habits/FocusPlan;->phase:I
  :L0
  .line 71
    return v1
  :L1
  .line 63
    iget v0, p0, Lapp/personal/habits/FocusPlan;->phase:I
    if-ne v0, v1, :L3
    move v0, v1
  :L2
  .line 64
    iput v2, p0, Lapp/personal/habits/FocusPlan;->phase:I
  .line 65
    iget v3, p0, Lapp/personal/habits/FocusPlan;->round:I
    add-int/lit8 v3, v3, 1
    iput v3, p0, Lapp/personal/habits/FocusPlan;->round:I
  .line 66
    iget v3, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    if-lez v3, :L4
    iget v3, p0, Lapp/personal/habits/FocusPlan;->round:I
    iget v4, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    if-le v3, v4, :L4
  .line 67
    iput-boolean v2, p0, Lapp/personal/habits/FocusPlan;->running:Z
  .line 68
    iget v0, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    iput v0, p0, Lapp/personal/habits/FocusPlan;->round:I
  .line 69
    const/4 v1, 3
    goto :L0
  :L3
    move v0, v2
  .line 63
    goto :L2
  :L4
  .line 71
    if-eqz v0, :L0
    const/4 v1, 2
    goto :L0
.end method

.method advance(J)I
  .registers 14
  .prologue
    const/4 v1, 0
  .line 40
    move v0, v1
    move v2, v1
  :L0
  .line 42
    iget-boolean v1, p0, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
    cmp-long v1, p1, v4
    if-ltz v1, :L2
    add-int/lit8 v1, v0, 1
    const/16 v3, 500
    if-ge v0, v3, :L2
  .line 43
    invoke-virtual { p0 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
  .line 44
    invoke-direct { p0 }, Lapp/personal/habits/FocusPlan;->step()I
    move-result v2
  .line 45
    sub-long v6, p1, v4
    const-wide/32 v8, 120000
    cmp-long v0, v6, v8
    if-lez v0, :L1
    move-wide v4, p1
  :L1
    iput-wide v4, p0, Lapp/personal/habits/FocusPlan;->phaseStart:J
    move v0, v1
  .line 46
    goto :L0
  :L2
  .line 47
    return v2
.end method

.method phaseEnd()J
  .registers 5
  .prologue
  .line 35
    iget-wide v0, p0, Lapp/personal/habits/FocusPlan;->phaseStart:J
    invoke-virtual { p0 }, Lapp/personal/habits/FocusPlan;->phaseMs()J
    move-result-wide v2
    add-long/2addr v0, v2
    return-wide v0
.end method

.method phaseMs()J
  .registers 5
  .prologue
  .line 31
    iget v0, p0, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L1
    iget v0, p0, Lapp/personal/habits/FocusPlan;->focus:I
  :L0
    int-to-long v0, v0
    const-wide/32 v2, 60000
    mul-long/2addr v0, v2
    return-wide v0
  :L1
    iget v0, p0, Lapp/personal/habits/FocusPlan;->brk:I
    goto :L0
.end method

.method save()Ljava/lang/String;
  .registers 5
  .prologue
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lapp/personal/habits/FocusPlan;->focus:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->brk:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-boolean v0, p0, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->phase:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->round:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/FocusPlan;->phaseStart:J
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method skip(J)I
  .registers 4
  .prologue
  .line 52
    iget-boolean v0, p0, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 55
    return v0
  :L1
  .line 53
    invoke-direct { p0 }, Lapp/personal/habits/FocusPlan;->step()I
    move-result v0
  .line 54
    iput-wide p1, p0, Lapp/personal/habits/FocusPlan;->phaseStart:J
    goto :L0
.end method

.method title()Ljava/lang/String;
  .registers 4
  .prologue
  .line 98
    iget v0, p0, Lapp/personal/habits/FocusPlan;->brk:I
    if-nez v0, :L3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->focus:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " min"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v0, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    if-lez v0, :L2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, " \u00b7 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lapp/personal/habits/FocusPlan;->round:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " of "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 100
    return-object v0
  :L2
  .line 98
    const-string v0, ""
    goto :L0
  :L3
  .line 99
    iget v0, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    if-lez v0, :L6
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, " \u00b7 round "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->round:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
  .line 100
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v1, :L8
    const-string v1, "Focus"
  :L5
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L6
  .line 99
    iget v0, p0, Lapp/personal/habits/FocusPlan;->round:I
    const/4 v1, 1
    if-le v0, v1, :L7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, " \u00b7 round "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/FocusPlan;->round:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L4
  :L7
    const-string v0, ""
    goto :L4
  :L8
  .line 100
    const-string v1, "Break"
    goto :L5
.end method
