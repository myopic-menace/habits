.class Lapp/personal/habits/TodoEditor$12;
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

.field final synthetic val$bit:I

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$mask:[I

.method constructor <init>([IILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 425
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$12;->val$mask:[I
    iput p2, p0, Lapp/personal/habits/TodoEditor$12;->val$bit:I
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$12;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 425
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$12;->val$mask:[I
    const/4 v1, 0
    aget v2, v0, v1
    iget v3, p0, Lapp/personal/habits/TodoEditor$12;->val$bit:I
    xor-int/2addr v2, v3
    aput v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$12;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
