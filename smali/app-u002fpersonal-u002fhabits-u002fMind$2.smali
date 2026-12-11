.class Lapp/personal/habits/Mind$2;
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
  .line 434
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public ok(Lapp/personal/habits/Mind$Day;)Z
  .registers 3
  .prologue
  .line 435
    invoke-virtual { p1 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v0
    return v0
.end method
