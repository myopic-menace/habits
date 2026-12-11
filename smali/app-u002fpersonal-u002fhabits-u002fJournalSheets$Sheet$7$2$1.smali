.class Lapp/personal/habits/JournalSheets$Sheet$7$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet$7$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet$7$2;)V
  .registers 2
  .prologue
  .line 285
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 287
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$known:Ljava/util/List;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$Sheet$7$2;->val$k:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 288
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$picked:Ljava/util/Collection;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$Sheet$7$2;->val$k:Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z
  .line 289
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$2$1;->this$2:Lapp/personal/habits/JournalSheets$Sheet$7$2;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7$2;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$draw:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 290
    return-void
.end method
