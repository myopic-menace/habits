.class Lapp/personal/habits/MindDialogs$2$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$2;

.method constructor <init>(Lapp/personal/habits/MindDialogs$2;)V
  .registers 2
  .prologue
  .line 112
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/high16 v5, 16816
  .line 114
    new-instance v0, Landroid/widget/EditText;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 115
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 116
    const-string v1, "e.g. Headache, Date night"
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 117
    const/16 v1, 16385
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 118
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 119
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v2, v2, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v2, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    iget-object v3, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v3, v3, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16512
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    iget-object v4, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v4, v4, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 120
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 121
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v2, v2, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    const-string v3, "New tag"
    invoke-virtual { v2, v3 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Add"
    new-instance v3, Lapp/personal/habits/MindDialogs$2$3$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/MindDialogs$2$3$1;-><init>(Lapp/personal/habits/MindDialogs$2$3;Landroid/widget/EditText;)V
  .line 122
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Cancel"
    const/4 v2, 0
  .line 132
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 133
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L0
  .line 134
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 135
    return-void
.end method
