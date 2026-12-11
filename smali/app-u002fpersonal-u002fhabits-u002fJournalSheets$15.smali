.class Lapp/personal/habits/JournalSheets$15;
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

.field final synthetic val$woRef:[Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;[Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 572
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$15;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$15;->val$woRef:[Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 3
  .prologue
    const/4 v0, 0
  .line 574
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$15;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, v1, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$15;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, v1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$15;->val$x:Lapp/personal/habits/Mind$Day;
    iget v1, v1, Lapp/personal/habits/Mind$Day;->outside:I
    if-gez v1, :L0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$15;->val$woRef:[Landroid/widget/EditText;
    aget-object v1, v1, v0
    if-eqz v1, :L1
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$15;->val$woRef:[Landroid/widget/EditText;
    aget-object v1, v1, v0
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  :L0
    const/4 v0, 1
  :L1
    return v0
.end method
