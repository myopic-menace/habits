.class Lapp/personal/habits/JournalSheets$18;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/JournalSheets$Sheet$Filled;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$goods:Ljava/util/List;

.method constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 597
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$18;->val$goods:Ljava/util/List;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 3
  .prologue
  .line 599
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$18;->val$goods:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
  :L1
  .line 600
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
