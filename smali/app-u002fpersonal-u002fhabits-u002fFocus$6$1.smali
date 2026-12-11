.class Lapp/personal/habits/Focus$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Focus$6;

.field final synthetic val$pr:[I

.method constructor <init>(Lapp/personal/habits/Focus$6;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 311
    iput-object p1, p0, Lapp/personal/habits/Focus$6$1;->this$0:Lapp/personal/habits/Focus$6;
    iput-object p2, p0, Lapp/personal/habits/Focus$6$1;->val$pr:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 313
    iget-object v0, p0, Lapp/personal/habits/Focus$6$1;->this$0:Lapp/personal/habits/Focus$6;
    iget-object v0, v0, Lapp/personal/habits/Focus$6;->val$v:[I
    iget-object v1, p0, Lapp/personal/habits/Focus$6$1;->val$pr:[I
    aget v1, v1, v2
    aput v1, v0, v2
  .line 314
    iget-object v0, p0, Lapp/personal/habits/Focus$6$1;->this$0:Lapp/personal/habits/Focus$6;
    iget-object v0, v0, Lapp/personal/habits/Focus$6;->val$v:[I
    iget-object v1, p0, Lapp/personal/habits/Focus$6$1;->val$pr:[I
    aget v1, v1, v3
    aput v1, v0, v3
  .line 315
    iget-object v0, p0, Lapp/personal/habits/Focus$6$1;->this$0:Lapp/personal/habits/Focus$6;
    iget-object v0, v0, Lapp/personal/habits/Focus$6;->val$draw:[Ljava/lang/Runnable;
    aget-object v0, v0, v2
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 316
    return-void
.end method
