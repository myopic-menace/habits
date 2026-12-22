.class final Lapp/personal/habits/MindDialogs$Chart;
.super Landroid/view/View;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/MindDialogs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Chart"
.end annotation

.field private final moods:Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Mood;",
      ">;"
    }
  .end annotation
.end field

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final today:Ljava/time/LocalDate;

.method constructor <init>(Landroid/content/Context;Ljava/util/TreeMap;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/TreeMap",
      "<",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Mind$Mood;",
      ">;",
      "Ljava/time/LocalDate;",
      ")V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 401
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 397
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
  .line 398
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->r:Landroid/graphics/RectF;
  .line 402
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$Chart;->moods:Ljava/util/TreeMap;
  .line 403
    iput-object p3, p0, Lapp/personal/habits/MindDialogs$Chart;->today:Ljava/time/LocalDate;
  .line 404
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 16
  .prologue
    const/high16 v13, 16544
    const/high16 v12, 16128
    const/high16 v11, 16384
  .line 408
    invoke-virtual { p0 }, Lapp/personal/habits/MindDialogs$Chart;->getWidth()I
    move-result v0
    int-to-float v3, v0
    invoke-virtual { p0 }, Lapp/personal/habits/MindDialogs$Chart;->getHeight()I
    move-result v0
    int-to-float v7, v0
  .line 409
    const/high16 v0, 16880
    div-float v8, v3, v0
    const v0, 1058977874
    mul-float v9, v8, v0
    div-float v10, v9, v11
  .line 410
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    const v1, 0x1affffff
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 411
    const/4 v0, 1
    move v6, v0
  :L0
    const/4 v0, 5
    if-gt v6, v0, :L1
  .line 412
    sub-float v0, v7, v10
    int-to-float v1, v6
    mul-float/2addr v0, v1
    div-float/2addr v0, v13
    sub-float v0, v7, v0
  .line 413
    const/4 v1, 0
    sub-float v2, v0, v12
    add-float v4, v0, v12
    iget-object v5, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 411
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L0
  :L1
  .line 415
    const/4 v0, 0
    move v1, v0
  :L2
    const/16 v0, 30
    if-ge v1, v0, :L5
  .line 416
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->today:Ljava/time/LocalDate;
    rsub-int/lit8 v2, v1, 29
    int-to-long v2, v2
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
  .line 417
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$Chart;->moods:Ljava/util/TreeMap;
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
  .line 418
    int-to-float v2, v1
    mul-float/2addr v2, v8
    div-float v3, v8, v11
    add-float/2addr v2, v3
  .line 419
    if-nez v0, :L4
  .line 420
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    const v3, 0x66f4f6fa
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 421
    sub-float v0, v7, v10
    const v3, 1051931443
    mul-float/2addr v3, v10
    iget-object v4, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v0, v3, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L3
  .line 415
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L2
  :L4
  .line 424
    sub-float v3, v7, v10
    iget v4, v0, Lapp/personal/habits/Mind$Mood;->score:I
    int-to-float v4, v4
    mul-float/2addr v3, v4
    div-float/2addr v3, v13
    sub-float v3, v7, v3
  .line 425
    iget-object v4, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    iget v0, v0, Lapp/personal/habits/Mind$Mood;->score:I
    invoke-static { v0 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v0
    invoke-virtual { v4, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 426
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->r:Landroid/graphics/RectF;
    div-float v4, v9, v11
    sub-float v4, v2, v4
    div-float v5, v9, v11
    add-float/2addr v2, v5
    invoke-virtual { v0, v4, v3, v2, v7 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 427
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$Chart;->r:Landroid/graphics/RectF;
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$Chart;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v10, v10, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L3
  :L5
  .line 429
    return-void
.end method
