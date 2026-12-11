.class Lapp/personal/habits/JournalSheets$33;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->history(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$c:Landroid/widget/TextView;

.field final synthetic val$k:I

.field final synthetic val$times:[I

.method constructor <init>(Landroid/widget/TextView;I[ILapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 790
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$33;->val$c:Landroid/widget/TextView;
    iput p2, p0, Lapp/personal/habits/JournalSheets$33;->val$k:I
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$33;->val$times:[I
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$33;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 792
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$33;->val$c:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget v0, p0, Lapp/personal/habits/JournalSheets$33;->val$k:I
    if-nez v0, :L3
    const-string v0, "\ue007 Morning \u00b7 "
  :L0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$33;->val$times:[I
    iget v3, p0, Lapp/personal/habits/JournalSheets$33;->val$k:I
    aget v0, v0, v3
    if-gez v0, :L4
    const-string v0, "off"
  :L1
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 793
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$33;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$33;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$33;->val$c:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$33;->val$times:[I
    iget v4, p0, Lapp/personal/habits/JournalSheets$33;->val$k:I
    aget v0, v0, v4
    if-ltz v0, :L5
    const/4 v0, 1
  :L2
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v3, v0, v4 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 794
    return-void
  :L3
  .line 792
    const-string v0, "\ue008 Evening \u00b7 "
    goto :L0
  :L4
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$33;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$33;->val$times:[I
    iget v4, p0, Lapp/personal/habits/JournalSheets$33;->val$k:I
    aget v3, v3, v4
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L5
  .line 793
    const/4 v0, 0
    goto :L2
.end method
