.class Lapp/personal/habits/ListEditor$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ListEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$byDate:Landroid/widget/TextView;

.field final synthetic val$byHand:Landroid/widget/TextView;

.field final synthetic val$check:Landroid/widget/TextView;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$sort:[I

.field final synthetic val$sortLabel:Landroid/widget/TextView;

.field final synthetic val$sorts:Landroid/widget/LinearLayout;

.field final synthetic val$tasks:Landroid/widget/TextView;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.field final synthetic val$type:[I

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 12
  .prologue
  .line 53
    iput-object p1, p0, Lapp/personal/habits/ListEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/ListEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iput-object p3, p0, Lapp/personal/habits/ListEditor$1;->val$tasks:Landroid/widget/TextView;
    iput-object p4, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    iput-object p5, p0, Lapp/personal/habits/ListEditor$1;->val$sortLabel:Landroid/widget/TextView;
    iput-object p6, p0, Lapp/personal/habits/ListEditor$1;->val$sorts:Landroid/widget/LinearLayout;
    iput-object p7, p0, Lapp/personal/habits/ListEditor$1;->val$byDate:Landroid/widget/TextView;
    iput-object p8, p0, Lapp/personal/habits/ListEditor$1;->val$sort:[I
    iput-object p9, p0, Lapp/personal/habits/ListEditor$1;->val$byHand:Landroid/widget/TextView;
    iput-object p10, p0, Lapp/personal/habits/ListEditor$1;->val$check:Landroid/widget/TextView;
    iput-object p11, p0, Lapp/personal/habits/ListEditor$1;->val$hint:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .prologue
    const/16 v3, 8
    const/4 v1, 1
    const/4 v2, 0
  .line 55
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/ListEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v6, p0, Lapp/personal/habits/ListEditor$1;->val$tasks:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    aget v0, v0, v2
    if-nez v0, :L7
    move v0, v1
  :L0
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v6, v0, v7 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 56
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$sortLabel:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    aget v0, v0, v2
    if-nez v0, :L8
    move v0, v2
  :L1
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 57
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$sorts:Landroid/widget/LinearLayout;
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    aget v4, v4, v2
    if-nez v4, :L2
    move v3, v2
  :L2
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 58
    iget-object v3, p0, Lapp/personal/habits/ListEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/ListEditor$1;->val$byDate:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$sort:[I
    aget v0, v0, v2
    if-nez v0, :L9
    move v0, v1
  :L3
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v0, v6 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 59
    iget-object v3, p0, Lapp/personal/habits/ListEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/ListEditor$1;->val$byHand:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$sort:[I
    aget v0, v0, v2
    if-ne v0, v1, :L10
    move v0, v1
  :L4
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v0, v6 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 60
    iget-object v3, p0, Lapp/personal/habits/ListEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/ListEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/ListEditor$1;->val$check:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    aget v0, v0, v2
    if-ne v0, v1, :L11
    move v0, v1
  :L5
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v0, v6 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 61
    iget-object v3, p0, Lapp/personal/habits/ListEditor$1;->val$hint:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/ListEditor$1;->val$type:[I
    aget v0, v0, v2
    if-ne v0, v1, :L12
  .line 62
    const-string v0, "No dates. Checked items move to \u201cGot it\u201d so you can re-add them in one tap."
  :L6
  .line 61
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 64
    return-void
  :L7
    move v0, v2
  .line 55
    goto :L0
  :L8
    move v0, v3
  .line 56
    goto :L1
  :L9
    move v0, v2
  .line 58
    goto :L3
  :L10
    move v0, v2
  .line 59
    goto :L4
  :L11
    move v0, v2
  .line 60
    goto :L5
  :L12
  .line 63
    const-string v0, "Tasks with due dates, repeats and reminders."
    goto :L6
.end method
