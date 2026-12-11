.class Lapp/personal/habits/HabitsPage$8;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "HabitsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitsPage;->menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Habit;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 314
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 9
  .prologue
    const/4 v6, 1
  .line 316
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    packed-switch v0, :L13
  :L0
  .line 335
    return v6
  :L1
  .line 317
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L2
  .line 318
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
  :L3
  .line 320
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    const-wide/high16 v4, 16368
    invoke-static { v0, v1, v2, v4, v5 }, Lapp/personal/habits/Actions;->addHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .line 321
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L4
  .line 324
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v3, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v4, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget v0, v0, Lapp/personal/habits/Habit;->kind:I
    if-ne v0, v6, :L6
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-boolean v0, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L6
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-wide v0, v0, Lapp/personal/habits/Habit;->step:D
    neg-double v0, v0
  :L5
    invoke-static { v2, v3, v4, v0, v1 }, Lapp/personal/habits/Actions;->addHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .line 325
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L6
  .line 324
    const-wide/high16 v0, -16400
    goto :L5
  :L7
  .line 327
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->toggleSkip(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L8
  .line 328
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L9
  .line 329
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
  :L10
  .line 330
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitsPage;->confirmDelete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
    goto :L0
  :L11
  .line 331
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto/16 :L0
  :L12
  .line 332
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$8;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$8;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/LogDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto/16 :L0
  .line 316
  :L13
  .packed-switch 1
    :L3
    :L4
    :L7
    :L8
    :L9
    :L10
    :L11
    :L12
    :L1
    :L2
  .end packed-switch
.end method
