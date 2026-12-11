.class Lapp/personal/habits/DragList$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "DragList.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/DragList;->add(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/widget/LinearLayout$LayoutParams;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/DragList;

.field final synthetic val$row:Landroid/view/View;

.method constructor <init>(Lapp/personal/habits/DragList;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 47
    iput-object p1, p0, Lapp/personal/habits/DragList$1;->this$0:Lapp/personal/habits/DragList;
    iput-object p2, p0, Lapp/personal/habits/DragList$1;->val$row:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v3, 1
  .line 49
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 61
    return v3
  :L1
  .line 51
    iget-object v0, p0, Lapp/personal/habits/DragList$1;->this$0:Lapp/personal/habits/DragList;
    iget-object v1, p0, Lapp/personal/habits/DragList$1;->val$row:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/DragList;->access$000(Lapp/personal/habits/DragList;Landroid/view/View;F)V
    goto :L0
  :L2
  .line 54
    iget-object v0, p0, Lapp/personal/habits/DragList$1;->this$0:Lapp/personal/habits/DragList;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    invoke-static { v0, v1 }, Lapp/personal/habits/DragList;->access$100(Lapp/personal/habits/DragList;F)V
    goto :L0
  :L3
  .line 58
    iget-object v0, p0, Lapp/personal/habits/DragList$1;->this$0:Lapp/personal/habits/DragList;
    invoke-static { v0 }, Lapp/personal/habits/DragList;->access$200(Lapp/personal/habits/DragList;)V
    goto :L0
  .line 49
  :L4
  .packed-switch 0
    :L1
    :L3
    :L2
    :L3
  .end packed-switch
.end method
