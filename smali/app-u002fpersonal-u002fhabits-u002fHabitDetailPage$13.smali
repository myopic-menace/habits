.class Lapp/personal/habits/HabitDetailPage$13;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitDetailPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitDetailPage;->dayCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitDetailPage;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 295
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$13;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitDetailPage$13;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 297
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 298
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$13;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 299
    if-nez v1, :L1
  :L0
  .line 313
    return-void
  :L1
  .line 300
    iget-boolean v0, v1, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L2
  .line 301
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$13;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$13;->val$day:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L2
  .line 304
    iget-boolean v0, v1, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L3
    iget v0, v1, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L3
  .line 305
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$13;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$13;->val$day:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/LogDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L3
  .line 308
    iget-boolean v0, v1, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L6
    iget v0, v1, Lapp/personal/habits/Habit;->limit:I
    add-int/lit8 v0, v0, 1
  :L4
  .line 309
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$13;->val$day:Ljava/time/LocalDate;
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v1
    add-int/lit8 v1, v1, 1
  .line 310
    if-le v1, v0, :L7
    const/4 v0, 0
  :L5
  .line 311
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v1 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$13;->val$h:Lapp/personal/habits/Habit;
    iget-object v2, v2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage$13;->val$day:Ljava/time/LocalDate;
    int-to-double v4, v0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/Actions;->setHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .line 312
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$13;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L6
  .line 308
    const-wide/high16 v2, 16368
    invoke-virtual { v1 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v4
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v2
    double-to-int v0, v2
    goto :L4
  :L7
    move v0, v1
    goto :L5
.end method
