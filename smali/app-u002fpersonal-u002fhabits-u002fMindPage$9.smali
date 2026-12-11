.class Lapp/personal/habits/MindPage$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage;->onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindPage;

.field final synthetic val$mem:Lapp/personal/habits/Mind$Memory;

.method constructor <init>(Lapp/personal/habits/MindPage;Lapp/personal/habits/Mind$Memory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 226
    iput-object p1, p0, Lapp/personal/habits/MindPage$9;->this$0:Lapp/personal/habits/MindPage;
    iput-object p2, p0, Lapp/personal/habits/MindPage$9;->val$mem:Lapp/personal/habits/Mind$Memory;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 228
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->val$mem:Lapp/personal/habits/Mind$Memory;
    iget-object v0, v0, Lapp/personal/habits/Mind$Memory;->habitId:Ljava/lang/String;
    if-eqz v0, :L1
  .line 229
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/MindPage$9;->val$mem:Lapp/personal/habits/Mind$Memory;
    iget-object v1, v1, Lapp/personal/habits/Mind$Memory;->habitId:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 230
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  :L0
  .line 233
    return-void
  :L1
  .line 231
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->val$mem:Lapp/personal/habits/Mind$Memory;
    iget-object v0, v0, Lapp/personal/habits/Mind$Memory;->title:Ljava/lang/String;
    const-string v1, "Wins jar"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/MindDialogs;->jar(Lapp/personal/habits/MainActivity;)V
    goto :L0
  :L2
  .line 232
    iget-object v0, p0, Lapp/personal/habits/MindPage$9;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->history(Lapp/personal/habits/MainActivity;)V
    goto :L0
.end method
