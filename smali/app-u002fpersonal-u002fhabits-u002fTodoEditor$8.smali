.class Lapp/personal/habits/TodoEditor$8;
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

.field final synthetic val$quest:[Z

.method constructor <init>([ZLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 416
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$8;->val$quest:[Z
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$8;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 416
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$8;->val$quest:[Z
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$8;->val$quest:[Z
    aget-boolean v0, v0, v1
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    aput-boolean v0, v2, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$8;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L1
    move v0, v1
    goto :L0
.end method
