.class Lapp/personal/habits/HabitsPage$6;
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

.field final synthetic val$row:Landroid/widget/LinearLayout;

.method constructor <init>(Lapp/personal/habits/HabitsPage;Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 242
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$6;->this$0:Lapp/personal/habits/HabitsPage;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$6;->val$row:Landroid/widget/LinearLayout;
    iput-object p3, p0, Lapp/personal/habits/HabitsPage$6;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 243
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$6;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$6;->val$row:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$6;->val$h:Lapp/personal/habits/Habit;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/HabitsPage;->menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Habit;)V
    return-void
.end method
