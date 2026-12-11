.class Lapp/personal/habits/LogDialog$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LogDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/LogDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$num:Landroid/widget/EditText;

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;Landroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 74
    iput-object p1, p0, Lapp/personal/habits/LogDialog$2;->val$num:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/LogDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/LogDialog$2;->val$id:Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/LogDialog$2;->val$day:Ljava/time/LocalDate;
    iput-object p5, p0, Lapp/personal/habits/LogDialog$2;->val$dlg:Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 9
  .prologue
    const-wide/16 v2, 0
  :L0
  .line 78
    iget-object v0, p0, Lapp/personal/habits/LogDialog$2;->val$num:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
  :L1
    move-result-wide v0
  :L2
  .line 82
    iget-object v4, p0, Lapp/personal/habits/LogDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/LogDialog$2;->val$id:Ljava/lang/String;
    iget-object v6, p0, Lapp/personal/habits/LogDialog$2;->val$day:Ljava/time/LocalDate;
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
    invoke-static { v4, v5, v6, v0, v1 }, Lapp/personal/habits/Actions;->setHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .line 83
    iget-object v0, p0, Lapp/personal/habits/LogDialog$2;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 84
    iget-object v0, p0, Lapp/personal/habits/LogDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 85
    return-void
  :L3
  .line 79
    move-exception v0
    move-wide v0, v2
  .line 80
    goto :L2
.end method
