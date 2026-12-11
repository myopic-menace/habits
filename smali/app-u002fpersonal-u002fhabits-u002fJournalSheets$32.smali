.class Lapp/personal/habits/JournalSheets$32;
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

.field final synthetic val$s:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 778
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$32;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 779
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$32;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
    return-void
.end method
