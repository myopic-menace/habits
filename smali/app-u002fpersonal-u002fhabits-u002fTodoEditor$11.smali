.class Lapp/personal/habits/TodoEditor$11;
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

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$fromDone:[Z

.method constructor <init>([ZLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 422
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$11;->val$fromDone:[Z
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$11;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 422
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$11;->val$fromDone:[Z
    const/4 v1, 0
    const/4 v2, 1
    aput-boolean v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$11;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
