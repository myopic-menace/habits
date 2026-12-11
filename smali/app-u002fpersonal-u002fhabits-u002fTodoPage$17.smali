.class Lapp/personal/habits/TodoPage$17;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->delete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$t:Lapp/personal/habits/Todo;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 534
    iput-object p1, p0, Lapp/personal/habits/TodoPage$17;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$17;->val$t:Lapp/personal/habits/Todo;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 536
    iget-object v0, p0, Lapp/personal/habits/TodoPage$17;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 537
    iget-object v1, p0, Lapp/personal/habits/TodoPage$17;->val$t:Lapp/personal/habits/Todo;
    iget-object v1, v1, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v1
  .line 538
    if-eqz v1, :L0
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  :L0
  .line 539
    iget-object v1, p0, Lapp/personal/habits/TodoPage$17;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 540
    return-void
.end method
