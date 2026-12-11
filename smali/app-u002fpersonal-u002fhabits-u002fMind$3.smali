.class Lapp/personal/habits/Mind$3;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/Mind$DayTest;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 437
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public ok(Lapp/personal/habits/Mind$Day;)Z
  .registers 3
  .prologue
  .line 438
    iget-boolean v0, p1, Lapp/personal/habits/Mind$Day;->evening:Z
    return v0
.end method
