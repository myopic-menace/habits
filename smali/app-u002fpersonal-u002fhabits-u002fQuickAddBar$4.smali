.class Lapp/personal/habits/QuickAddBar$4;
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

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$field:Landroid/widget/EditText;

.method constructor <init>(Landroid/widget/EditText;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 89
    iput-object p1, p0, Lapp/personal/habits/QuickAddBar$4;->val$field:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/QuickAddBar$4;->val$c:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 91
    iget-object v0, p0, Lapp/personal/habits/QuickAddBar$4;->val$field:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->requestFocus()Z
  .line 92
    iget-object v0, p0, Lapp/personal/habits/QuickAddBar$4;->val$c:Landroid/content/Context;
    const-string v1, "input_method"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
  .line 93
    if-eqz v0, :L0
    iget-object v1, p0, Lapp/personal/habits/QuickAddBar$4;->val$field:Landroid/widget/EditText;
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
  :L0
  .line 94
    return-void
.end method
