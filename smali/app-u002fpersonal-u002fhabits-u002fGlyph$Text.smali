.class final Lapp/personal/habits/Glyph$Text;
.super Landroid/widget/TextView;
.source "Glyph.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Glyph;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Text"
.end annotation

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 102
    invoke-direct { p0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 103
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
  .registers 4
  .prologue
  .line 107
    invoke-static { p1 }, Lapp/personal/habits/Glyph;->has(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lapp/personal/habits/Glyph$Text;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lapp/personal/habits/Glyph;->rich(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  :L0
  .line 108
    invoke-super { p0, p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
  .line 109
    return-void
.end method
