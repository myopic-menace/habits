.class Lapp/personal/habits/LogDialog$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LogDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/LogDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$num:Landroid/widget/EditText;

.field final synthetic val$v:D

.method constructor <init>(Landroid/widget/EditText;D)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 43
    iput-object p1, p0, Lapp/personal/habits/LogDialog$1;->val$num:Landroid/widget/EditText;
    iput-wide p2, p0, Lapp/personal/habits/LogDialog$1;->val$v:D
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 7
  :L0
  .prologue
  .line 47
    iget-object v0, p0, Lapp/personal/habits/LogDialog$1;->val$num:Landroid/widget/EditText;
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
  .line 51
    iget-object v2, p0, Lapp/personal/habits/LogDialog$1;->val$num:Landroid/widget/EditText;
    iget-wide v4, p0, Lapp/personal/habits/LogDialog$1;->val$v:D
    add-double/2addr v0, v4
    invoke-static { v0, v1 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 52
    return-void
  :L3
  .line 48
    move-exception v0
  .line 49
    const-wide/16 v0, 0
    goto :L2
.end method
