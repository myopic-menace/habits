.class Lapp/personal/habits/JournalSheets$11$1;
.super Ljava/lang/Object;
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$11;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$11;

.method constructor <init>(Lapp/personal/habits/JournalSheets$11;)V
  .registers 2
  .prologue
  .line 535
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTimeSet(Landroid/widget/TimePicker;II)V
  .registers 9
  .prologue
    const/4 v4, 1
  .line 537
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    mul-int/lit8 v1, p2, 60
    add-int/2addr v1, p3
    iput v1, v0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
  .line 538
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-ge v0, v4, :L0
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget v1, v1, Lapp/personal/habits/Mind$Day;->caffeine:I
    invoke-static { v4, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->caffeine:I
  :L0
  .line 539
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$11;->val$lastChip:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$11;->val$x:Lapp/personal/habits/Mind$Day;
    iget v2, v2, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 540
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$11;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$11$1;->this$0:Lapp/personal/habits/JournalSheets$11;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$11;->val$lastChip:Landroid/widget/TextView;
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v4, v3 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 541
    return-void
.end method
