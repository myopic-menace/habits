.class Lapp/personal/habits/MainActivity$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->handleIntent(Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$breatheId:Ljava/lang/String;

.field final synthetic val$journalId:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 180
    iput-object p1, p0, Lapp/personal/habits/MainActivity$3;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$3;->val$journalId:Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/MainActivity$3;->val$breatheId:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 182
    const-string v0, "@morning"
    iget-object v1, p0, Lapp/personal/habits/MainActivity$3;->val$journalId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity$3;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { v0, v1 }, Lapp/personal/habits/JournalSheets;->morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  :L0
  .line 186
    return-void
  :L1
  .line 183
    const-string v0, "@evening"
    iget-object v1, p0, Lapp/personal/habits/MainActivity$3;->val$journalId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/MainActivity$3;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { v0, v1 }, Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    goto :L0
  :L2
  .line 184
    iget-object v0, p0, Lapp/personal/habits/MainActivity$3;->val$journalId:Ljava/lang/String;
    if-eqz v0, :L3
    iget-object v0, p0, Lapp/personal/habits/MainActivity$3;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$3;->val$journalId:Ljava/lang/String;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L3
  .line 185
    iget-object v0, p0, Lapp/personal/habits/MainActivity$3;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$3;->val$breatheId:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
.end method
