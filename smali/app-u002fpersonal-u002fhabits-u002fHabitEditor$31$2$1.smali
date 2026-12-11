.class Lapp/personal/habits/HabitEditor$31$2$1;
.super Ljava/lang/Object;
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor$31$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/HabitEditor$31$2;

.method constructor <init>(Lapp/personal/habits/HabitEditor$31$2;)V
  .registers 2
  .prologue
  .line 538
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$31$2$1;->this$1:Lapp/personal/habits/HabitEditor$31$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTimeSet(Landroid/widget/TimePicker;II)V
  .registers 7
  .prologue
  .line 540
    mul-int/lit8 v0, p2, 60
    add-int/2addr v0, p3
  .line 541
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31$2$1;->this$1:Lapp/personal/habits/HabitEditor$31$2;
    iget-object v1, v1, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v1, v1, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31$2$1;->this$1:Lapp/personal/habits/HabitEditor$31$2;
    iget-object v1, v1, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v1, v1, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 542
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$2$1;->this$1:Lapp/personal/habits/HabitEditor$31$2;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$drawRem:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 543
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$2$1;->this$1:Lapp/personal/habits/HabitEditor$31$2;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 544
    return-void
.end method
