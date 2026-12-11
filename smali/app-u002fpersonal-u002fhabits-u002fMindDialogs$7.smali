.class Lapp/personal/habits/MindDialogs$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->jar(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$big:Landroid/widget/TextView;

.field final synthetic val$cur:[I

.field final synthetic val$today:Ljava/time/LocalDate;

.field final synthetic val$when:Landroid/widget/TextView;

.field final synthetic val$wins:Ljava/util/List;

.method constructor <init>(Ljava/util/List;[ILandroid/widget/TextView;Ljava/time/LocalDate;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 255
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$7;->val$wins:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$7;->val$cur:[I
    iput-object p3, p0, Lapp/personal/habits/MindDialogs$7;->val$when:Landroid/widget/TextView;
    iput-object p4, p0, Lapp/personal/habits/MindDialogs$7;->val$today:Ljava/time/LocalDate;
    iput-object p5, p0, Lapp/personal/habits/MindDialogs$7;->val$big:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 257
    invoke-static { }, Lapp/personal/habits/MindDialogs;->access$100()Ljava/util/Random;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$wins:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/util/Random;->nextInt(I)I
    move-result v0
  .line 258
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$wins:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 1
    if-le v1, v2, :L0
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$cur:[I
    aget v1, v1, v3
    if-ne v0, v1, :L0
    add-int/lit8 v0, v0, 1
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$wins:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    rem-int/2addr v0, v1
  :L0
  .line 259
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$cur:[I
    aput v0, v1, v3
  .line 260
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$wins:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
  .line 261
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$when:Landroid/widget/TextView;
    iget-object v2, v0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/MindDialogs$7;->val$today:Ljava/time/LocalDate;
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 262
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$7;->val$big:Landroid/widget/TextView;
    iget-object v0, v0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 263
    return-void
.end method
