.class Lapp/personal/habits/JournalSheets$22;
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

.field final synthetic val$gt:Landroid/widget/EditText;

.field final synthetic val$wf:Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 673
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$22;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$22;->val$gt:Landroid/widget/EditText;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$22;->val$wf:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 674
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$22;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$22;->val$gt:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$22;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$22;->val$wf:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    return-void
.end method
