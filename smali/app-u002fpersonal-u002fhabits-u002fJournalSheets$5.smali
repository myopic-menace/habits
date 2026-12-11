.class Lapp/personal/habits/JournalSheets$5;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnDismissListener;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$save:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 444
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$5;->val$save:Ljava/lang/Runnable;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$5;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$5;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
  .registers 4
  .prologue
  .line 446
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$5;->val$save:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 447
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$5;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$5;->val$day:Ljava/time/LocalDate;
    invoke-virtual { v0, v1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 448
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$5;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Saved \u00b7 have a good day"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 449
    return-void
.end method
