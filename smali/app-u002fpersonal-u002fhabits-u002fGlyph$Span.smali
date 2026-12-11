.class final Lapp/personal/habits/Glyph$Span;
.super Landroid/text/style/ReplacementSpan;
.source "Glyph.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Glyph;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Span"
.end annotation

.field color:I

.field private final d:Landroid/graphics/drawable/Drawable;

.field fixed:Z

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 73
    invoke-direct { p0 }, Landroid/text/style/ReplacementSpan;-><init>()V
  .line 74
    const/4 v0, -1
    invoke-static { p1, p2, v0 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/Glyph$Span;->d:Landroid/graphics/drawable/Drawable;
  .line 75
    return-void
.end method

.method private static size(Landroid/graphics/Paint;)I
  .registers 3
  .prologue
  .line 78
    invoke-virtual { p0 }, Landroid/graphics/Paint;->getTextSize()F
    move-result v0
    const v1, 1066359849
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
  .registers 15
  .prologue
    const/high16 v4, 16384
  .line 88
    iget-object v0, p0, Lapp/personal/habits/Glyph$Span;->d:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
  :L0
  .line 96
    return-void
  :L1
  .line 89
    invoke-static { p9 }, Lapp/personal/habits/Glyph$Span;->size(Landroid/graphics/Paint;)I
    move-result v0
  .line 90
    invoke-virtual { p9 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v1
  .line 91
    int-to-float v2, p7
    iget v3, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F
    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F
    add-float/2addr v1, v3
    div-float/2addr v1, v4
    add-float/2addr v1, v2
  .line 92
    invoke-static { p5 }, Ljava/lang/Math;->round(F)I
    move-result v2
    int-to-float v3, v0
    div-float/2addr v3, v4
    sub-float/2addr v1, v3
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 93
    iget-object v3, p0, Lapp/personal/habits/Glyph$Span;->d:Landroid/graphics/drawable/Drawable;
    add-int v4, v2, v0
    add-int/2addr v0, v1
    invoke-virtual { v3, v2, v1, v4, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 94
    iget-object v1, p0, Lapp/personal/habits/Glyph$Span;->d:Landroid/graphics/drawable/Drawable;
    iget-boolean v0, p0, Lapp/personal/habits/Glyph$Span;->fixed:Z
    if-eqz v0, :L3
    iget v0, p0, Lapp/personal/habits/Glyph$Span;->color:I
  :L2
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
  .line 95
    iget-object v0, p0, Lapp/personal/habits/Glyph$Span;->d:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    goto :L0
  :L3
  .line 94
    invoke-virtual { p9 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    goto :L2
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
  .registers 7
  .prologue
  .line 83
    invoke-static { p1 }, Lapp/personal/habits/Glyph$Span;->size(Landroid/graphics/Paint;)I
    move-result v0
    return v0
.end method

.method public bridge synthetic getUnderlying()Landroid/text/style/CharacterStyle;
  .registers 2
  .prologue
  .line 68
    invoke-super { p0 }, Landroid/text/style/ReplacementSpan;->getUnderlying()Landroid/text/style/MetricAffectingSpan;
    move-result-object v0
    return-object v0
.end method
