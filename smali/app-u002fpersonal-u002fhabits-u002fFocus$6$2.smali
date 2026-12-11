.class Lapp/personal/habits/Focus$6$2;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Focus$6;

.method constructor <init>(Lapp/personal/habits/Focus$6;)V
  .registers 2
  .prologue
  .line 323
    iput-object p1, p0, Lapp/personal/habits/Focus$6$2;->this$0:Lapp/personal/habits/Focus$6;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 324
    iget-object v0, p0, Lapp/personal/habits/Focus$6$2;->this$0:Lapp/personal/habits/Focus$6;
    iget-object v0, v0, Lapp/personal/habits/Focus$6;->val$v:[I
    aput p1, v0, v1
    iget-object v0, p0, Lapp/personal/habits/Focus$6$2;->this$0:Lapp/personal/habits/Focus$6;
    iget-object v0, v0, Lapp/personal/habits/Focus$6;->val$draw:[Ljava/lang/Runnable;
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
