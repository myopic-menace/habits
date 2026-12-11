.class Lapp/personal/habits/HabitsPage$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitsPage;->card(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitsPage;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.method constructor <init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 236
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$5;->this$0:Lapp/personal/habits/HabitsPage;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$5;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 238
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$5;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$5;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 239
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$5;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 240
    return-void
.end method
