.class Lapp/personal/habits/JournalSheets$6;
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

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 496
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$6;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public is()Z
  .registers 2
  .prologue
  .line 497
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$6;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method
