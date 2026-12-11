.class Lapp/personal/habits/U$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$cb:Lapp/personal/habits/U$IntCb;

.field final synthetic val$min:I

.field final synthetic val$num:Landroid/widget/TextView;

.field final synthetic val$v:[I

.method constructor <init>([IILandroid/widget/TextView;Lapp/personal/habits/U$IntCb;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 222
    iput-object p1, p0, Lapp/personal/habits/U$5;->val$v:[I
    iput p2, p0, Lapp/personal/habits/U$5;->val$min:I
    iput-object p3, p0, Lapp/personal/habits/U$5;->val$num:Landroid/widget/TextView;
    iput-object p4, p0, Lapp/personal/habits/U$5;->val$cb:Lapp/personal/habits/U$IntCb;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 224
    iget-object v0, p0, Lapp/personal/habits/U$5;->val$v:[I
    aget v0, v0, v2
    iget v1, p0, Lapp/personal/habits/U$5;->val$min:I
    if-le v0, v1, :L0
    iget-object v0, p0, Lapp/personal/habits/U$5;->val$v:[I
    aget v1, v0, v2
    add-int/lit8 v1, v1, -1
    aput v1, v0, v2
    iget-object v0, p0, Lapp/personal/habits/U$5;->val$num:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/U$5;->val$v:[I
    aget v1, v1, v2
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, Lapp/personal/habits/U$5;->val$cb:Lapp/personal/habits/U$IntCb;
    iget-object v1, p0, Lapp/personal/habits/U$5;->val$v:[I
    aget v1, v1, v2
    invoke-interface { v0, v1 }, Lapp/personal/habits/U$IntCb;->set(I)V
  :L0
  .line 225
    return-void
.end method
