.class Lapp/personal/habits/JournalSheets$26;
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

.field final synthetic val$neRef:[Landroid/widget/EditText;

.method constructor <init>([Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 701
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$26;->val$neRef:[Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 3
  .prologue
    const/4 v0, 0
  .line 702
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$26;->val$neRef:[Landroid/widget/EditText;
    aget-object v1, v1, v0
    if-eqz v1, :L0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$26;->val$neRef:[Landroid/widget/EditText;
    aget-object v1, v1, v0
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method
