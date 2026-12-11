.class final Lapp/personal/habits/Glass$Panel;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Glass;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Panel"
.end annotation

.field private static noise:Landroid/graphics/Bitmap;

.field private final fill:Landroid/graphics/Paint;

.field private final frost:Z

.field private final grain:Landroid/graphics/Paint;

.field private final haze:Landroid/graphics/Paint;

.field private hazeH:I

.field private final r:Landroid/graphics/RectF;

.field private final radius:F

.field private final stroke:Landroid/graphics/Paint;

.field private final strokeW:F

.method constructor <init>(IIFFZ)V
  .registers 11
  .prologue
    const/4 v1, 1
  .line 197
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 187
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$Panel;->fill:Landroid/graphics/Paint;
  .line 188
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$Panel;->stroke:Landroid/graphics/Paint;
  .line 189
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$Panel;->haze:Landroid/graphics/Paint;
  .line 190
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$Panel;->grain:Landroid/graphics/Paint;
  .line 193
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
  .line 194
    const/4 v0, -1
    iput v0, p0, Lapp/personal/habits/Glass$Panel;->hazeH:I
  .line 198
    iput p4, p0, Lapp/personal/habits/Glass$Panel;->radius:F
  .line 199
    iput p3, p0, Lapp/personal/habits/Glass$Panel;->strokeW:F
  .line 200
    const/4 p5, 0
    iput-boolean p5, p0, Lapp/personal/habits/Glass$Panel;->frost:Z
  .line 201
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->fill:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 202
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->stroke:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 203
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->stroke:Landroid/graphics/Paint;
    invoke-virtual { v0, p3 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 204
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->stroke:Landroid/graphics/Paint;
    invoke-virtual { v0, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 205
    if-eqz p5, :L1
  .line 206
    sget-object v0, Lapp/personal/habits/Glass$Panel;->noise:Landroid/graphics/Bitmap;
    if-nez v0, :L0
    invoke-static { }, Lapp/personal/habits/Glass$Panel;->makeNoise()Landroid/graphics/Bitmap;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Glass$Panel;->noise:Landroid/graphics/Bitmap;
  :L0
  .line 207
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->grain:Landroid/graphics/Paint;
    new-instance v1, Landroid/graphics/BitmapShader;
    sget-object v2, Lapp/personal/habits/Glass$Panel;->noise:Landroid/graphics/Bitmap;
    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;
    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;
    invoke-direct { v1, v2, v3, v4 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L1
  .line 209
    return-void
.end method

.method private static makeNoise()Landroid/graphics/Bitmap;
  .registers 8
  .prologue
    const/4 v1, 0
  .line 212
    const/16 v3, 96
  .line 213
    const/16 v0, 9216
    new-array v4, v0, [I
  .line 214
    new-instance v5, Ljava/util/Random;
    const-wide/16 v6, 7
    invoke-direct { v5, v6, v7 }, Ljava/util/Random;-><init>(J)V
    move v0, v1
  :L0
  .line 215
    array-length v2, v4
    if-ge v0, v2, :L3
  .line 216
    const/16 v2, 12
    invoke-virtual { v5, v2 }, Ljava/util/Random;->nextInt(I)I
    move-result v2
    add-int/lit8 v2, v2, 4
  .line 217
    shl-int/lit8 v6, v2, 24
    invoke-virtual { v5 }, Ljava/util/Random;->nextBoolean()Z
    move-result v2
    if-eqz v2, :L2
    const v2, 16777215
  :L1
    or-int/2addr v2, v6
    aput v2, v4, v0
  .line 215
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    move v2, v1
  .line 217
    goto :L1
  :L3
  .line 219
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v4, v3, v3, v0 }, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 13
  .prologue
    const/4 v10, 3
    const/high16 v8, 16384
    const/4 v1, 0
  .line 224
    invoke-virtual { p0 }, Lapp/personal/habits/Glass$Panel;->getBounds()Landroid/graphics/Rect;
    move-result-object v3
  .line 225
    iget v0, p0, Lapp/personal/habits/Glass$Panel;->strokeW:F
    div-float/2addr v0, v8
  .line 226
    iget-object v2, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    iget v4, v3, Landroid/graphics/Rect;->left:I
    int-to-float v4, v4
    add-float/2addr v4, v0
    iget v5, v3, Landroid/graphics/Rect;->top:I
    int-to-float v5, v5
    add-float/2addr v5, v0
    iget v6, v3, Landroid/graphics/Rect;->right:I
    int-to-float v6, v6
    sub-float/2addr v6, v0
    iget v7, v3, Landroid/graphics/Rect;->bottom:I
    int-to-float v7, v7
    sub-float v0, v7, v0
    invoke-virtual { v2, v4, v5, v6, v0 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 227
    iget v0, p0, Lapp/personal/habits/Glass$Panel;->radius:F
    iget-object v2, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    iget-object v4, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    invoke-virtual { v4 }, Landroid/graphics/RectF;->height()F
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    div-float/2addr v2, v8
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v8
  .line 228
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    iget-object v2, p0, Lapp/personal/habits/Glass$Panel;->fill:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v8, v8, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 229
    iget-boolean v0, p0, Lapp/personal/habits/Glass$Panel;->frost:Z
    if-eqz v0, :L1
  .line 230
    iget v0, p0, Lapp/personal/habits/Glass$Panel;->hazeH:I
    invoke-virtual { v3 }, Landroid/graphics/Rect;->height()I
    move-result v2
    if-eq v0, v2, :L0
  .line 231
    invoke-virtual { v3 }, Landroid/graphics/Rect;->height()I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Glass$Panel;->hazeH:I
  .line 232
    iget-object v9, p0, Lapp/personal/habits/Glass$Panel;->haze:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/LinearGradient;
    iget v2, v3, Landroid/graphics/Rect;->top:I
    int-to-float v2, v2
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    int-to-float v4, v3
    new-array v5, v10, [I
    fill-array-data v5, :L2
    new-array v6, v10, [F
    fill-array-data v6, :L3
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move v3, v1
    invoke-direct/range { v0 .. v7 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual { v9, v0 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L0
  .line 236
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    iget-object v1, p0, Lapp/personal/habits/Glass$Panel;->haze:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v8, v8, v1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 237
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    iget-object v1, p0, Lapp/personal/habits/Glass$Panel;->grain:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v8, v8, v1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  :L1
  .line 239
    iget-object v0, p0, Lapp/personal/habits/Glass$Panel;->r:Landroid/graphics/RectF;
    iget-object v1, p0, Lapp/personal/habits/Glass$Panel;->stroke:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v8, v8, v1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 240
    return-void
  .line 232
  :L2
  .array-data 4
    -9t -17t -45t 22t
    -9t -17t -45t 7t
    -9t -17t -45t 0t
  .end array-data
  :L3
  .array-data 4
    0t 0t 0t 0t
    102t 102t -26t 62t
    0t 0t -128t 63t
  .end array-data
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 244
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 242
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 243
    return-void
.end method
