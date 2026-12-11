.class Lapp/personal/habits/TodoEditor$13;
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

.field final synthetic val$bit:J

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$mdays:[J

.method constructor <init>([JJLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 429
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$13;->val$mdays:[J
    iput-wide p2, p0, Lapp/personal/habits/TodoEditor$13;->val$bit:J
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$13;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 429
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$13;->val$mdays:[J
    const/4 v1, 0
    aget-wide v2, v0, v1
    iget-wide v4, p0, Lapp/personal/habits/TodoEditor$13;->val$bit:J
    xor-long/2addr v2, v4
    aput-wide v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$13;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
