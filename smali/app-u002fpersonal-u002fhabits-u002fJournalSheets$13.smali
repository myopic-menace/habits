.class Lapp/personal/habits/JournalSheets$13;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$vn:Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 552
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$13;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$13;->val$vn:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 5
  .prologue
  .line 554
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$13;->val$x:Lapp/personal/habits/Mind$Day;
    add-int/lit8 v1, p1, 1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->vegan:I
  .line 555
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$13;->val$vn:Landroid/widget/EditText;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$13;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v2, 2
    if-ne v0, v2, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setVisibility(I)V
  .line 556
    return-void
  :L1
  .line 555
    const/16 v0, 8
    goto :L0
.end method
