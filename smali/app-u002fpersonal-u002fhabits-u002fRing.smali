.class final Lapp/personal/habits/Ring;
.super Ljava/lang/Object;
.source "Ring.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Ring$Look;,
    Lapp/personal/habits/Ring$RingView;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static alpha(II)I
  .registers 4
  .prologue
  .line 18
    const v0, 16777215
    and-int/2addr v0, p0
    shl-int/lit8 v1, p1, 24
    or-int/2addr v0, v1
    return v0
.end method

.method static bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
  .registers 7
  .prologue
  .line 135
    const/16 v0, 8
    int-to-float v1, p1
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v2
    const/high16 v2, 16128
    add-float/2addr v1, v2
    float-to-int v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 136
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v0, v1 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 137
    new-instance v2, Landroid/graphics/Canvas;
    invoke-direct { v2, v1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    int-to-float v0, v0
    iget v3, p2, Lapp/personal/habits/Ring$Look;->progress:F
    invoke-static { p0, v2, v0, p2, v3 }, Lapp/personal/habits/Ring;->draw(Landroid/content/Context;Landroid/graphics/Canvas;FLapp/personal/habits/Ring$Look;F)V
  .line 138
    return-object v1
.end method

.method static draw(Landroid/content/Context;Landroid/graphics/Canvas;FLapp/personal/habits/Ring$Look;F)V
  .registers 13
  .prologue
    const/4 v7, 1
    const v6, -15260098
    const/high16 v1, 16128
  .line 64
    invoke-static { p0, p1, p2, p3, p4 }, Lapp/personal/habits/Ring;->drawRing(Landroid/content/Context;Landroid/graphics/Canvas;FLapp/personal/habits/Ring$Look;F)V
  .line 65
    iget v0, p3, Lapp/personal/habits/Ring$Look;->badge:I
    if-lez v0, :L2
  .line 66
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2, v7 }, Landroid/graphics/Paint;-><init>(I)V
  .line 67
    const v0, 1045220557
    mul-float v3, p2, v0
    sub-float v0, p2, v3
    sub-float v4, v0, v1
    sub-float v0, p2, v3
    sub-float v5, v0, v1
  .line 68
    invoke-virtual { v2, v6 }, Landroid/graphics/Paint;->setColor(I)V
  .line 69
    invoke-virtual { p1, v4, v5, v3, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 70
    const v0, -985862
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 71
    const/high16 v0, 16320
    const v1, 1022739087
    mul-float/2addr v1, p2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    sub-float v0, v3, v0
    invoke-virtual { p1, v4, v5, v0, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 72
    invoke-virtual { v2, v6 }, Landroid/graphics/Paint;->setColor(I)V
  .line 73
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 74
    iget v0, p3, Lapp/personal/habits/Ring$Look;->badge:I
    const/16 v1, 99
    if-le v0, v1, :L3
    const-string v0, "99"
  :L0
  .line 75
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-le v1, v7, :L4
    const/high16 v1, 16256
  :L1
    mul-float/2addr v1, v3
    invoke-virtual { v2, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 76
    invoke-static { }, Lapp/personal/habits/U;->medium()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 77
    invoke-virtual { v2 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v1
  .line 78
    iget v3, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F
    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F
    add-float/2addr v1, v3
    const/high16 v3, 16384
    div-float/2addr v1, v3
    sub-float v1, v5, v1
    invoke-virtual { p1, v0, v4, v1, v2 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L2
  .line 80
    return-void
  :L3
  .line 74
    iget v0, p3, Lapp/personal/habits/Ring$Look;->badge:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L4
  .line 75
    const v1, 1067030938
    goto :L1
.end method

.method private static drawRing(Landroid/content/Context;Landroid/graphics/Canvas;FLapp/personal/habits/Ring$Look;F)V
  .registers 14
  .prologue
  .line 83
    new-instance v5, Landroid/graphics/Paint;
    const/4 v0, 1
    invoke-direct { v5, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 84
    const/high16 v0, 16384
    const v1, 1034818683
    mul-float/2addr v1, p2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 85
    const/high16 v0, 16384
    div-float v8, p2, v0
  .line 86
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v0, 16384
    div-float v0, v2, v0
    const/high16 v3, 16256
    add-float/2addr v0, v3
    const/high16 v3, 16384
    div-float v3, v2, v3
    const/high16 v4, 16256
    add-float/2addr v3, v4
    const/high16 v4, 16384
    div-float v4, v2, v4
    sub-float v4, p2, v4
    const/high16 v6, 16256
    sub-float/2addr v4, v6
    const/high16 v6, 16384
    div-float v6, v2, v6
    sub-float v6, p2, v6
    const/high16 v7, 16256
    sub-float/2addr v6, v7
    invoke-direct { v1, v0, v3, v4, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 88
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->running:Z
    if-eqz v0, :L4
    const-string v0, "player-pause"
    move-object v6, v0
  :L0
  .line 89
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->done:Z
    if-eqz v0, :L5
  .line 90
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 91
    iget v0, p3, Lapp/personal/habits/Ring$Look;->color:I
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 92
    const/high16 v0, 16256
    sub-float v0, v8, v0
    invoke-virtual { p1, v8, v8, v0, v5 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 93
    const v7, -15260098
  .line 94
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    const-string v6, "check"
  :L1
  .line 112
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L9
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->running:Z
    if-nez v0, :L2
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-nez v0, :L2
    const-string v0, "check"
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  :L2
  .line 113
    invoke-static { p0, v6, v7 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 114
    if-eqz v0, :L9
  .line 115
    const v1, 1055622431
    mul-float/2addr v1, p2
    float-to-int v1, v1
  .line 116
    int-to-float v2, v1
    sub-float v2, p2, v2
    const/high16 v3, 16384
    div-float/2addr v2, v3
    float-to-int v2, v2
  .line 117
    add-int v3, v2, v1
    add-int/2addr v1, v2
    invoke-virtual { v0, v2, v2, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 118
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L3
  .line 132
    return-void
  :L4
  .line 88
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
    move-object v6, v0
    goto :L0
  :L5
  .line 96
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-eqz v0, :L8
    const v0, -1070904
    move v7, v0
  :L6
  .line 97
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 98
    const/16 v0, 20
    invoke-static { v7, v0 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v0
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 99
    sub-float v0, v8, v2
    invoke-virtual { p1, v8, v8, v0, v5 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 100
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 101
    invoke-virtual { v5, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 102
    const/16 v0, 64
    invoke-static { v7, v0 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v0
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 103
    invoke-virtual { p1, v1, v5 }, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 104
    const/4 v0, 0
    cmpl-float v0, p4, v0
    if-lez v0, :L7
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-nez v0, :L7
  .line 105
    invoke-virtual { v5, v7 }, Landroid/graphics/Paint;->setColor(I)V
  .line 106
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v5, v0 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 107
    const/high16 v2, -15692
    const/high16 v0, 17332
    const/high16 v3, 16256
    invoke-static { v3, p4 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    mul-float/2addr v3, v0
    const/4 v4, 0
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  :L7
  .line 110
    iget-boolean v0, p3, Lapp/personal/habits/Ring$Look;->slipped:Z
    if-eqz v0, :L1
    const-string v6, "x"
    goto/16 :L1
  :L8
  .line 96
    iget v0, p3, Lapp/personal/habits/Ring$Look;->color:I
    move v7, v0
    goto :L6
  :L9
  .line 122
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L11
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
  :L10
  .line 123
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L3
  .line 124
    new-instance v1, Landroid/graphics/Paint;
    const/4 v2, 1
    invoke-direct { v1, v2 }, Landroid/graphics/Paint;-><init>(I)V
  .line 125
    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 126
    const v2, 1053609165
    mul-float/2addr v2, p2
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 127
    invoke-virtual { v1, v7 }, Landroid/graphics/Paint;->setColor(I)V
  .line 128
    invoke-static { }, Lapp/personal/habits/U;->medium()Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 129
    invoke-virtual { v1 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v2
  .line 130
    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F
    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F
    add-float/2addr v2, v3
    const/high16 v3, 16384
    div-float/2addr v2, v3
    sub-float v2, v8, v2
    invoke-virtual { p1, v0, v8, v2, v1 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto/16 :L3
  :L11
  .line 122
    iget-object v0, p3, Lapp/personal/habits/Ring$Look;->letter:Ljava/lang/String;
    goto :L10
.end method
