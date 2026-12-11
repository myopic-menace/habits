.class Lapp/personal/habits/JournalSheets$1Opener;
.super Ljava/lang/Object;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "Opener"
.end annotation

.field final synthetic val$allClosed:Z

.field final synthetic val$opened:[Z

.method constructor <init>(Z[Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 486
    iput-boolean p1, p0, Lapp/personal/habits/JournalSheets$1Opener;->val$allClosed:Z
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$1Opener;->val$opened:[Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method first(Z)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 488
    iget-boolean v2, p0, Lapp/personal/habits/JournalSheets$1Opener;->val$allClosed:Z
    if-nez v2, :L0
    if-eqz p1, :L0
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$1Opener;->val$opened:[Z
    aget-boolean v2, v2, v1
    if-eqz v2, :L2
  :L0
    move v0, v1
  :L1
  .line 490
    return v0
  :L2
  .line 489
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$1Opener;->val$opened:[Z
    aput-boolean v0, v2, v1
    goto :L1
.end method
