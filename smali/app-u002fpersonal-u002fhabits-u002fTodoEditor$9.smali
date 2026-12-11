.class Lapp/personal/habits/TodoEditor$9;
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

.field final synthetic val$rep:[Lapp/personal/habits/Repeat;

.field final synthetic val$rr:Lapp/personal/habits/Repeat;

.method constructor <init>([Lapp/personal/habits/Repeat;Lapp/personal/habits/Repeat;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 419
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$9;->val$rep:[Lapp/personal/habits/Repeat;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$9;->val$rr:Lapp/personal/habits/Repeat;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$9;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 419
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$9;->val$rep:[Lapp/personal/habits/Repeat;
    const/4 v1, 0
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$9;->val$rr:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$9;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
