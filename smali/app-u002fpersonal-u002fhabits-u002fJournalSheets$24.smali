.class Lapp/personal/habits/JournalSheets$24;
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

.field final synthetic val$mins:[I

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 689
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$24;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$24;->val$mins:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 690
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$24;->val$x:Lapp/personal/habits/Mind$Day;
    if-gez p1, :L1
    const/4 v0, -1
  :L0
    iput v0, v1, Lapp/personal/habits/Mind$Day;->learnMin:I
    return-void
  :L1
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$24;->val$mins:[I
    aget v0, v0, p1
    goto :L0
.end method
