.class Lapp/personal/habits/HabitEditor$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$lines:[I

.field final synthetic val$linesHolder:Landroid/widget/LinearLayout;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.method constructor <init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 207
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$6;->val$linesHolder:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$6;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$6;->val$th:Lapp/personal/habits/U$Theme;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$6;->val$lines:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 8
  .prologue
  .line 209
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$6;->val$linesHolder:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 210
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$6;->val$linesHolder:Landroid/widget/LinearLayout;
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$6;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v2, p0, Lapp/personal/habits/HabitEditor$6;->val$lines:[I
    const/4 v3, 0
    aget v2, v2, v3
    const/4 v3, 1
    const/16 v4, 10
    new-instance v5, Lapp/personal/habits/HabitEditor$6$1;
    invoke-direct { v5, p0 }, Lapp/personal/habits/HabitEditor$6$1;-><init>(Lapp/personal/habits/HabitEditor$6;)V
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 213
    return-void
.end method
