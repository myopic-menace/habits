.class Lapp/personal/habits/TodayPage$4;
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

.field final synthetic val$sub:Landroid/widget/TextView;

.method constructor <init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 210
    iput-object p1, p0, Lapp/personal/habits/TodayPage$4;->this$0:Lapp/personal/habits/TodayPage;
    iput-object p2, p0, Lapp/personal/habits/TodayPage$4;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/TodayPage$4;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/TodayPage$4;->val$sub:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 212
    iget-object v0, p0, Lapp/personal/habits/TodayPage$4;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/TodayPage$4;->val$h:Lapp/personal/habits/Habit;
    iget-object v2, p0, Lapp/personal/habits/TodayPage$4;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-static { v0, v1, v2, v3, v3 }, Lapp/personal/habits/HabitsPage;->tap(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)Z
    move-result v0
    if-eqz v0, :L0
  .line 213
    iget-object v0, p0, Lapp/personal/habits/TodayPage$4;->this$0:Lapp/personal/habits/TodayPage;
    invoke-static { v0 }, Lapp/personal/habits/TodayPage;->access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 214
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 215
    iget-object v1, p0, Lapp/personal/habits/TodayPage$4;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 216
    if-eqz v1, :L0
    iget-object v2, p0, Lapp/personal/habits/TodayPage$4;->val$sub:Landroid/widget/TextView;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v0
    invoke-static { v1, v3, v0 }, Lapp/personal/habits/TodayPage;->small(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 218
    return-void
.end method
