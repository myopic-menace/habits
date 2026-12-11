.class Lapp/personal/habits/JournalSheets$21;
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

.field final synthetic val$pplRef:[Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;[Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 662
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$21;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$21;->val$pplRef:[Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 4
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 664
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$21;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v2, v2, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    invoke-virtual { v2 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$21;->val$pplRef:[Landroid/widget/EditText;
    aget-object v2, v2, v0
    if-eqz v2, :L0
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$21;->val$pplRef:[Landroid/widget/EditText;
    aget-object v2, v2, v0
    invoke-static { v2 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
  :L0
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$21;->val$pplRef:[Landroid/widget/EditText;
    aget-object v2, v2, v1
    if-eqz v2, :L2
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$21;->val$pplRef:[Landroid/widget/EditText;
    aget-object v2, v2, v1
    invoke-static { v2 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L2
  :L1
    move v0, v1
  :L2
    return v0
.end method
