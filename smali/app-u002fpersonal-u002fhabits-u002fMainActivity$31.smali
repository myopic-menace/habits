.class Lapp/personal/habits/MainActivity$31;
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

.field final synthetic val$d:Lapp/personal/habits/Store$Data;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 946
    iput-object p1, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$31;->val$d:Lapp/personal/habits/Store$Data;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 948
    iget-object v0, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$31;->val$d:Lapp/personal/habits/Store$Data;
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 949
    iget-object v0, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    const/4 v1, 0
    iput-object v1, v0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 950
    iget-object v0, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    const-string v1, ""
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
  .line 951
    iget-object v0, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 952
    iget-object v0, p0, Lapp/personal/habits/MainActivity$31;->this$0:Lapp/personal/habits/MainActivity;
    const-string v1, "Backup restored"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 953
    return-void
.end method
