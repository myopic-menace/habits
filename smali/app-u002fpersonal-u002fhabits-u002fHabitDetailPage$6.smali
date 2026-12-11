.class Lapp/personal/habits/HabitDetailPage$6;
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

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 152
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$6;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$6;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 153
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$6;->this$0:Lapp/personal/habits/HabitDetailPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitDetailPage;->access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$6;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    return-void
.end method
