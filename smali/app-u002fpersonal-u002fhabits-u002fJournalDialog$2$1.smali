.class Lapp/personal/habits/JournalDialog$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalDialog$2;->onClick(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalDialog$2;

.field final synthetic val$entry:Lapp/personal/habits/Mind$Entry;

.method constructor <init>(Lapp/personal/habits/JournalDialog$2;Lapp/personal/habits/Mind$Entry;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 101
    iput-object p1, p0, Lapp/personal/habits/JournalDialog$2$1;->this$0:Lapp/personal/habits/JournalDialog$2;
    iput-object p2, p0, Lapp/personal/habits/JournalDialog$2$1;->val$entry:Lapp/personal/habits/Mind$Entry;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 102
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$2$1;->this$0:Lapp/personal/habits/JournalDialog$2;
    iget-object v0, v0, Lapp/personal/habits/JournalDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$2$1;->this$0:Lapp/personal/habits/JournalDialog$2;
    iget-object v1, v1, Lapp/personal/habits/JournalDialog$2;->val$habitId:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/JournalDialog$2$1;->this$0:Lapp/personal/habits/JournalDialog$2;
    iget-object v2, v2, Lapp/personal/habits/JournalDialog$2;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalDialog$2$1;->val$entry:Lapp/personal/habits/Mind$Entry;
    invoke-static { v0, v1, v2, v3 }, Lapp/personal/habits/Actions;->saveEntry(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Entry;)V
    return-void
.end method
