.class Lapp/personal/habits/HabitDetailPage$2;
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

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$ring:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$st:Landroid/widget/TextView;

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 65
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$2;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$2;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitDetailPage$2;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/HabitDetailPage$2;->val$st:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 67
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$2;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 68
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 69
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$2;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 70
    if-nez v1, :L1
  :L0
  .line 73
    return-void
  :L1
  .line 71
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$2;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v4
    invoke-static { v1, v3, v4 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 72
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$2;->val$st:Landroid/widget/TextView;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v0
    invoke-static { v1, v3, v0 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L0
.end method
