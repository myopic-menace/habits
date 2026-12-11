.class Lapp/personal/habits/HabitDetailPage$14;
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
  .line 315
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$14;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$14;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitDetailPage$14;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 317
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$14;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$14;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$14;->val$day:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->toggleSkip(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
  .line 318
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$14;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 319
    return-void
.end method
