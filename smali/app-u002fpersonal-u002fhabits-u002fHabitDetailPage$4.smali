.class Lapp/personal/habits/HabitDetailPage$4;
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

.field final synthetic val$canNext:Z

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 105
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$4;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-boolean p2, p0, Lapp/personal/habits/HabitDetailPage$4;->val$canNext:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 107
    iget-boolean v0, p0, Lapp/personal/habits/HabitDetailPage$4;->val$canNext:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$4;->this$0:Lapp/personal/habits/HabitDetailPage;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$4;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v1 }, Lapp/personal/habits/HabitDetailPage;->access$100(Lapp/personal/habits/HabitDetailPage;)Ljava/time/YearMonth;
    move-result-object v1
    const-wide/16 v2, 1
    invoke-virtual { v1, v2, v3 }, Ljava/time/YearMonth;->plusMonths(J)Ljava/time/YearMonth;
    move-result-object v1
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitDetailPage;->access$102(Lapp/personal/habits/HabitDetailPage;Ljava/time/YearMonth;)Ljava/time/YearMonth;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$4;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  :L0
  .line 108
    return-void
.end method
