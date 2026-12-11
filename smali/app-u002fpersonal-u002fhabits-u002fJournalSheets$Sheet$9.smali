.class Lapp/personal/habits/JournalSheets$Sheet$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->suggest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$c:Landroid/widget/TextView;

.field final synthetic val$f:Lapp/personal/habits/Flow;

.field final synthetic val$field:Landroid/widget/EditText;

.field final synthetic val$it:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;Landroid/widget/EditText;Ljava/lang/String;Lapp/personal/habits/Flow;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 340
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$field:Landroid/widget/EditText;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$it:Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$f:Lapp/personal/habits/Flow;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$c:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 342
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$field:Landroid/widget/EditText;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$field:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$it:Ljava/lang/String;
    invoke-static { v1, v2 }, Lapp/personal/habits/Auto;->addTo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 343
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$field:Landroid/widget/EditText;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$field:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setSelection(I)V
  .line 344
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$f:Lapp/personal/habits/Flow;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$c:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Flow;->removeView(Landroid/view/View;)V
  .line 345
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$9;->val$f:Lapp/personal/habits/Flow;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Flow;->performHapticFeedback(I)Z
  .line 346
    return-void
.end method
