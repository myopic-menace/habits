.class Lapp/personal/habits/SwipeRow$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SwipeRow.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SwipeRow;->reset()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SwipeRow;

.method constructor <init>(Lapp/personal/habits/SwipeRow;)V
  .registers 2
  .prologue
  .line 112
    iput-object p1, p0, Lapp/personal/habits/SwipeRow$2;->this$0:Lapp/personal/habits/SwipeRow;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 113
    iget-object v0, p0, Lapp/personal/habits/SwipeRow$2;->this$0:Lapp/personal/habits/SwipeRow;
    invoke-static { v0 }, Lapp/personal/habits/SwipeRow;->access$100(Lapp/personal/habits/SwipeRow;)Landroid/widget/FrameLayout;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
    return-void
.end method
