.class final Lapp/personal/habits/Scheduler$HabitEvent;
.super Ljava/lang/Object;
.source "Scheduler.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Scheduler;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "HabitEvent"
.end annotation

.field final at:J

.field final index:I

.method constructor <init>(JI)V
  .registers 5
  .prologue
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 73
    iput-wide p1, p0, Lapp/personal/habits/Scheduler$HabitEvent;->at:J
  .line 74
    iput p3, p0, Lapp/personal/habits/Scheduler$HabitEvent;->index:I
  .line 75
    return-void
.end method
