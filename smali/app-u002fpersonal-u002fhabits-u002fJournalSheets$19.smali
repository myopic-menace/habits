.class Lapp/personal/habits/JournalSheets$19;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$c:Landroid/widget/TextView;

.field final synthetic val$it:Ljava/lang/String;

.field final synthetic val$wf0:Lapp/personal/habits/Flow;

.field final synthetic val$wins:Ljava/util/List;

.method constructor <init>(Ljava/util/List;Ljava/lang/String;Lapp/personal/habits/Flow;Landroid/widget/TextView;Lapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 626
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$19;->val$wins:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$19;->val$it:Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$19;->val$wf0:Lapp/personal/habits/Flow;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$19;->val$c:Landroid/widget/TextView;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$19;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 628
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$19;->val$wins:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
  .line 629
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L0
  .line 630
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$19;->val$it:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 631
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$19;->val$wf0:Lapp/personal/habits/Flow;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$19;->val$c:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Flow;->removeView(Landroid/view/View;)V
  :L1
  .line 636
    return-void
  :L2
  .line 635
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$19;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "All three win lines are full"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L1
.end method
