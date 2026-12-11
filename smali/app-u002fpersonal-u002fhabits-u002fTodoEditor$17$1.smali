.class Lapp/personal/habits/TodoEditor$17$1;
.super Ljava/lang/Object;
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$17;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$17;

.method constructor <init>(Lapp/personal/habits/TodoEditor$17;)V
  .registers 2
  .prologue
  .line 450
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$17$1;->this$0:Lapp/personal/habits/TodoEditor$17;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTimeSet(Landroid/widget/TimePicker;II)V
  .registers 7
  .prologue
  .line 452
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$17$1;->this$0:Lapp/personal/habits/TodoEditor$17;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$17;->val$time:[I
    const/4 v1, 0
    mul-int/lit8 v2, p2, 60
    add-int/2addr v2, p3
    aput v2, v0, v1
  .line 453
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$17$1;->this$0:Lapp/personal/habits/TodoEditor$17;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$17;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 454
    return-void
.end method
