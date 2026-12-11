.class Lapp/personal/habits/JournalSheets$Sheet$7$2;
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
  .line 282
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->val$k:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 284
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Remove \u201c"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->val$k:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\u201d from the list?"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "It stays on days you already picked it."
    const-string v3, "Remove"
    new-instance v4, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;
    invoke-direct { v4, p0 }, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;-><init>(Lapp/personal/habits/JournalSheets$Sheet$7$2;)V
    invoke-virtual { v0, v1, v2, v3, v4 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 292
    return-void
.end method
