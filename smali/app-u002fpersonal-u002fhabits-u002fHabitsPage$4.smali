.class Lapp/personal/habits/HabitsPage$4;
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

.field final synthetic val$dots:Landroid/widget/LinearLayout;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$ring:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$sub:Landroid/widget/TextView;

.method constructor <init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 233
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$4;->this$0:Lapp/personal/habits/HabitsPage;
    iput-object p2, p0, Lapp/personal/habits/HabitsPage$4;->val$h:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitsPage$4;->val$ring:Lapp/personal/habits/Ring$RingView;
    iput-object p4, p0, Lapp/personal/habits/HabitsPage$4;->val$sub:Landroid/widget/TextView;
    iput-object p5, p0, Lapp/personal/habits/HabitsPage$4;->val$dots:Landroid/widget/LinearLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 234
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$4;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$4;->val$h:Lapp/personal/habits/Habit;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage$4;->val$ring:Lapp/personal/habits/Ring$RingView;
    iget-object v3, p0, Lapp/personal/habits/HabitsPage$4;->val$sub:Landroid/widget/TextView;
    iget-object v4, p0, Lapp/personal/habits/HabitsPage$4;->val$dots:Landroid/widget/LinearLayout;
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/HabitsPage;->tap(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)Z
    return-void
.end method
