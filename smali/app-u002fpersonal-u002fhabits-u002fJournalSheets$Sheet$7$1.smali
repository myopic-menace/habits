.class Lapp/personal/habits/JournalSheets$Sheet$7$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet$7;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/JournalSheets$Sheet$7;

.field final synthetic val$k:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet$7;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 274
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->val$k:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 276
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$picked:Ljava/util/Collection;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->val$k:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$picked:Ljava/util/Collection;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->val$k:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L0
  .line 277
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$f:Lapp/personal/habits/Flow;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Flow;->performHapticFeedback(I)Z
  .line 278
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$draw:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 279
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$1;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-virtual { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
  .line 280
    return-void
.end method
