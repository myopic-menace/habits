.class public final Lapp/personal/habits/QuickAdd$Result;
.super Ljava/lang/Object;
.source "QuickAdd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/QuickAdd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Result"
.end annotation

.field public date:Ljava/time/LocalDate;

.field public dayMask:I

.field public every:I

.field public flagged:Z

.field public fromCompletion:Z

.field public listTag:Ljava/lang/String;

.field public monthDays:J

.field public repeat:Lapp/personal/habits/Repeat;

.field public time:I

.field public title:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->title:Ljava/lang/String;
  .line 17
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
  .line 18
    const/4 v0, 1
    iput v0, p0, Lapp/personal/habits/QuickAdd$Result;->every:I
  .line 24
    const/4 v0, -1
    iput v0, p0, Lapp/personal/habits/QuickAdd$Result;->time:I
    return-void
.end method

.method public due(Ljava/time/LocalDate;I)Ljava/time/LocalDate;
  .registers 5
  .prologue
  .line 32
    invoke-virtual { p0 }, Lapp/personal/habits/QuickAdd$Result;->toTodo()Lapp/personal/habits/Todo;
    move-result-object v0
  .line 33
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->calendar()Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    if-eqz v1, :L0
    iget-object p1, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
  :L0
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Todo;->firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object p1
  :L1
  .line 37
    return-object p1
  :L2
  .line 34
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    sget-object v1, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v0, v1, :L3
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    if-eqz v0, :L1
    iget-object p1, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto :L1
  :L3
  .line 35
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    if-eqz v0, :L4
    iget-object p1, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto :L1
  :L4
  .line 36
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->time:I
    if-ltz v0, :L5
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->time:I
    if-gt v0, p2, :L1
    const-wide/16 v0, 1
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object p1
    goto :L1
  :L5
  .line 37
    const/4 p1, 0
    goto :L1
.end method

.method public hasSchedule()Z
  .registers 3
  .prologue
  .line 55
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    sget-object v1, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v0, v1, :L0
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    if-nez v0, :L0
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->time:I
    if-gez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->listTag:Ljava/lang/String;
    if-nez v0, :L0
    iget-boolean v0, p0, Lapp/personal/habits/QuickAdd$Result;->flagged:Z
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public toTodo()Lapp/personal/habits/Todo;
  .registers 5
  .prologue
  .line 42
    new-instance v1, Lapp/personal/habits/Todo;
    invoke-direct { v1 }, Lapp/personal/habits/Todo;-><init>()V
  .line 43
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->title:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 44
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    iput-object v0, v1, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 45
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->every:I
    iput v0, v1, Lapp/personal/habits/Todo;->every:I
  .line 46
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->dayMask:I
    iput v0, v1, Lapp/personal/habits/Todo;->dayMask:I
  .line 47
    iget-wide v2, p0, Lapp/personal/habits/QuickAdd$Result;->monthDays:J
    iput-wide v2, v1, Lapp/personal/habits/Todo;->monthDays:J
  .line 48
    iget-boolean v0, p0, Lapp/personal/habits/QuickAdd$Result;->fromCompletion:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    invoke-virtual { v0 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->fromCompletion:Z
  .line 49
    iget v0, p0, Lapp/personal/habits/QuickAdd$Result;->time:I
    iput v0, v1, Lapp/personal/habits/Todo;->time:I
  .line 50
    iget-boolean v0, p0, Lapp/personal/habits/QuickAdd$Result;->flagged:Z
    iput-boolean v0, v1, Lapp/personal/habits/Todo;->flagged:Z
  .line 51
    return-object v1
  :L1
  .line 48
    const/4 v0, 0
    goto :L0
.end method
