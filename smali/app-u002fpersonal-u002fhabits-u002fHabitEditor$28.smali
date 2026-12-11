.class Lapp/personal/habits/HabitEditor$28;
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

.field final synthetic val$sched:[I

.method constructor <init>([ILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 505
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$28;->val$sched:[I
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$28;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 505
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$28;->val$sched:[I
    const/4 v1, 0
    const/4 v2, 2
    aput v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$28;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
