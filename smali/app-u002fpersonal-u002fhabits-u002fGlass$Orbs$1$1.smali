.class Lapp/personal/habits/Glass$Orbs$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Glass.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Glass$Orbs$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/Glass$Orbs$1;

.field final synthetic val$done:Landroid/graphics/Bitmap;

.method constructor <init>(Lapp/personal/habits/Glass$Orbs$1;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 297
    iput-object p1, p0, Lapp/personal/habits/Glass$Orbs$1$1;->this$1:Lapp/personal/habits/Glass$Orbs$1;
    iput-object p2, p0, Lapp/personal/habits/Glass$Orbs$1$1;->val$done:Landroid/graphics/Bitmap;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 299
    iget-object v0, p0, Lapp/personal/habits/Glass$Orbs$1$1;->val$done:Landroid/graphics/Bitmap;
    invoke-static { v0 }, Lapp/personal/habits/Glass$Orbs;->access$102(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .line 300
    iget-object v0, p0, Lapp/personal/habits/Glass$Orbs$1$1;->this$1:Lapp/personal/habits/Glass$Orbs$1;
    iget-object v0, v0, Lapp/personal/habits/Glass$Orbs$1;->val$key:Ljava/lang/String;
    invoke-static { v0 }, Lapp/personal/habits/Glass$Orbs;->access$202(Ljava/lang/String;)Ljava/lang/String;
  .line 301
    const/4 v0, 0
    invoke-static { v0 }, Lapp/personal/habits/Glass$Orbs;->access$302(Ljava/lang/String;)Ljava/lang/String;
  .line 302
    iget-object v0, p0, Lapp/personal/habits/Glass$Orbs$1$1;->this$1:Lapp/personal/habits/Glass$Orbs$1;
    iget-object v0, v0, Lapp/personal/habits/Glass$Orbs$1;->this$0:Lapp/personal/habits/Glass$Orbs;
    invoke-virtual { v0 }, Lapp/personal/habits/Glass$Orbs;->invalidateSelf()V
  .line 303
    return-void
.end method
