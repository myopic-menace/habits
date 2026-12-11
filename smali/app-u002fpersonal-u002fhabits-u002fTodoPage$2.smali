.class Lapp/personal/habits/TodoPage$2;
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
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Lapp/personal/habits/Todo;Lapp/personal/habits/Todo;)I
  .registers 7
  .prologue
  .line 61
    iget-wide v0, p1, Lapp/personal/habits/Todo;->order:J
    iget-wide v2, p2, Lapp/personal/habits/Todo;->order:J
    cmp-long v0, v0, v2
    if-eqz v0, :L2
    iget-wide v0, p1, Lapp/personal/habits/Todo;->order:J
    iget-wide v2, p2, Lapp/personal/habits/Todo;->order:J
    cmp-long v0, v0, v2
    if-gez v0, :L1
    const/4 v0, -1
  :L0
  .line 62
    return v0
  :L1
  .line 61
    const/4 v0, 1
    goto :L0
  :L2
  .line 62
    iget-object v0, p1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    iget-object v1, p2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I
    move-result v0
    goto :L0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 59
    check-cast p1, Lapp/personal/habits/Todo;
    check-cast p2, Lapp/personal/habits/Todo;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/TodoPage$2;->compare(Lapp/personal/habits/Todo;Lapp/personal/habits/Todo;)I
    move-result v0
    return v0
.end method
