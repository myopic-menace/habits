.class Lapp/personal/habits/Glass$Orbs$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Glass.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Glass$Orbs;->load(Ljava/lang/String;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Glass$Orbs;

.field final synthetic val$h:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$w:I

.method constructor <init>(Lapp/personal/habits/Glass$Orbs;Ljava/lang/String;IILandroid/os/Handler;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 283
    iput-object p1, p0, Lapp/personal/habits/Glass$Orbs$1;->this$0:Lapp/personal/habits/Glass$Orbs;
    iput-object p2, p0, Lapp/personal/habits/Glass$Orbs$1;->val$key:Ljava/lang/String;
    iput p3, p0, Lapp/personal/habits/Glass$Orbs$1;->val$w:I
    iput p4, p0, Lapp/personal/habits/Glass$Orbs$1;->val$h:I
    iput-object p5, p0, Lapp/personal/habits/Glass$Orbs$1;->val$main:Landroid/os/Handler;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L10
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L7
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L10
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L10
  .catch Ljava/lang/Throwable; { :L8 .. :L9 } :L11
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L10
  .catch Ljava/lang/Exception; { :L9 .. :L12 } :L10
  .registers 6
  .prologue
    const/4 v0, 0
  .line 285
  .line 286
    invoke-static { }, Lapp/personal/habits/Glass;->access$000()Landroid/content/Context;
    move-result-object v1
    if-nez v1, :L6
    move-object v1, v0
  :L0
  .line 287
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :L1
    invoke-virtual { v1 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
  :L1
  .line 288
    if-nez v0, :L5
  .line 289
    iget v0, p0, Lapp/personal/habits/Glass$Orbs$1;->val$w:I
    iget v2, p0, Lapp/personal/habits/Glass$Orbs$1;->val$h:I
    const/high16 v3, 16128
    invoke-static { v0, v2, v3 }, Lapp/personal/habits/NightArt;->render(IIF)[I
    move-result-object v0
    iget v2, p0, Lapp/personal/habits/Glass$Orbs$1;->val$w:I
    iget v3, p0, Lapp/personal/habits/Glass$Orbs$1;->val$h:I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v2, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 290
    if-eqz v1, :L5
  :L2
  .line 291
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct { v2, v1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  :L3
  .line 292
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v3, 100
    invoke-virtual { v0, v1, v3, v2 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  :L4
  .line 293
    invoke-virtual { v2 }, Ljava/io/FileOutputStream;->close()V
  :L5
  .line 297
    iget-object v1, p0, Lapp/personal/habits/Glass$Orbs$1;->val$main:Landroid/os/Handler;
    new-instance v2, Lapp/personal/habits/Glass$Orbs$1$1;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/Glass$Orbs$1$1;-><init>(Lapp/personal/habits/Glass$Orbs$1;Landroid/graphics/Bitmap;)V
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 305
    return-void
  :L6
  .line 286
    new-instance v1, Ljava/io/File;
    invoke-static { }, Lapp/personal/habits/Glass;->access$000()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "sky1-"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p0, Lapp/personal/habits/Glass$Orbs$1;->val$key:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ".png"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    goto :L0
  :L7
  .line 291
    move-exception v1
  :L8
    invoke-virtual { v2 }, Ljava/io/FileOutputStream;->close()V
  :L9
    throw v1
  :L10
  .line 293
    move-exception v1
    goto :L5
  :L11
  .line 291
    move-exception v2
    invoke-virtual { v1, v2 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L12
    goto :L9
.end method
