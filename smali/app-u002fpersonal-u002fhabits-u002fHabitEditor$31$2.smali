.class Lapp/personal/habits/HabitEditor$31$2;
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

.method constructor <init>(Lapp/personal/habits/HabitEditor$31;)V
  .registers 2
  .prologue
  .line 535
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 537
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$tod:[I
    aget v0, v0, v4
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/16 v3, 8
  :L0
  .line 538
    new-instance v0, Landroid/app/TimePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v1, v1, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/HabitEditor$31$2$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/HabitEditor$31$2$1;-><init>(Lapp/personal/habits/HabitEditor$31$2;)V
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v5, v5, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
  .line 545
    invoke-static { v5 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V
    invoke-virtual { v0 }, Landroid/app/TimePickerDialog;->show()V
  .line 546
    return-void
  :L1
  .line 537
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$tod:[I
    aget v0, v0, v4
    const/4 v1, 2
    if-ne v0, v1, :L2
    const/16 v3, 13
    goto :L0
  :L2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31$2;->this$0:Lapp/personal/habits/HabitEditor$31;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$31;->val$tod:[I
    aget v0, v0, v4
    const/4 v1, 3
    if-ne v0, v1, :L3
    const/16 v3, 20
    goto :L0
  :L3
    const/16 v3, 9
    goto :L0
.end method
