.class Lapp/personal/habits/HabitEditor$27;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$mask:[I

.field final synthetic val$sched:[I

.method constructor <init>([I[ILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 498
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$27;->val$sched:[I
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$27;->val$mask:[I
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$27;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 500
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$27;->val$sched:[I
    const/4 v1, 1
    aput v1, v0, v2
  .line 501
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$27;->val$mask:[I
    aget v0, v0, v2
    const/16 v1, 127
    if-ne v0, v1, :L0
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$27;->val$mask:[I
    const/16 v1, 31
    aput v1, v0, v2
  :L0
  .line 502
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$27;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 503
    return-void
.end method
