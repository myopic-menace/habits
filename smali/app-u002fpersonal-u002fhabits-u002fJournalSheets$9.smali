.class Lapp/personal/habits/JournalSheets$9;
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

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 522
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$9;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 523
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$9;->val$x:Lapp/personal/habits/Mind$Day;
    add-int/lit8 v1, p1, 1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->cooked:I
    return-void
.end method
