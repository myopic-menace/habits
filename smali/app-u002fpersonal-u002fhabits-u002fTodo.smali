.class public final Lapp/personal/habits/Todo;
.super Ljava/lang/Object;
.source "Todo.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Todo$Sub;
  }
.end annotation

.field public checked:Z

.field public dayMask:I

.field public dice:I

.field public doneCount:I

.field public due:Ljava/time/LocalDate;

.field public every:I

.field public flagged:Z

.field public fromCompletion:Z

.field public id:Ljava/lang/String;

.field public lastDone:Ljava/time/LocalDate;

.field public listId:Ljava/lang/String;

.field public monthDays:J

.field public nag:I

.field public notes:Ljava/lang/String;

.field public order:J

.field public quest:Z

.field public repeat:Lapp/personal/habits/Repeat;

.field public roll:Z

.field public snoozeUntil:J

.field public final subtasks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lapp/personal/habits/Todo$Sub;",
      ">;"
    }
  .end annotation
.end field

.field public time:I

.field public title:Ljava/lang/String;

.field public todayCount:I

.method public constructor <init>()V
  .registers 3
  .prologue
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
  .line 13
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 15
    const/4 v0, 1
    iput v0, p0, Lapp/personal/habits/Todo;->every:I
  .line 17
    const/4 v0, 0
    iput v0, p0, Lapp/personal/habits/Todo;->dayMask:I
  .line 19
    const-wide/16 v0, 0
    iput-wide v0, p0, Lapp/personal/habits/Todo;->monthDays:J
  .line 25
    const/4 v0, -1
    iput v0, p0, Lapp/personal/habits/Todo;->time:I
  .line 34
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    return-void
.end method

.method private days()J
  .registers 5
  .prologue
  .line 118
    iget-wide v0, p0, Lapp/personal/habits/Todo;->monthDays:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L1
    const-wide/16 v0, 2
  :L0
    return-wide v0
  :L1
    iget-wide v0, p0, Lapp/personal/habits/Todo;->monthDays:J
    goto :L0
.end method

.method private mask()I
  .registers 2
  .prologue
  .line 114
    iget v0, p0, Lapp/personal/habits/Todo;->dayMask:I
    if-nez v0, :L1
    const/16 v0, 127
  :L0
    return v0
  :L1
    iget v0, p0, Lapp/personal/habits/Todo;->dayMask:I
    goto :L0
.end method

.method public static monthDaysText(J)Ljava/lang/String;
  .registers 10
  .prologue
    const-wide/16 v6, 1
    const-wide/16 v4, 0
  .line 192
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 193
    const/4 v0, 1
  :L0
    const/16 v2, 31
    if-gt v0, v2, :L3
  .line 194
    shr-long v2, p0, v0
    and-long/2addr v2, v6
    cmp-long v2, v2, v4
    if-eqz v2, :L2
  .line 195
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :L1
    const-string v2, ", "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 196
    invoke-static { v0 }, Lapp/personal/habits/Todo;->ordinal(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 193
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 199
    and-long v2, p0, v6
    cmp-long v0, v2, v4
    if-eqz v0, :L5
  .line 200
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L4
    const-string v0, ", "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 201
    const-string v0, "last day"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 203
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-nez v0, :L7
    const-string v0, "1st"
  :L6
    return-object v0
  :L7
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L6
.end method

.method public static ordinal(I)Ljava/lang/String;
  .registers 3
  .prologue
  .line 181
    rem-int/lit8 v0, p0, 100
  .line 182
    const/16 v1, 11
    if-lt v0, v1, :L1
    const/16 v1, 13
    if-gt v0, v1, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "th"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 187
    return-object v0
  :L1
  .line 183
    rem-int/lit8 v0, p0, 10
    packed-switch v0, :L5
  .line 187
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "th"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
  .line 184
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "st"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 185
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "nd"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L4
  .line 186
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "rd"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  .line 183
  :L5
  .packed-switch 1
    :L2
    :L3
    :L4
  .end packed-switch
.end method

.method private step(Ljava/time/LocalDate;J)Ljava/time/LocalDate;
  .registers 8
  .prologue
  .line 155
    const/4 v0, 1
    iget v1, p0, Lapp/personal/habits/Todo;->every:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-long v0, v0
    mul-long/2addr v0, p2
  .line 156
    sget-object v2, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    iget-object v3, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v3
    aget v2, v2, v3
    packed-switch v2, :L5
  .line 161
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
  :L0
    return-object v0
  :L1
  .line 157
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L2
  .line 158
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L3
  .line 159
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusMonths(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L4
  .line 160
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusYears(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  .line 156
  :L5
  .packed-switch 5
    :L1
    :L2
    :L3
    :L4
  .end packed-switch
.end method

.method public copy()Lapp/personal/habits/Todo;
  .registers 7
  .prologue
  .line 55
    new-instance v1, Lapp/personal/habits/Todo;
    invoke-direct { v1 }, Lapp/personal/habits/Todo;-><init>()V
  .line 56
    iget-object v0, p0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 57
    iget-object v0, p0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 58
    iget-object v0, p0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 59
    iget-object v0, p0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
  .line 60
    iget-object v0, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    iput-object v0, v1, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 61
    iget v0, p0, Lapp/personal/habits/Todo;->every:I
    iput v0, v1, Lapp/personal/habits/Todo;->every:I
  .line 62
    iget v0, p0, Lapp/personal/habits/Todo;->dayMask:I
    iput v0, v1, Lapp/personal/habits/Todo;->dayMask:I
  .line 63
    iget-wide v2, p0, Lapp/personal/habits/Todo;->monthDays:J
    iput-wide v2, v1, Lapp/personal/habits/Todo;->monthDays:J
  .line 64
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->fromCompletion:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->fromCompletion:Z
  .line 65
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    iput-object v0, v1, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 66
    iget v0, p0, Lapp/personal/habits/Todo;->time:I
    iput v0, v1, Lapp/personal/habits/Todo;->time:I
  .line 67
    iget-object v0, p0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    iput-object v0, v1, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 68
    iget v0, p0, Lapp/personal/habits/Todo;->doneCount:I
    iput v0, v1, Lapp/personal/habits/Todo;->doneCount:I
  .line 69
    iget-wide v2, p0, Lapp/personal/habits/Todo;->snoozeUntil:J
    iput-wide v2, v1, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 70
    iget v0, p0, Lapp/personal/habits/Todo;->nag:I
    iput v0, v1, Lapp/personal/habits/Todo;->nag:I
  .line 71
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->checked:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->checked:Z
  .line 72
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->flagged:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->flagged:Z
  .line 73
    iget-wide v2, p0, Lapp/personal/habits/Todo;->order:J
    iput-wide v2, v1, Lapp/personal/habits/Todo;->order:J
  .line 74
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->quest:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->quest:Z
  .line 75
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->roll:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->roll:Z
  .line 76
    iget v0, p0, Lapp/personal/habits/Todo;->dice:I
    iput v0, v1, Lapp/personal/habits/Todo;->dice:I
  .line 77
    iget v0, p0, Lapp/personal/habits/Todo;->todayCount:I
    iput v0, v1, Lapp/personal/habits/Todo;->todayCount:I
  .line 78
    iget-object v0, p0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    iget-object v3, v1, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    new-instance v4, Lapp/personal/habits/Todo$Sub;
    iget-object v5, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    iget-boolean v0, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    invoke-direct { v4, v5, v0 }, Lapp/personal/habits/Todo$Sub;-><init>(Ljava/lang/String;Z)V
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 79
    return-object v1
.end method

.method public firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
  .registers 6
  .prologue
  .line 146
    iget-object v0, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v0 }, Lapp/personal/habits/Repeat;->calendar()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 151
    return-object p1
  :L1
  .line 147
    const/4 v0, 0
    move v1, v0
  :L2
    const/16 v0, 800
    if-ge v1, v0, :L0
  .line 148
    int-to-long v2, v1
    invoke-virtual { p1, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
  .line 149
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Todo;->matches(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L3
    move-object p1, v0
    goto :L0
  :L3
  .line 147
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L2
.end method

.method public inDice()Z
  .registers 3
  .prologue
  .line 41
    iget v1, p0, Lapp/personal/habits/Todo;->dice:I
    iget v0, p0, Lapp/personal/habits/Todo;->time:I
    if-ltz v0, :L1
    const/4 v0, 1
  :L0
    invoke-static { v1, v0 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isDue(Ljava/time/LocalDate;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 109
    iget-boolean v1, p0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v1, :L1
  :L0
  .line 110
    return v0
  :L1
    iget-object v1, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v1, :L2
    iget-object v1, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v1, p1 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v1
    if-nez v1, :L0
  :L2
    const/4 v0, 1
    goto :L0
.end method

.method public matches(Ljava/time/LocalDate;)Z
  .registers 14
  .prologue
    const-wide/16 v10, 1
    const-wide/16 v8, 0
    const/4 v1, 0
    const/4 v0, 1
  .line 122
    sget-object v2, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    iget-object v3, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v3
    aget v2, v2, v3
    packed-switch v2, :L8
  :L0
  .line 140
    return v0
  :L1
  .line 124
    invoke-direct { p0 }, Lapp/personal/habits/Todo;->mask()I
    move-result v2
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v3
    invoke-static { v3 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v3
    and-int/2addr v2, v3
    if-nez v2, :L0
    move v0, v1
    goto :L0
  :L2
  .line 126
    invoke-direct { p0 }, Lapp/personal/habits/Todo;->days()J
    move-result-wide v4
  .line 127
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v2
    invoke-virtual { p1 }, Ljava/time/LocalDate;->lengthOfMonth()I
    move-result v3
  .line 128
    shr-long v6, v4, v2
    and-long/2addr v6, v10
    cmp-long v6, v6, v8
    if-nez v6, :L0
  .line 129
    if-ne v2, v3, :L4
  .line 130
    and-long v6, v4, v10
    cmp-long v2, v6, v8
    if-nez v2, :L0
  .line 131
    add-int/lit8 v2, v3, 1
  :L3
    const/16 v3, 31
    if-gt v2, v3, :L4
    shr-long v6, v4, v2
    and-long/2addr v6, v10
    cmp-long v3, v6, v8
    if-nez v3, :L0
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
    move v0, v1
  .line 133
    goto :L0
  :L5
  .line 136
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v2
    if-ne v2, v0, :L6
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getMonthValue()I
    move-result v2
    add-int/lit8 v2, v2, -1
    rem-int/lit8 v2, v2, 3
    if-eqz v2, :L0
  :L6
    move v0, v1
    goto :L0
  :L7
  .line 138
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfYear()I
    move-result v2
    if-eq v2, v0, :L0
    move v0, v1
    goto :L0
  .line 122
  :L8
  .packed-switch 1
    :L1
    :L2
    :L5
    :L7
  .end packed-switch
.end method

.method public nextDue(Ljava/time/LocalDate;)Ljava/time/LocalDate;
  .registers 10
  .prologue
    const-wide/16 v4, 1
  .line 167
    iget-object v0, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v1, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v0, v1, :L1
    const/4 v0, 0
  :L0
  .line 177
    return-object v0
  :L1
  .line 168
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L5
  :L2
    move-object v0, p1
  :L3
  .line 169
    iget-object v1, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v1
    if-eqz v1, :L10
  .line 170
    iget-boolean v1, p0, Lapp/personal/habits/Todo;->fromCompletion:Z
    if-nez v1, :L4
    iget-object v1, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-nez v1, :L6
  :L4
    invoke-direct { p0, p1, v4, v5 }, Lapp/personal/habits/Todo;->step(Ljava/time/LocalDate;J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L5
  .line 168
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    goto :L3
  :L6
    move-wide v2, v4
  :L7
  .line 171
    const-wide/32 v6, 200000
    cmp-long v1, v2, v6
    if-gez v1, :L9
  .line 172
    iget-object v1, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-direct { p0, v1, v2, v3 }, Lapp/personal/habits/Todo;->step(Ljava/time/LocalDate;J)Ljava/time/LocalDate;
    move-result-object v1
  .line 173
    invoke-virtual { v1, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v6
    if-eqz v6, :L8
    move-object v0, v1
    goto :L0
  :L8
  .line 171
    add-long/2addr v2, v4
    goto :L7
  :L9
  .line 175
    invoke-direct { p0, p1, v4, v5 }, Lapp/personal/habits/Todo;->step(Ljava/time/LocalDate;J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
  :L10
  .line 177
    invoke-virtual { v0, v4, v5 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Todo;->firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
.end method

.method public overdue(Ljava/time/LocalDate;)Z
  .registers 3
  .prologue
  .line 104
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->quest:Z
    if-nez v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v0, p1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public questToday(Ljava/time/LocalDate;)I
  .registers 3
  .prologue
  .line 100
    iget-boolean v0, p0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget v0, p0, Lapp/personal/habits/Todo;->todayCount:I
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public repeatLabel(Ljava/time/DayOfWeek;)Ljava/lang/String;
  .registers 6
  .prologue
    const/4 v2, 1
  .line 208
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    iget-object v1, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L15
  .line 221
    const-string v0, ""
  :L0
  .line 224
    return-object v0
  :L1
  .line 209
    iget v0, p0, Lapp/personal/habits/Todo;->every:I
    if-ne v0, v2, :L3
    const-string v0, "Daily"
  :L2
  .line 223
    iget-object v1, p0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v1
    if-eqz v1, :L0
    iget-boolean v1, p0, Lapp/personal/habits/Todo;->fromCompletion:Z
    if-eqz v1, :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " after done"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 209
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Todo;->every:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " days"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L4
  .line 210
    iget v0, p0, Lapp/personal/habits/Todo;->every:I
    if-ne v0, v2, :L5
    const-string v0, "Weekly"
    goto :L2
  :L5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Todo;->every:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " weeks"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L6
  .line 211
    iget v0, p0, Lapp/personal/habits/Todo;->every:I
    if-ne v0, v2, :L7
    const-string v0, "Monthly"
    goto :L2
  :L7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Todo;->every:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " months"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L8
  .line 212
    iget v0, p0, Lapp/personal/habits/Todo;->every:I
    if-ne v0, v2, :L9
    const-string v0, "Yearly"
    goto/16 :L2
  :L9
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Every "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Todo;->every:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " years"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L10
  .line 214
    invoke-direct { p0 }, Lapp/personal/habits/Todo;->mask()I
    move-result v0
    invoke-static { v0, p1 }, Lapp/personal/habits/Habit;->daysText(ILjava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v0
  .line 215
    const-string v1, "Every day"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L11
    const-string v0, "Daily"
    goto/16 :L2
  :L11
    const-string v1, "Weekdays"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    const-string v1, "Weekends"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Every "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L12
  .line 218
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Monthly on the "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-direct { p0 }, Lapp/personal/habits/Todo;->days()J
    move-result-wide v2
    invoke-static { v2, v3 }, Lapp/personal/habits/Todo;->monthDaysText(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L13
  .line 219
    const-string v0, "Start of each quarter"
    goto/16 :L2
  :L14
  .line 220
    const-string v0, "Start of each year"
    goto/16 :L2
  .line 208
  :L15
  .packed-switch 1
    :L10
    :L12
    :L13
    :L14
    :L1
    :L4
    :L6
    :L8
  .end packed-switch
.end method

.method public subsDone()I
  .registers 4
  .prologue
  .line 93
    const/4 v0, 0
  .line 94
    iget-object v1, p0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v1, v0
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    iget-boolean v0, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-eqz v0, :L3
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
    goto :L0
  :L2
  .line 95
    return v1
  :L3
    move v0, v1
    goto :L1
.end method
