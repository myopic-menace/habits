.class Lapp/personal/habits/TodoPage$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/TodoPage;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<",
    "Lapp/personal/habits/Todo;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Lapp/personal/habits/Todo;Lapp/personal/habits/Todo;)I
  .registers 9
  .prologue
    const/16 v3, 1440
    const/4 v1, 1
    const/4 v0, -1
  .line 43
    iget-object v2, p1, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v2, :L0
    iget-object v2, p2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-nez v2, :L3
  :L0
  .line 44
    iget-object v2, p1, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v2, :L2
  :L1
  .line 54
    return v0
  :L2
  .line 45
    iget-object v2, p2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v2, :L4
    move v0, v1
    goto :L1
  :L3
  .line 47
    iget-object v2, p1, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    iget-object v4, p2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v2, v4 }, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I
    move-result v2
  .line 48
    if-eqz v2, :L4
    move v0, v2
    goto :L1
  :L4
  .line 50
    iget-boolean v2, p1, Lapp/personal/habits/Todo;->flagged:Z
    iget-boolean v4, p2, Lapp/personal/habits/Todo;->flagged:Z
    if-eq v2, v4, :L5
    iget-boolean v2, p1, Lapp/personal/habits/Todo;->flagged:Z
    if-nez v2, :L1
    move v0, v1
    goto :L1
  :L5
  .line 51
    iget v2, p1, Lapp/personal/habits/Todo;->time:I
    if-gez v2, :L8
    move v2, v3
  :L6
    iget v4, p2, Lapp/personal/habits/Todo;->time:I
    if-gez v4, :L9
  :L7
  .line 52
    if-eq v2, v3, :L10
    if-lt v2, v3, :L1
    move v0, v1
    goto :L1
  :L8
  .line 51
    iget v2, p1, Lapp/personal/habits/Todo;->time:I
    goto :L6
  :L9
    iget v3, p2, Lapp/personal/habits/Todo;->time:I
    goto :L7
  :L10
  .line 53
    iget-wide v2, p1, Lapp/personal/habits/Todo;->order:J
    iget-wide v4, p2, Lapp/personal/habits/Todo;->order:J
    cmp-long v2, v2, v4
    if-eqz v2, :L11
    iget-wide v2, p1, Lapp/personal/habits/Todo;->order:J
    iget-wide v4, p2, Lapp/personal/habits/Todo;->order:J
    cmp-long v2, v2, v4
    if-ltz v2, :L1
    move v0, v1
    goto :L1
  :L11
  .line 54
    iget-object v0, p1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    iget-object v1, p2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I
    move-result v0
    goto :L1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 41
    check-cast p1, Lapp/personal/habits/Todo;
    check-cast p2, Lapp/personal/habits/Todo;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/TodoPage$1;->compare(Lapp/personal/habits/Todo;Lapp/personal/habits/Todo;)I
    move-result v0
    return v0
.end method
