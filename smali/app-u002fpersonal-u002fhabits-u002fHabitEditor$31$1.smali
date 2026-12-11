.class Lapp/personal/habits/HabitEditor$31$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor$31;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitEditor$31;

.field final synthetic val$m:Ljava/lang/Integer;

.method constructor <init>(Lapp/personal/habits/HabitEditor$31;Ljava/lang/Integer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 527
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$31$1;->this$0:Lapp/personal/habits/HabitEditor$31;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$31$1;->val$m:Ljava/lang/Integer;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 528
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$1;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31$1;->val$m:Ljava/lang/Integer;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$1;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$drawRem:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$1;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
