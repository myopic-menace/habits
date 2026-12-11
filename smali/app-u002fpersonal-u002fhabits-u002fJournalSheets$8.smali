.class Lapp/personal/habits/JournalSheets$8;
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

.field final synthetic val$fd:[Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>([Landroid/widget/EditText;Lapp/personal/habits/Mind$Day;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 507
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$8;->val$fd:[Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$8;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 509
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$8;->val$fd:[Landroid/widget/EditText;
    array-length v4, v3
    move v2, v0
  :L0
    if-ge v2, v4, :L3
    aget-object v5, v3, v2
    if-eqz v5, :L2
    invoke-static { v5 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-nez v5, :L2
  :L1
  .line 510
    return v1
  :L2
  .line 509
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 510
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$8;->val$x:Lapp/personal/habits/Mind$Day;
    iget v2, v2, Lapp/personal/habits/Mind$Day;->cooked:I
    if-gtz v2, :L4
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$8;->val$x:Lapp/personal/habits/Mind$Day;
    iget v2, v2, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-gez v2, :L4
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$8;->val$x:Lapp/personal/habits/Mind$Day;
    iget v2, v2, Lapp/personal/habits/Mind$Day;->huel:I
    if-gez v2, :L4
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$8;->val$x:Lapp/personal/habits/Mind$Day;
    iget v2, v2, Lapp/personal/habits/Mind$Day;->vegan:I
    if-lez v2, :L5
  :L4
    move v0, v1
  :L5
    move v1, v0
    goto :L1
.end method
