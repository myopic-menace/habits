.class Lapp/personal/habits/TodoPage$18$3;
.super Ljava/lang/Object;
.implements Landroid/app/DatePickerDialog$OnDateSetListener;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage$18;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage$18;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/TodoPage$18;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 573
    iput-object p1, p0, Lapp/personal/habits/TodoPage$18$3;->this$0:Lapp/personal/habits/TodoPage$18;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$18$3;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDateSet(Landroid/widget/DatePicker;III)V
  .registers 9
  .prologue
  .line 575
    add-int/lit8 v0, p3, 1
    invoke-static { p2, v0, p4 }, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;
    move-result-object v0
  .line 576
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18$3;->this$0:Lapp/personal/habits/TodoPage$18;
    iget-object v1, v1, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Moved to "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lapp/personal/habits/TodoPage$18$3;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Lapp/personal/habits/TodoPage$18$3$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/TodoPage$18$3$1;-><init>(Lapp/personal/habits/TodoPage$18$3;Ljava/time/LocalDate;)V
    invoke-virtual { v1, v2, v3 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 579
    return-void
.end method
