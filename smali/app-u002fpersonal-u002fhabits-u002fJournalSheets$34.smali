.class Lapp/personal/habits/JournalSheets$34;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->history(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$k:I

.field final synthetic val$label:Ljava/lang/Runnable;

.field final synthetic val$times:[I

.method constructor <init>([IILapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 797
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    iput p2, p0, Lapp/personal/habits/JournalSheets$34;->val$k:I
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$34;->val$label:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 799
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    iget v1, p0, Lapp/personal/habits/JournalSheets$34;->val$k:I
    aget v0, v0, v1
    if-ltz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    iget v1, p0, Lapp/personal/habits/JournalSheets$34;->val$k:I
    aget v0, v0, v1
    move v4, v0
  :L0
  .line 800
    new-instance v0, Landroid/app/TimePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/JournalSheets$34$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/JournalSheets$34$1;-><init>(Lapp/personal/habits/JournalSheets$34;)V
    div-int/lit8 v3, v4, 60
    rem-int/lit8 v4, v4, 60
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
  .line 808
    invoke-static { v5 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V
  .line 809
    const/4 v1, -3
    const-string v2, "Off"
    new-instance v3, Lapp/personal/habits/JournalSheets$34$2;
    invoke-direct { v3, p0 }, Lapp/personal/habits/JournalSheets$34$2;-><init>(Lapp/personal/habits/JournalSheets$34;)V
    invoke-virtual { v0, v1, v2, v3 }, Landroid/app/TimePickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
  .line 817
    invoke-virtual { v0 }, Landroid/app/TimePickerDialog;->show()V
  .line 818
    return-void
  :L1
  .line 799
    iget v0, p0, Lapp/personal/habits/JournalSheets$34;->val$k:I
    if-nez v0, :L2
    const/16 v0, 480
    move v4, v0
    goto :L0
  :L2
    const/16 v0, 1260
    move v4, v0
    goto :L0
.end method
