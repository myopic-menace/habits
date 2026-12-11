.class Lapp/personal/habits/QuickAddBar$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QuickAddBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/QuickAddBar;->make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$field:Landroid/widget/EditText;

.field final synthetic val$flag:Z

.field final synthetic val$listId:Ljava/lang/String;

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 68
    iput-object p1, p0, Lapp/personal/habits/QuickAddBar$2;->val$field:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/QuickAddBar$2;->val$listId:Ljava/lang/String;
    iput-boolean p4, p0, Lapp/personal/habits/QuickAddBar$2;->val$flag:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 70
    iget-object v0, p0, Lapp/personal/habits/QuickAddBar$2;->val$field:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 71
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 78
    return-void
  :L1
  .line 72
    iget-object v1, p0, Lapp/personal/habits/QuickAddBar$2;->val$field:Landroid/widget/EditText;
    const-string v2, ""
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 73
    iget-object v1, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v1 }, Lapp/personal/habits/MainActivity;->snapshot()Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 74
    iget-object v2, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/QuickAddBar$2;->val$listId:Ljava/lang/String;
    iget-boolean v4, p0, Lapp/personal/habits/QuickAddBar$2;->val$flag:Z
    invoke-static { v2, v0, v3, v4 }, Lapp/personal/habits/QuickAddBar;->add(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v0
  .line 75
    iget-object v2, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v3, 1
    iput-boolean v3, v2, Lapp/personal/habits/MainActivity;->focusQuickAdd:Z
  .line 76
    iget-object v2, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v2 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 77
    iget-object v2, p0, Lapp/personal/habits/QuickAddBar$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v2, v0, v1 }, Lapp/personal/habits/MainActivity;->offerUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
    goto :L0
.end method
