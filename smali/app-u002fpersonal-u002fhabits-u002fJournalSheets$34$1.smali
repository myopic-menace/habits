.class Lapp/personal/habits/JournalSheets$34$1;
.super Ljava/lang/Object;
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$34;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$34;

.method constructor <init>(Lapp/personal/habits/JournalSheets$34;)V
  .registers 2
  .prologue
  .line 800
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTimeSet(Landroid/widget/TimePicker;II)V
  .registers 8
  .prologue
  .line 802
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget v1, v1, Lapp/personal/habits/JournalSheets$34;->val$k:I
    mul-int/lit8 v2, p2, 60
    add-int/2addr v2, p3
    aput v2, v0, v1
  .line 803
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    const/4 v2, 0
    aget v1, v1, v2
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    const/4 v3, 1
    aget v2, v2, v3
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->setJournalTimes(Landroid/content/Context;II)V
  .line 804
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  .line 805
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 806
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$1;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$label:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 807
    return-void
.end method
