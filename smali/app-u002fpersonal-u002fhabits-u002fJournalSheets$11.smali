.class Lapp/personal/habits/JournalSheets$11;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$lastChip:Landroid/widget/TextView;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;Lapp/personal/habits/MainActivity;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 532
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$11;->val$lastChip:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 534
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    if-gez v0, :L1
    const/16 v0, 840
    move v4, v0
  :L0
  .line 535
    new-instance v0, Landroid/app/TimePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/JournalSheets$11$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/JournalSheets$11$1;-><init>(Lapp/personal/habits/JournalSheets$11;)V
    div-int/lit8 v3, v4, 60
    rem-int/lit8 v4, v4, 60
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
  .line 542
    invoke-static { v5 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V
    invoke-virtual { v0 }, Landroid/app/TimePickerDialog;->show()V
  .line 543
    return-void
  :L1
  .line 534
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    move v4, v0
    goto :L0
.end method
