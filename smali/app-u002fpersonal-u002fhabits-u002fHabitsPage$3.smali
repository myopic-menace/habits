.class Lapp/personal/habits/HabitsPage$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitsPage;->tap(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)Z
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
  .line 174
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$3;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$3;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitsPage$3;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 175
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$3;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$3;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$3;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    return-void
.end method
