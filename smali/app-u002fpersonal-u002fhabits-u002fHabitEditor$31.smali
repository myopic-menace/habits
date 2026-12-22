.class Lapp/personal/habits/HabitEditor$31;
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

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$drawRem:[Ljava/lang/Runnable;

.field final synthetic val$remList:Landroid/widget/LinearLayout;

.field final synthetic val$reminders:Ljava/util/ArrayList;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.field final synthetic val$tod:[I

.method constructor <init>(Landroid/widget/LinearLayout;Ljava/util/ArrayList;Lapp/personal/habits/MainActivity;[Ljava/lang/Runnable;Ljava/lang/Runnable;Lapp/personal/habits/U$Theme;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 516
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$31;->val$remList:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$31;->val$drawRem:[Ljava/lang/Runnable;
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$31;->val$draw:Ljava/lang/Runnable;
    iput-object p6, p0, Lapp/personal/habits/HabitEditor$31;->val$th:Lapp/personal/habits/U$Theme;
    iput-object p7, p0, Lapp/personal/habits/HabitEditor$31;->val$tod:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 10
  .prologue
    const/4 v2, 0
  .line 518
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31;->val$remList:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 519
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    invoke-static { v0 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 520
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$reminders:Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L0
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 521
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 522
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    const-string v3, "bell"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 18
    invoke-static { v1, v3, v4, v5 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 523
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v3
    const/high16 v4, 16768
    const v5, -0xb0906
    invoke-static { v1, v3, v4, v5, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 524
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16672
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v3, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 525
    const/high16 v3, 16256
    invoke-static { v3 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v7, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 526
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    const-string v3, "x"
    const v4, -0x342c18
    const/16 v5, 34
    invoke-static { v1, v3, v4, v5, v2 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v1
  .line 527
    new-instance v3, Lapp/personal/habits/HabitEditor$31$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/HabitEditor$31$1;-><init>(Lapp/personal/habits/HabitEditor$31;Ljava/lang/Integer;)V
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 530
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 531
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$31;->val$remList:Landroid/widget/LinearLayout;
    const/4 v0, -1
    const/4 v1, -2
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16576
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v8, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
  :L1
  .line 533
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$th:Lapp/personal/habits/U$Theme;
    const-string v3, "+ Add a reminder"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v3, v2, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v0
  .line 534
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 535
    new-instance v1, Lapp/personal/habits/HabitEditor$31$2;
    invoke-direct { v1, p0 }, Lapp/personal/habits/HabitEditor$31$2;-><init>(Lapp/personal/habits/HabitEditor$31;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 548
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 549
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 550
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$31;->val$remList:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 551
    return-void
.end method
