.class Lapp/personal/habits/JournalSheets$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$s:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 438
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$4;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 440
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$4;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->performHapticFeedback(I)Z
  .line 441
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$4;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  .line 442
    return-void
.end method
