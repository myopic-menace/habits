.class Lapp/personal/habits/TodayPage$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodayPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodayPage;->ringCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodayPage;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$ring:Lapp/personal/habits/Ring$RingView;

.method constructor <init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Ring$RingView;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 226
    iput-object p1, p0, Lapp/personal/habits/TodayPage$6;->this$0:Lapp/personal/habits/TodayPage;
    iput-object p2, p0, Lapp/personal/habits/TodayPage$6;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p3, p0, Lapp/personal/habits/TodayPage$6;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 227
    iget-object v0, p0, Lapp/personal/habits/TodayPage$6;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/TodayPage$6;->val$ring:Lapp/personal/habits/Ring$RingView;
    iget-object v2, p0, Lapp/personal/habits/TodayPage$6;->val$h:Lapp/personal/habits/Habit;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/HabitsPage;->menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Habit;)V
    return-void
.end method
