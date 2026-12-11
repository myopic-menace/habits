.class final Lapp/personal/habits/Flow;
.super Landroid/view/ViewGroup;
.source "Flow.java"

.field private final gap:I

.method constructor <init>(Landroid/content/Context;I)V
  .registers 3
  .prologue
  .line 12
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 13
    iput p2, p0, Lapp/personal/habits/Flow;->gap:I
  .line 14
    return-void
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
  .registers 2
  .prologue
  .line 8
    invoke-super { p0 }, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    return-object v0
.end method

.method protected onLayout(ZIIII)V
  .registers 18
  .prologue
  .line 41
    sub-int v0, p4, p2
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingRight()I
    move-result v1
    sub-int v4, v0, v1
  .line 42
    const/4 v3, 0
    const/4 v2, 0
    const/4 v1, 0
  .line 43
    const/4 v0, 0
  :L0
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getChildCount()I
    move-result v5
    if-ge v0, v5, :L4
  .line 44
    invoke-virtual { p0, v0 }, Lapp/personal/habits/Flow;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 45
    invoke-virtual { v5 }, Landroid/view/View;->getVisibility()I
    move-result v6
    const/16 v7, 8
    if-ne v6, v7, :L2
  :L1
  .line 43
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 46
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
  .line 47
    if-lez v3, :L3
    add-int v8, v3, v6
    if-le v8, v4, :L3
  .line 48
    const/4 v3, 0
  .line 49
    iget v8, p0, Lapp/personal/habits/Flow;->gap:I
    add-int/2addr v1, v8
    add-int/2addr v2, v1
  .line 50
    const/4 v1, 0
  :L3
  .line 52
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingLeft()I
    move-result v8
    add-int/2addr v8, v3
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingTop()I
    move-result v9
    add-int/2addr v9, v2
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingLeft()I
    move-result v10
    add-int/2addr v10, v3
    add-int/2addr v10, v6
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingTop()I
    move-result v11
    add-int/2addr v11, v2
    add-int/2addr v11, v7
    invoke-virtual { v5, v8, v9, v10, v11 }, Landroid/view/View;->layout(IIII)V
  .line 53
    iget v5, p0, Lapp/personal/habits/Flow;->gap:I
    add-int/2addr v5, v6
    add-int/2addr v3, v5
  .line 54
    invoke-static { v1, v7 }, Ljava/lang/Math;->max(II)I
    move-result v1
    goto :L1
  :L4
  .line 56
    return-void
.end method

.method protected onMeasure(II)V
  .registers 13
  .prologue
    const/4 v2, 0
  .line 18
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 19
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    if-nez v1, :L0
    const v0, 2147483647
  :L0
    move v1, v2
    move v3, v2
    move v4, v2
    move v5, v2
    move v6, v2
  :L1
  .line 21
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getChildCount()I
    move-result v7
    if-ge v1, v7, :L5
  .line 22
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Flow;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 23
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v8
    const/16 v9, 8
    if-ne v8, v9, :L3
  :L2
  .line 21
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 24
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v8
    const/high16 v9, -32768
    invoke-static { v8, v9 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v8
    invoke-static { v2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v9
    invoke-virtual { p0, v7, v8, v9 }, Lapp/personal/habits/Flow;->measureChild(Landroid/view/View;II)V
  .line 25
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v8
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
  .line 26
    if-lez v6, :L4
    add-int v9, v6, v8
    if-le v9, v0, :L4
  .line 28
    iget v6, p0, Lapp/personal/habits/Flow;->gap:I
    add-int/2addr v4, v6
    add-int/2addr v5, v4
    move v4, v2
    move v6, v2
  :L4
  .line 31
    iget v9, p0, Lapp/personal/habits/Flow;->gap:I
    add-int/2addr v8, v9
    add-int/2addr v6, v8
  .line 32
    iget v8, p0, Lapp/personal/habits/Flow;->gap:I
    sub-int v8, v6, v8
    invoke-static { v3, v8 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 33
    invoke-static { v4, v7 }, Ljava/lang/Math;->max(II)I
    move-result v4
    goto :L2
  :L5
  .line 35
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    const/high16 v1, 16384
    if-ne v0, v1, :L7
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  :L6
  .line 36
    add-int v1, v5, v4
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingTop()I
    move-result v2
    add-int/2addr v1, v2
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingBottom()I
    move-result v2
    add-int/2addr v1, v2
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/Flow;->setMeasuredDimension(II)V
  .line 37
    return-void
  :L7
  .line 35
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingLeft()I
    move-result v0
    add-int/2addr v0, v3
    invoke-virtual { p0 }, Lapp/personal/habits/Flow;->getPaddingRight()I
    move-result v1
    add-int/2addr v0, v1
    goto :L6
.end method
