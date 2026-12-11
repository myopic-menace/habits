.class Lapp/personal/habits/JournalSheets$Sheet$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/JournalSheets$Sheet$6;

.field final synthetic val$k:I

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet$6;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 245
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iput p2, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->val$k:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 247
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v1, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$sel:[I
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$sel:[I
    aget v0, v0, v3
    iget v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->val$k:I
    if-ne v0, v2, :L1
    const/4 v0, -1
  :L0
    aput v0, v1, v3
  .line 248
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$cb:Lapp/personal/habits/U$IntCb;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$Sheet$6;->val$sel:[I
    aget v1, v1, v3
    invoke-interface { v0, v1 }, Lapp/personal/habits/U$IntCb;->set(I)V
  .line 249
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$f:Lapp/personal/habits/Flow;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Flow;->performHapticFeedback(I)Z
  .line 250
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$draw:[Ljava/lang/Runnable;
    aget-object v0, v0, v3
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 251
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$6;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$6;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-virtual { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
  .line 252
    return-void
  :L1
  .line 247
    iget v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6$1;->val$k:I
    goto :L0
.end method
