.class final Lapp/personal/habits/DragList;
.super Landroid/widget/LinearLayout;
.source "DragList.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/DragList$OnReorder;
  }
.end annotation

.field private cb:Lapp/personal/habits/DragList$OnReorder;

.field private centers:[F

.field private dragging:Landroid/view/View;

.field private footprint:I

.field private from:I

.field private final ids:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private startRawY:F

.field private startScroll:I

.field private to:I

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 34
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 24
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/DragList;->ids:Ljava/util/List;
  .line 35
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lapp/personal/habits/DragList;->setOrientation(I)V
  .line 36
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/DragList;->setClipChildren(Z)V
  .line 37
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/DragList;Landroid/view/View;F)V
  .registers 3
  .prologue
  .line 19
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/DragList;->start(Landroid/view/View;F)V
    return-void
.end method

.method static synthetic access$100(Lapp/personal/habits/DragList;F)V
  .registers 2
  .prologue
  .line 19
    invoke-direct { p0, p1 }, Lapp/personal/habits/DragList;->move(F)V
    return-void
.end method

.method static synthetic access$200(Lapp/personal/habits/DragList;)V
  .registers 1
  .prologue
  .line 19
    invoke-direct { p0 }, Lapp/personal/habits/DragList;->drop()V
    return-void
.end method

.method private drop()V
  .registers 7
  .prologue
    const/4 v0, 0
    const/4 v5, 0
    const/high16 v4, 16256
  .line 129
    iget-object v1, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
    if-nez v1, :L1
  :L0
  .line 148
    return-void
  :L1
  .line 130
    iget-object v1, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
  .line 131
    const/4 v2, 0
    iput-object v2, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
  .line 132
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    invoke-interface { v2, v0 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L2
  .line 133
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L3
  .line 134
    invoke-virtual { p0, v0 }, Lapp/personal/habits/DragList;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 135
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 136
    invoke-virtual { v2, v5 }, Landroid/view/View;->setTranslationY(F)V
  .line 133
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 138
    invoke-virtual { v1, v5 }, Landroid/view/View;->setTranslationZ(F)V
  .line 139
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 120
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 140
    iget v0, p0, Lapp/personal/habits/DragList;->to:I
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
    if-eq v0, v2, :L0
  .line 141
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 142
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
    invoke-virtual { p0, v2 }, Lapp/personal/habits/DragList;->removeViewAt(I)V
  .line 143
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    invoke-virtual { p0, v1, v2, v0 }, Lapp/personal/habits/DragList;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 144
    iget-object v0, p0, Lapp/personal/habits/DragList;->ids:Ljava/util/List;
    iget v1, p0, Lapp/personal/habits/DragList;->from:I
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 145
    iget-object v1, p0, Lapp/personal/habits/DragList;->ids:Ljava/util/List;
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    invoke-interface { v1, v2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 146
    iget-object v0, p0, Lapp/personal/habits/DragList;->cb:Lapp/personal/habits/DragList$OnReorder;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/DragList;->cb:Lapp/personal/habits/DragList$OnReorder;
    new-instance v1, Ljava/util/ArrayList;
    iget-object v2, p0, Lapp/personal/habits/DragList;->ids:Ljava/util/List;
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-interface { v0, v1 }, Lapp/personal/habits/DragList$OnReorder;->onReorder(Ljava/util/List;)V
    goto :L0
.end method

.method private move(F)V
  .registers 8
  .prologue
    const/high16 v5, 16672
    const/4 v1, 0
  .line 95
    iget-object v0, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 126
    return-void
  :L1
  .line 96
    invoke-direct { p0 }, Lapp/personal/habits/DragList;->scroller()Landroid/widget/ScrollView;
    move-result-object v0
  .line 98
    if-eqz v0, :L2
  .line 99
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
  .line 100
    invoke-virtual { v0, v2 }, Landroid/widget/ScrollView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z
  .line 101
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getContext()Landroid/content/Context;
    move-result-object v3
    const/high16 v4, 16992
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
  .line 102
    iget v4, v2, Landroid/graphics/Rect;->top:I
    add-int/2addr v4, v3
    int-to-float v4, v4
    cmpg-float v4, p1, v4
    if-gez v4, :L6
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    neg-int v2, v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ScrollView;->scrollBy(II)V
  :L2
  .line 105
    if-nez v0, :L7
    move v0, v1
  :L3
  .line 106
    iget v2, p0, Lapp/personal/habits/DragList;->startRawY:F
    sub-float v2, p1, v2
    int-to-float v0, v0
    add-float/2addr v0, v2
  .line 107
    iget-object v2, p0, Lapp/personal/habits/DragList;->centers:[F
    iget v3, p0, Lapp/personal/habits/DragList;->from:I
    aget v2, v2, v3
    neg-float v2, v2
    iget-object v3, p0, Lapp/personal/habits/DragList;->centers:[F
    iget-object v4, p0, Lapp/personal/habits/DragList;->centers:[F
    array-length v4, v4
    add-int/lit8 v4, v4, -1
    aget v3, v3, v4
    iget-object v4, p0, Lapp/personal/habits/DragList;->centers:[F
    iget v5, p0, Lapp/personal/habits/DragList;->from:I
    aget v4, v4, v5
    sub-float/2addr v3, v4
  .line 108
    invoke-static { v3, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 109
    iget-object v2, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setTranslationY(F)V
  .line 110
    iget-object v2, p0, Lapp/personal/habits/DragList;->centers:[F
    iget v3, p0, Lapp/personal/habits/DragList;->from:I
    aget v2, v2, v3
    add-float v4, v2, v0
  .line 111
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
  .line 112
    iget v0, p0, Lapp/personal/habits/DragList;->from:I
    add-int/lit8 v0, v0, 1
  :L4
    iget-object v3, p0, Lapp/personal/habits/DragList;->centers:[F
    array-length v3, v3
    if-ge v0, v3, :L8
    iget-object v3, p0, Lapp/personal/habits/DragList;->centers:[F
    aget v3, v3, v0
    cmpl-float v3, v4, v3
    if-lez v3, :L5
    move v2, v0
  :L5
    add-int/lit8 v0, v0, 1
    goto :L4
  :L6
  .line 103
    iget v2, v2, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v2, v3
    int-to-float v2, v2
    cmpl-float v2, p1, v2
    if-lez v2, :L2
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ScrollView;->scrollBy(II)V
    goto :L2
  :L7
  .line 105
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->getScrollY()I
    move-result v0
    iget v2, p0, Lapp/personal/habits/DragList;->startScroll:I
    sub-int/2addr v0, v2
    goto :L3
  :L8
  .line 113
    iget v0, p0, Lapp/personal/habits/DragList;->from:I
    add-int/lit8 v3, v0, -1
    move v0, v2
  :L9
    if-ltz v3, :L11
    iget-object v2, p0, Lapp/personal/habits/DragList;->centers:[F
    aget v2, v2, v3
    cmpg-float v2, v4, v2
    if-gez v2, :L10
    move v0, v3
  :L10
    add-int/lit8 v3, v3, -1
    goto :L9
  :L11
  .line 114
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    if-eq v0, v2, :L12
  .line 115
    iput v0, p0, Lapp/personal/habits/DragList;->to:I
  .line 116
    iget-object v0, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/view/View;->performHapticFeedback(I)Z
  :L12
  .line 118
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L0
  .line 119
    iget v0, p0, Lapp/personal/habits/DragList;->from:I
    if-ne v1, v0, :L14
  :L13
  .line 118
    add-int/lit8 v1, v1, 1
    goto :L12
  :L14
  .line 120
    const/4 v0, 0
  .line 121
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
    iget v3, p0, Lapp/personal/habits/DragList;->to:I
    if-ge v2, v3, :L16
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
    if-le v1, v2, :L16
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    if-gt v1, v2, :L16
    iget v0, p0, Lapp/personal/habits/DragList;->footprint:I
    neg-int v0, v0
    int-to-float v0, v0
  :L15
  .line 123
    invoke-virtual { p0, v1 }, Lapp/personal/habits/DragList;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 124
    invoke-virtual { v2 }, Landroid/view/View;->getTranslationY()F
    move-result v3
    cmpl-float v3, v3, v0
    if-eqz v3, :L13
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 140
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L13
  :L16
  .line 122
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    iget v3, p0, Lapp/personal/habits/DragList;->from:I
    if-ge v2, v3, :L15
    iget v2, p0, Lapp/personal/habits/DragList;->to:I
    if-lt v1, v2, :L15
    iget v2, p0, Lapp/personal/habits/DragList;->from:I
    if-ge v1, v2, :L15
    iget v0, p0, Lapp/personal/habits/DragList;->footprint:I
    int-to-float v0, v0
    goto :L15
.end method

.method private scroller()Landroid/widget/ScrollView;
  .registers 3
  .prologue
  .line 68
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
  .line 69
    if-eqz v0, :L1
    instance-of v1, v0, Landroid/widget/ScrollView;
    if-nez v1, :L1
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L1
  .line 70
    check-cast v0, Landroid/widget/ScrollView;
    return-object v0
.end method

.method private start(Landroid/view/View;F)V
  .registers 11
  .prologue
    const v7, 1065604874
    const/4 v1, 0
  .line 74
    iget-object v0, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
    if-eqz v0, :L1
  :L0
  .line 92
    return-void
  :L1
  .line 75
    iput-object p1, p0, Lapp/personal/habits/DragList;->dragging:Landroid/view/View;
  .line 76
    invoke-virtual { p0, p1 }, Lapp/personal/habits/DragList;->indexOfChild(Landroid/view/View;)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/DragList;->to:I
    iput v0, p0, Lapp/personal/habits/DragList;->from:I
  .line 77
    iput p2, p0, Lapp/personal/habits/DragList;->startRawY:F
  .line 78
    invoke-direct { p0 }, Lapp/personal/habits/DragList;->scroller()Landroid/widget/ScrollView;
    move-result-object v0
  .line 79
    if-nez v0, :L4
    move v0, v1
  :L2
    iput v0, p0, Lapp/personal/habits/DragList;->startScroll:I
  .line 80
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getChildCount()I
    move-result v2
  .line 81
    new-array v0, v2, [F
    iput-object v0, p0, Lapp/personal/habits/DragList;->centers:[F
    move v0, v1
  :L3
  .line 82
    if-ge v0, v2, :L5
  .line 83
    invoke-virtual { p0, v0 }, Lapp/personal/habits/DragList;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 84
    iget-object v4, p0, Lapp/personal/habits/DragList;->centers:[F
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual { v3 }, Landroid/view/View;->getHeight()I
    move-result v3
    int-to-float v3, v3
    const/high16 v6, 16384
    div-float/2addr v3, v6
    add-float/2addr v3, v5
    aput v3, v4, v0
  .line 82
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 79
    invoke-virtual { v0 }, Landroid/widget/ScrollView;->getScrollY()I
    move-result v0
    goto :L2
  :L5
  .line 86
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 87
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v2
    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v2, v3
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v2
    iput v0, p0, Lapp/personal/habits/DragList;->footprint:I
  .line 88
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    const/4 v2, 1
    invoke-interface { v0, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 89
    invoke-virtual { p0 }, Lapp/personal/habits/DragList;->getContext()Landroid/content/Context;
    move-result-object v0
    const/high16 v2, 16672
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setTranslationZ(F)V
  .line 90
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const v2, 1064011039
    invoke-virtual { v0, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 120
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 91
    invoke-virtual { p1, v1 }, Landroid/view/View;->performHapticFeedback(I)Z
    goto/16 :L0
.end method

.method add(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/widget/LinearLayout$LayoutParams;)V
  .registers 6
  .prologue
  .line 45
    invoke-virtual { p0, p1, p4 }, Lapp/personal/habits/DragList;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 46
    iget-object v0, p0, Lapp/personal/habits/DragList;->ids:Ljava/util/List;
    invoke-interface { v0, p3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 47
    new-instance v0, Lapp/personal/habits/DragList$1;
    invoke-direct { v0, p0, p1 }, Lapp/personal/habits/DragList$1;-><init>(Lapp/personal/habits/DragList;Landroid/view/View;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 65
    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .prologue
  .line 19
    invoke-super { p0 }, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 19
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 19
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
  .registers 2
  .prologue
  .line 19
    invoke-super { p0 }, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    return-object v0
.end method

.method setOnReorder(Lapp/personal/habits/DragList$OnReorder;)V
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lapp/personal/habits/DragList;->cb:Lapp/personal/habits/DragList$OnReorder;
  .line 41
    return-void
.end method
