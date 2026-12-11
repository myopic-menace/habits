.class Lapp/personal/habits/QuickAddBar$1;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "QuickAddBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/QuickAddBar;->make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$checklist:Z

.field final synthetic val$go:Landroid/widget/ImageView;

.field final synthetic val$listId:Ljava/lang/String;

.field final synthetic val$preview:Landroid/widget/TextView;

.method constructor <init>(Landroid/widget/ImageView;ZLapp/personal/habits/MainActivity;Ljava/lang/String;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 57
    iput-object p1, p0, Lapp/personal/habits/QuickAddBar$1;->val$go:Landroid/widget/ImageView;
    iput-boolean p2, p0, Lapp/personal/habits/QuickAddBar$1;->val$checklist:Z
    iput-object p3, p0, Lapp/personal/habits/QuickAddBar$1;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/QuickAddBar$1;->val$listId:Ljava/lang/String;
    iput-object p5, p0, Lapp/personal/habits/QuickAddBar$1;->val$preview:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 7
  .prologue
    const/16 v1, 8
    const/4 v2, 0
  .line 61
    invoke-interface { p1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
  .line 62
    iget-object v4, p0, Lapp/personal/habits/QuickAddBar$1;->val$go:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L0
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 63
    iget-boolean v0, p0, Lapp/personal/habits/QuickAddBar$1;->val$checklist:Z
    if-nez v0, :L1
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
  :L1
    const-string v0, ""
  :L2
  .line 64
    iget-object v3, p0, Lapp/personal/habits/QuickAddBar$1;->val$preview:Landroid/widget/TextView;
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 65
    iget-object v3, p0, Lapp/personal/habits/QuickAddBar$1;->val$preview:Landroid/widget/TextView;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L6
  :L3
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 66
    return-void
  :L4
    move v0, v2
  .line 62
    goto :L0
  :L5
  .line 63
    iget-object v0, p0, Lapp/personal/habits/QuickAddBar$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/QuickAddBar$1;->val$listId:Ljava/lang/String;
    invoke-static { v0, v3, v4 }, Lapp/personal/habits/QuickAddBar;->access$000(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L6
    move v1, v2
  .line 65
    goto :L3
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 58
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 59
    return-void
.end method
