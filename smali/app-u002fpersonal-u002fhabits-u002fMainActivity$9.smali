.class Lapp/personal/habits/MainActivity$9;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnApplyWindowInsetsListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->buildShell()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$bar:Landroid/widget/FrameLayout;

.field final synthetic val$barLp:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$col:Landroid/widget/LinearLayout;

.field final synthetic val$ulp:Landroid/widget/FrameLayout$LayoutParams;

.method constructor <init>(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/FrameLayout$LayoutParams;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 447
    iput-object p1, p0, Lapp/personal/habits/MainActivity$9;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$9;->val$col:Landroid/widget/LinearLayout;
    iput-object p3, p0, Lapp/personal/habits/MainActivity$9;->val$bar:Landroid/widget/FrameLayout;
    iput-object p4, p0, Lapp/personal/habits/MainActivity$9;->val$barLp:Landroid/widget/FrameLayout$LayoutParams;
    iput-object p5, p0, Lapp/personal/habits/MainActivity$9;->val$ulp:Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
  .registers 12
  .prologue
    const/4 v1, 0
  .line 449
    invoke-static { }, Landroid/view/WindowInsets$Type;->systemBars()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;
    move-result-object v2
  .line 450
    invoke-static { }, Landroid/view/WindowInsets$Type;->ime()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;
    move-result-object v3
  .line 451
    iget-object v0, p0, Lapp/personal/habits/MainActivity$9;->val$col:Landroid/widget/LinearLayout;
    iget v4, v2, Landroid/graphics/Insets;->left:I
    iget v5, v2, Landroid/graphics/Insets;->top:I
    iget v6, v2, Landroid/graphics/Insets;->right:I
    iget v7, v3, Landroid/graphics/Insets;->bottom:I
    iget v8, v2, Landroid/graphics/Insets;->bottom:I
    sub-int/2addr v7, v8
    invoke-static { v1, v7 }, Ljava/lang/Math;->max(II)I
    move-result v7
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 452
    iget v0, v3, Landroid/graphics/Insets;->bottom:I
    iget v4, v2, Landroid/graphics/Insets;->bottom:I
    if-le v0, v4, :L3
    const/4 v0, 1
  :L0
  .line 453
    iget-object v4, p0, Lapp/personal/habits/MainActivity$9;->val$bar:Landroid/widget/FrameLayout;
    if-eqz v0, :L1
    const/16 v1, 8
  :L1
    invoke-virtual { v4, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 454
    iget-object v1, p0, Lapp/personal/habits/MainActivity$9;->val$barLp:Landroid/widget/FrameLayout$LayoutParams;
    iget v4, v2, Landroid/graphics/Insets;->bottom:I
    iget-object v5, p0, Lapp/personal/habits/MainActivity$9;->this$0:Lapp/personal/habits/MainActivity;
    const/high16 v6, 16704
    invoke-static { v5, v6 }, Lapp/personal/habits/MainActivity;->access$800(Lapp/personal/habits/MainActivity;F)I
    move-result v5
    add-int/2addr v4, v5
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 455
    iget-object v1, p0, Lapp/personal/habits/MainActivity$9;->val$bar:Landroid/widget/FrameLayout;
    iget-object v4, p0, Lapp/personal/habits/MainActivity$9;->val$barLp:Landroid/widget/FrameLayout$LayoutParams;
    invoke-virtual { v1, v4 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 456
    iget-object v1, p0, Lapp/personal/habits/MainActivity$9;->val$ulp:Landroid/widget/FrameLayout$LayoutParams;
    if-eqz v0, :L4
    iget v0, v3, Landroid/graphics/Insets;->bottom:I
  :L2
    iget-object v2, p0, Lapp/personal/habits/MainActivity$9;->this$0:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16640
    invoke-static { v2, v3 }, Lapp/personal/habits/MainActivity;->access$800(Lapp/personal/habits/MainActivity;F)I
    move-result v2
    add-int/2addr v0, v2
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 457
    iget-object v0, p0, Lapp/personal/habits/MainActivity$9;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$900(Lapp/personal/habits/MainActivity;)Landroid/widget/LinearLayout;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/MainActivity$9;->val$ulp:Landroid/widget/FrameLayout$LayoutParams;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 458
    sget-object v0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;
    return-object v0
  :L3
    move v0, v1
  .line 452
    goto :L0
  :L4
  .line 456
    iget v0, v2, Landroid/graphics/Insets;->bottom:I
    iget-object v2, p0, Lapp/personal/habits/MainActivity$9;->this$0:Lapp/personal/habits/MainActivity;
    const/high16 v3, 17064
    invoke-static { v2, v3 }, Lapp/personal/habits/MainActivity;->access$800(Lapp/personal/habits/MainActivity;F)I
    move-result v2
    add-int/2addr v0, v2
    goto :L2
.end method
