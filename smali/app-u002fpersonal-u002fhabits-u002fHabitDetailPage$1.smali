.class Lapp/personal/habits/HabitDetailPage$1;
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
  .line 60
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$1;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$1;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitDetailPage$1;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/HabitDetailPage$1;->val$st:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 61
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$1;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$1;->val$h:Lapp/personal/habits/Habit;
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage$1;->val$ring:Lapp/personal/habits/Ring$RingView;
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage$1;->val$st:Landroid/widget/TextView;
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/HabitsPage;->tap(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)Z
    return-void
.end method
