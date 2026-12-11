.class Lapp/personal/habits/TodoPage$18;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Todo;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 557
    iput-object p1, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 8
  .prologue
  .line 559
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
  .line 560
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    packed-switch v0, :L12
  :L0
  .line 597
    const/4 v0, 1
    return v0
  :L1
  .line 562
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Moved to tomorrow"
    new-instance v2, Lapp/personal/habits/TodoPage$18$1;
    invoke-direct { v2, p0, v3 }, Lapp/personal/habits/TodoPage$18$1;-><init>(Lapp/personal/habits/TodoPage$18;Ljava/time/LocalDate;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
  :L2
  .line 567
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Moved to next week"
    new-instance v2, Lapp/personal/habits/TodoPage$18$2;
    invoke-direct { v2, p0, v3 }, Lapp/personal/habits/TodoPage$18$2;-><init>(Lapp/personal/habits/TodoPage$18;Ljava/time/LocalDate;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
  :L3
  .line 572
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v0, :L5
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    move-object v5, v0
  :L4
  .line 573
    new-instance v0, Landroid/app/DatePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/TodoPage$18$3;
    invoke-direct { v2, p0, v3 }, Lapp/personal/habits/TodoPage$18$3;-><init>(Lapp/personal/habits/TodoPage$18;Ljava/time/LocalDate;)V
  .line 580
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getYear()I
    move-result v3
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getMonthValue()I
    move-result v4
    add-int/lit8 v4, v4, -1
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V
    invoke-virtual { v0 }, Landroid/app/DatePickerDialog;->show()V
    goto :L0
  :L5
    move-object v5, v3
  .line 572
    goto :L4
  :L6
  .line 583
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    goto :L0
  :L7
  .line 584
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoPage;->delete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    goto :L0
  :L8
  .line 586
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Took one off \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v2, v2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lapp/personal/habits/TodoPage$18$4;
    invoke-direct { v2, p0 }, Lapp/personal/habits/TodoPage$18$4;-><init>(Lapp/personal/habits/TodoPage$18;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
  :L9
  .line 591
    iget-object v1, p0, Lapp/personal/habits/TodoPage$18;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v0, :L11
    const-string v0, "Flag removed"
  :L10
    new-instance v2, Lapp/personal/habits/TodoPage$18$5;
    invoke-direct { v2, p0 }, Lapp/personal/habits/TodoPage$18$5;-><init>(Lapp/personal/habits/TodoPage$18;)V
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto/16 :L0
  :L11
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Flagged \u00b7 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lapp/personal/habits/TodoPage$18;->val$t:Lapp/personal/habits/Todo;
    iget-object v2, v2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L10
  .line 560
  :L12
  .packed-switch 1
    :L1
    :L2
    :L3
    :L6
    :L7
    :L9
    :L8
  .end packed-switch
.end method
