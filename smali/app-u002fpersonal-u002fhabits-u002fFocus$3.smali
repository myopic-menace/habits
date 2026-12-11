.class Lapp/personal/habits/Focus$3;
.super Ljava/lang/Object;
.implements Landroid/widget/Chronometer$OnChronometerTickListener;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus;->countdown(Lapp/personal/habits/MainActivity;Lapp/personal/habits/FocusPlan;F)Landroid/widget/Chronometer;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field fired:Z

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 225
    iput-object p1, p0, Lapp/personal/habits/Focus$3;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onChronometerTick(Landroid/widget/Chronometer;)V
  .registers 6
  .prologue
  .line 228
    iget-boolean v0, p0, Lapp/personal/habits/Focus$3;->fired:Z
    if-nez v0, :L0
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    invoke-virtual { p1 }, Landroid/widget/Chronometer;->getBase()J
    move-result-wide v2
    cmp-long v0, v0, v2
    if-ltz v0, :L0
  .line 229
    const/4 v0, 1
    iput-boolean v0, p0, Lapp/personal/habits/Focus$3;->fired:Z
  .line 230
    invoke-virtual { p1 }, Landroid/widget/Chronometer;->stop()V
  .line 231
    new-instance v0, Lapp/personal/habits/Focus$3$1;
    invoke-direct { v0, p0 }, Lapp/personal/habits/Focus$3$1;-><init>(Lapp/personal/habits/Focus$3;)V
    const-wide/16 v2, 1200
    invoke-virtual { p1, v0, v2, v3 }, Landroid/widget/Chronometer;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 235
    return-void
.end method
