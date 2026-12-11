.class Lapp/personal/habits/MainActivity$29;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 901
    iput-object p1, p0, Lapp/personal/habits/MainActivity$29;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 903
    iget-object v1, p0, Lapp/personal/habits/MainActivity$29;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/MainActivity$29;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L1
    const-string v0, "Journal file written"
  :L0
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 904
    iget-object v0, p0, Lapp/personal/habits/MainActivity$29;->this$0:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 905
    return-void
  :L1
  .line 903
    const-string v0, "Couldn't write the file"
    goto :L0
.end method
