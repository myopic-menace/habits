.class Lapp/personal/habits/Glass$1;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Glass;->aurora(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private h:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic val$rad:F

.field private w:I

.method constructor <init>(F)V
  .registers 5
  .prologue
    const/4 v2, -1
  .line 147
    iput p1, p0, Lapp/personal/habits/Glass$1;->val$rad:F
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 148
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$1;->p:Landroid/graphics/Paint;
  .line 149
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Glass$1;->r:Landroid/graphics/RectF;
  .line 150
    iput v2, p0, Lapp/personal/habits/Glass$1;->w:I
    iput v2, p0, Lapp/personal/habits/Glass$1;->h:I
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 12
  .prologue
  .line 154
    invoke-virtual { p0 }, Lapp/personal/habits/Glass$1;->getBounds()Landroid/graphics/Rect;
    move-result-object v8
  .line 155
    invoke-virtual { v8 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iget v1, p0, Lapp/personal/habits/Glass$1;->w:I
    if-ne v0, v1, :L0
    invoke-virtual { v8 }, Landroid/graphics/Rect;->height()I
    move-result v0
    iget v1, p0, Lapp/personal/habits/Glass$1;->h:I
    if-eq v0, v1, :L1
  :L0
  .line 156
    invoke-virtual { v8 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Glass$1;->w:I
  .line 157
    invoke-virtual { v8 }, Landroid/graphics/Rect;->height()I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Glass$1;->h:I
  .line 158
    iget-object v9, p0, Lapp/personal/habits/Glass$1;->p:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/LinearGradient;
    iget v1, v8, Landroid/graphics/Rect;->left:I
    int-to-float v1, v1
    iget v2, v8, Landroid/graphics/Rect;->bottom:I
    int-to-float v2, v2
    iget v3, v8, Landroid/graphics/Rect;->right:I
    int-to-float v3, v3
    iget v4, v8, Landroid/graphics/Rect;->top:I
    int-to-float v4, v4
    sget-object v5, Lapp/personal/habits/Glass;->AURORA:[I
    const/4 v6, 0
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range { v0 .. v7 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual { v9, v0 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L1
  .line 160
    iget-object v0, p0, Lapp/personal/habits/Glass$1;->r:Landroid/graphics/RectF;
    invoke-virtual { v0, v8 }, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V
  .line 161
    iget v0, p0, Lapp/personal/habits/Glass$1;->val$rad:F
    iget-object v1, p0, Lapp/personal/habits/Glass$1;->r:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    iget-object v2, p0, Lapp/personal/habits/Glass$1;->r:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 162
    iget-object v1, p0, Lapp/personal/habits/Glass$1;->r:Landroid/graphics/RectF;
    iget-object v2, p0, Lapp/personal/habits/Glass$1;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v0, v0, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 163
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 167
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 165
    iget-object v0, p0, Lapp/personal/habits/Glass$1;->p:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 166
    return-void
.end method
