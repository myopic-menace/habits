.class Lapp/personal/habits/HabitEditor$22;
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

.field final synthetic val$dice:[I

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$reminders:Ljava/util/ArrayList;

.method constructor <init>([ILjava/util/ArrayList;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 485
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$22;->val$dice:[I
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$22;->val$reminders:Ljava/util/ArrayList;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$22;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 487
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$22;->val$dice:[I
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$22;->val$dice:[I
    aget v4, v0, v2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$22;->val$reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    move v0, v1
  :L0
    invoke-static { v4, v0 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v1, 2
  :L1
    aput v1, v3, v2
  .line 488
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$22;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 489
    return-void
  :L2
    move v0, v2
  .line 487
    goto :L0
.end method
