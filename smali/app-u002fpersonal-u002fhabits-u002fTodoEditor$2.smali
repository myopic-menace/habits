.class Lapp/personal/habits/TodoEditor$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$drawFlag:Ljava/lang/Runnable;

.field final synthetic val$flag:[Z

.method constructor <init>([ZLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 124
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$2;->val$flag:[Z
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$2;->val$drawFlag:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 124
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$2;->val$flag:[Z
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$2;->val$flag:[Z
    aget-boolean v0, v0, v1
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    aput-boolean v0, v2, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$2;->val$drawFlag:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L1
    move v0, v1
    goto :L0
.end method
