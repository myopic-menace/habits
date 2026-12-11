.class Lapp/personal/habits/HabitDetailPage$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitDetailPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitDetailPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitDetailPage;

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;)V
  .registers 2
  .prologue
  .line 102
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$3;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 103
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$3;->this$0:Lapp/personal/habits/HabitDetailPage;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$3;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v1 }, Lapp/personal/habits/HabitDetailPage;->access$100(Lapp/personal/habits/HabitDetailPage;)Ljava/time/YearMonth;
    move-result-object v1
    const-wide/16 v2, 1
    invoke-virtual { v1, v2, v3 }, Ljava/time/YearMonth;->minusMonths(J)Ljava/time/YearMonth;
    move-result-object v1
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitDetailPage;->access$102(Lapp/personal/habits/HabitDetailPage;Ljava/time/YearMonth;)Ljava/time/YearMonth;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$3;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
