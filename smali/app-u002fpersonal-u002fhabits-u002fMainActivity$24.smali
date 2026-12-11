.class Lapp/personal/habits/MainActivity$24;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->showUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$snap:Lapp/personal/habits/Store$Data;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 728
    iput-object p1, p0, Lapp/personal/habits/MainActivity$24;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$24;->val$snap:Lapp/personal/habits/Store$Data;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 730
    iget-object v0, p0, Lapp/personal/habits/MainActivity$24;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$24;->val$snap:Lapp/personal/habits/Store$Data;
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 731
    iget-object v0, p0, Lapp/personal/habits/MainActivity$24;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$300(Lapp/personal/habits/MainActivity;)V
  .line 732
    iget-object v0, p0, Lapp/personal/habits/MainActivity$24;->this$0:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 733
    return-void
.end method
