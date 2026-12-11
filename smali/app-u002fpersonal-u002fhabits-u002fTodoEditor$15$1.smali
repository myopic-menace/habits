.class Lapp/personal/habits/TodoEditor$15$1;
.super Ljava/lang/Object;
.implements Landroid/app/DatePickerDialog$OnDateSetListener;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$15;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$15;

.method constructor <init>(Lapp/personal/habits/TodoEditor$15;)V
  .registers 2
  .prologue
  .line 438
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$15$1;->this$0:Lapp/personal/habits/TodoEditor$15;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDateSet(Landroid/widget/DatePicker;III)V
  .registers 8
  .prologue
  .line 440
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$15$1;->this$0:Lapp/personal/habits/TodoEditor$15;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$15;->val$date:[Ljava/time/LocalDate;
    const/4 v1, 0
    add-int/lit8 v2, p3, 1
    invoke-static { p2, v2, p4 }, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;
    move-result-object v2
    aput-object v2, v0, v1
  .line 441
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$15$1;->this$0:Lapp/personal/habits/TodoEditor$15;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$15;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 442
    return-void
.end method
