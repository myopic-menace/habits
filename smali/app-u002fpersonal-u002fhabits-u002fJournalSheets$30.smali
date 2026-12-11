.class Lapp/personal/habits/JournalSheets$30;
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

.field final synthetic val$finished:[Z

.field final synthetic val$s:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>([ZLapp/personal/habits/JournalSheets$Sheet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 739
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$30;->val$finished:[Z
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$30;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 741
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$30;->val$finished:[Z
    const/4 v1, 0
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 742
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$30;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->performHapticFeedback(I)Z
  .line 743
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$30;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  .line 744
    return-void
.end method
