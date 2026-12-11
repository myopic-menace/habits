.class Lapp/personal/habits/MindDialogs$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->addWin(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$e:Landroid/widget/EditText;

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Landroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 210
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$6;->val$e:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$6;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/MindDialogs$6;->val$dlg:Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 6
  .prologue
  .line 212
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$6;->val$e:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 213
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  .line 214
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$6;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Write the win first"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 222
    return-void
  :L1
  .line 217
    const/16 v1, 16
    invoke-virtual { p1, v1 }, Landroid/view/View;->performHapticFeedback(I)Z
  .line 218
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$6;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v1 }, Landroid/app/AlertDialog;->dismiss()V
  .line 219
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$6;->val$a:Lapp/personal/habits/MainActivity;
    const-string v2, "Win added to the jar"
    new-instance v3, Lapp/personal/habits/MindDialogs$6$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/MindDialogs$6$1;-><init>(Lapp/personal/habits/MindDialogs$6;Ljava/lang/String;)V
    invoke-virtual { v1, v2, v3 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
.end method
