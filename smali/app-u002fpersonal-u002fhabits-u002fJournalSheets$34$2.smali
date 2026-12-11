.class Lapp/personal/habits/JournalSheets$34$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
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
  .line 809
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 7
  .prologue
  .line 811
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget v1, v1, Lapp/personal/habits/JournalSheets$34;->val$k:I
    const/4 v2, -1
    aput v2, v0, v1
  .line 812
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    const/4 v2, 0
    aget v1, v1, v2
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$34;->val$times:[I
    const/4 v3, 1
    aget v2, v2, v3
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->setJournalTimes(Landroid/content/Context;II)V
  .line 813
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 814
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$34$2;->this$0:Lapp/personal/habits/JournalSheets$34;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$34;->val$label:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 815
    return-void
.end method
