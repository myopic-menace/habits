.class Lapp/personal/habits/JournalSheets$Sheet$7$3;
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

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet$7;)V
  .registers 2
  .prologue
  .line 298
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$7$3;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 300
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7$3;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "Add"
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$7$3;->this$1:Lapp/personal/habits/JournalSheets$Sheet$7;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$Sheet$7;->val$addHint:Ljava/lang/String;
    new-instance v3, Lapp/personal/habits/JournalSheets$Sheet$7$3$1;
    invoke-direct { v3, p0 }, Lapp/personal/habits/JournalSheets$Sheet$7$3$1;-><init>(Lapp/personal/habits/JournalSheets$Sheet$7$3;)V
    invoke-static { v0, v1, v2, v3 }, Lapp/personal/habits/JournalSheets;->ask(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Lapp/personal/habits/JournalSheets$Str;)V
  .line 307
    return-void
.end method
