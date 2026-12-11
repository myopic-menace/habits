.class Lapp/personal/habits/HabitsPage$7;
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

.field final synthetic val$ring:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$sub:Landroid/widget/TextView;

.method constructor <init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 246
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$7;->this$0:Lapp/personal/habits/HabitsPage;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$7;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitsPage$7;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/HabitsPage$7;->val$sub:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 248
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$7;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 249
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 250
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$7;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
  .line 251
    if-nez v1, :L1
  :L0
  .line 255
    return-void
  :L1
  .line 252
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
  .line 253
    iget-object v3, p0, Lapp/personal/habits/HabitsPage$7;->val$ring:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v4
    invoke-static { v1, v2, v4 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v4
    invoke-virtual { v3, v4 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 254
    iget-object v3, p0, Lapp/personal/habits/HabitsPage$7;->val$sub:Landroid/widget/TextView;
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v0
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L0
.end method
