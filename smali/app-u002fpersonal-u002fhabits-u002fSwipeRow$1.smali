.class Lapp/personal/habits/SwipeRow$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SwipeRow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SwipeRow;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SwipeRow;

.field final synthetic val$right:Z

.method constructor <init>(Lapp/personal/habits/SwipeRow;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 97
    iput-object p1, p0, Lapp/personal/habits/SwipeRow$1;->this$0:Lapp/personal/habits/SwipeRow;
    iput-boolean p2, p0, Lapp/personal/habits/SwipeRow$1;->val$right:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 98
    iget-object v0, p0, Lapp/personal/habits/SwipeRow$1;->this$0:Lapp/personal/habits/SwipeRow;
    invoke-static { v0 }, Lapp/personal/habits/SwipeRow;->access$000(Lapp/personal/habits/SwipeRow;)Lapp/personal/habits/SwipeRow$Listener;
    move-result-object v0
    iget-boolean v1, p0, Lapp/personal/habits/SwipeRow$1;->val$right:Z
    invoke-interface { v0, v1 }, Lapp/personal/habits/SwipeRow$Listener;->onSwipe(Z)V
    return-void
.end method
