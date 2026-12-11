.class Lapp/personal/habits/TodoEditor$4$4;
.super Ljava/lang/Object;
.implements Landroid/widget/TextView$OnEditorActionListener;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$4;

.field final synthetic val$add:Landroid/widget/EditText;

.method constructor <init>(Lapp/personal/habits/TodoEditor$4;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 318
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4$4;->this$0:Lapp/personal/habits/TodoEditor$4;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4$4;->val$add:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 0
  .line 320
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4$4;->val$add:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  .line 321
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 331
    return v0
  :L1
  .line 322
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$4$4;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v2, v2, Lapp/personal/habits/TodoEditor$4;->val$subs:Ljava/util/ArrayList;
    new-instance v3, Lapp/personal/habits/Todo$Sub;
    invoke-direct { v3, v1, v0 }, Lapp/personal/habits/Todo$Sub;-><init>(Ljava/lang/String;Z)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 323
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4$4;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v1, v1, Lapp/personal/habits/TodoEditor$4;->val$drawSubs:[Ljava/lang/Runnable;
    aget-object v0, v1, v0
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 324
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$4;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v0, v0, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4$4;->this$0:Lapp/personal/habits/TodoEditor$4;
    iget-object v1, v1, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 325
    new-instance v1, Lapp/personal/habits/TodoEditor$4$4$1;
    invoke-direct { v1, p0, v0 }, Lapp/personal/habits/TodoEditor$4$4$1;-><init>(Lapp/personal/habits/TodoEditor$4$4;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  .line 331
    const/4 v0, 1
    goto :L0
.end method
