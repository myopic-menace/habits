.class Lapp/personal/habits/Mind$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Mind;->insights(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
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
    "Lapp/personal/habits/Mind$Insight;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 284
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Lapp/personal/habits/Mind$Insight;Lapp/personal/habits/Mind$Insight;)I
  .registers 7
  .prologue
  .line 285
    iget-wide v0, p2, Lapp/personal/habits/Mind$Insight;->diff:D
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    iget-wide v2, p1, Lapp/personal/habits/Mind$Insight;->diff:D
    invoke-static { v2, v3 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Double;->compare(DD)I
    move-result v0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 284
    check-cast p1, Lapp/personal/habits/Mind$Insight;
    check-cast p2, Lapp/personal/habits/Mind$Insight;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Mind$1;->compare(Lapp/personal/habits/Mind$Insight;Lapp/personal/habits/Mind$Insight;)I
    move-result v0
    return v0
.end method
