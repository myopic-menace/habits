.class Lapp/personal/habits/HabitDetailPage$11;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitDetailPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitDetailPage;->entries(Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitDetailPage;

.field final synthetic val$days:Ljava/util/List;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$more:Landroid/widget/TextView;

.field final synthetic val$shown:[I

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/HabitDetailPage;Ljava/util/List;[ILandroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 200
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage$11;->this$0:Lapp/personal/habits/HabitDetailPage;
    iput-object p2, p0, Lapp/personal/habits/HabitDetailPage$11;->val$days:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/HabitDetailPage$11;->val$shown:[I
    iput-object p4, p0, Lapp/personal/habits/HabitDetailPage$11;->val$list:Landroid/widget/LinearLayout;
    iput-object p5, p0, Lapp/personal/habits/HabitDetailPage$11;->val$h:Lapp/personal/habits/Habit;
    iput-object p6, p0, Lapp/personal/habits/HabitDetailPage$11;->val$today:Ljava/time/LocalDate;
    iput-object p7, p0, Lapp/personal/habits/HabitDetailPage$11;->val$more:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 11
  .prologue
    const/4 v2, 0
  .line 202
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$11;->val$days:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$11;->val$shown:[I
    aget v1, v1, v2
    add-int/lit8 v1, v1, 30
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v7
  .line 203
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$11;->val$shown:[I
    aget v0, v0, v2
    move v6, v0
  :L0
    if-ge v6, v7, :L1
    iget-object v8, p0, Lapp/personal/habits/HabitDetailPage$11;->val$list:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$11;->this$0:Lapp/personal/habits/HabitDetailPage;
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage$11;->val$h:Lapp/personal/habits/Habit;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$11;->val$days:Ljava/util/List;
    invoke-interface { v0, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    iget-object v4, p0, Lapp/personal/habits/HabitDetailPage$11;->val$today:Ljava/time/LocalDate;
    invoke-static { v1, v3, v0, v4 }, Lapp/personal/habits/HabitDetailPage;->access$200(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;)Landroid/view/View;
    move-result-object v9
    const/4 v0, -1
    const/4 v1, -2
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage$11;->this$0:Lapp/personal/habits/HabitDetailPage;
    const/high16 v4, 16640
    invoke-static { v3, v4 }, Lapp/personal/habits/HabitDetailPage;->access$300(Lapp/personal/habits/HabitDetailPage;F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v8, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L0
  :L1
  .line 204
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$11;->val$shown:[I
    aput v7, v0, v2
  .line 205
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage$11;->val$more:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage$11;->val$days:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v7, v1, :L3
  :L2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 206
    return-void
  :L3
  .line 205
    const/16 v2, 8
    goto :L2
.end method
