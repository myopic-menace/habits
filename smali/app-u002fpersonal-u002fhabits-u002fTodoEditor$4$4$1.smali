.class Lapp/personal/habits/TodoEditor$4$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$4$4;->onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/TodoEditor$4$4;

.field final synthetic val$last:Landroid/view/View;

.method constructor <init>(Lapp/personal/habits/TodoEditor$4$4;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 325
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4$4$1;->this$1:Lapp/personal/habits/TodoEditor$4$4;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4$4$1;->val$last:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 327
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$4$1;->val$last:Landroid/view/View;
    check-cast v0, Landroid/widget/LinearLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 328
    invoke-virtual { v0 }, Landroid/view/View;->requestFocus()Z
  .line 329
    return-void
.end method
