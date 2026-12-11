.class final Lapp/personal/habits/Glass$Orbs;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Glass;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Orbs"
.end annotation

.field private final static PX_PER_DP:F = 0.5F

.field private static cached:Landroid/graphics/Bitmap;

.field private static cachedKey:Ljava/lang/String;

.field private static pending:Ljava/lang/String;

.field private final base:Landroid/graphics/Paint;

.field private final dst:Landroid/graphics/Rect;

.field private final p:Landroid/graphics/Paint;

.method constructor <init>()V
  .registers 3
  .prologue
  .line 257
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 253
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 6
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lapp/personal/habits/Glass$Orbs;->p:Landroid/graphics/Paint;
  .line 254
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Glass$Orbs;->base:Landroid/graphics/Paint;
  .line 255
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Glass$Orbs;->dst:Landroid/graphics/Rect;
  .line 258
    iget-object v0, p0, Lapp/personal/habits/Glass$Orbs;->base:Landroid/graphics/Paint;
    const v1, -15788506
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 259
    return-void
.end method

.method static synthetic access$102(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 1
  .prologue
  .line 248
    sput-object p0, Lapp/personal/habits/Glass$Orbs;->cached:Landroid/graphics/Bitmap;
    return-object p0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .prologue
  .line 248
    sput-object p0, Lapp/personal/habits/Glass$Orbs;->cachedKey:Ljava/lang/String;
    return-object p0
.end method

.method static synthetic access$302(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .prologue
  .line 248
    sput-object p0, Lapp/personal/habits/Glass$Orbs;->pending:Ljava/lang/String;
    return-object p0
.end method

.method private load(Ljava/lang/String;II)V
  .registers 11
  .prologue
  .line 280
    sget-object v0, Lapp/personal/habits/Glass$Orbs;->pending:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 307
    return-void
  :L1
  .line 281
    sput-object p1, Lapp/personal/habits/Glass$Orbs;->pending:Ljava/lang/String;
  .line 282
    new-instance v5, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { v5, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 283
    new-instance v6, Ljava/lang/Thread;
    new-instance v0, Lapp/personal/habits/Glass$Orbs$1;
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Orbs$1;-><init>(Lapp/personal/habits/Glass$Orbs;Ljava/lang/String;IILandroid/os/Handler;)V
    const-string v1, "glow"
    invoke-direct { v6, v0, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
  .line 306
    invoke-virtual { v6 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 9
  .prologue
    const/4 v1, 0
    const/4 v6, 1
    const/high16 v5, 16128
  .line 263
    invoke-virtual { p0 }, Lapp/personal/habits/Glass$Orbs;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
  .line 264
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v0
    if-lez v0, :L0
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v0
    if-gtz v0, :L1
  :L0
  .line 277
    return-void
  :L1
  .line 265
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 266
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v3, v0
    mul-float/2addr v3, v5
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 267
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v4
    int-to-float v4, v4
    div-float v0, v4, v0
    mul-float/2addr v0, v5
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-static { v6, v0 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 268
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, "x"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 269
    sget-object v0, Lapp/personal/habits/Glass$Orbs;->cachedKey:Ljava/lang/String;
    invoke-virtual { v5, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    sget-object v0, Lapp/personal/habits/Glass$Orbs;->cached:Landroid/graphics/Bitmap;
  :L2
  .line 270
    if-nez v0, :L4
  .line 271
    iget-object v0, p0, Lapp/personal/habits/Glass$Orbs;->base:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v0 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  .line 272
    invoke-direct { p0, v5, v3, v4 }, Lapp/personal/habits/Glass$Orbs;->load(Ljava/lang/String;II)V
    goto :L0
  :L3
    move-object v0, v1
  .line 269
    goto :L2
  :L4
  .line 275
    iget-object v3, p0, Lapp/personal/habits/Glass$Orbs;->dst:Landroid/graphics/Rect;
    invoke-virtual { v3, v2 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
  .line 276
    iget-object v2, p0, Lapp/personal/habits/Glass$Orbs;->dst:Landroid/graphics/Rect;
    iget-object v3, p0, Lapp/personal/habits/Glass$Orbs;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    goto :L0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 311
    const/4 v0, -1
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 309
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 310
    return-void
.end method
