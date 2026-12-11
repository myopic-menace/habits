.class Lapp/personal/habits/LogDialog$3;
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

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;Landroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 87
    iput-object p1, p0, Lapp/personal/habits/LogDialog$3;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/LogDialog$3;->val$id:Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/LogDialog$3;->val$day:Ljava/time/LocalDate;
    iput-object p4, p0, Lapp/personal/habits/LogDialog$3;->val$dlg:Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 8
  .prologue
  .line 89
    iget-object v0, p0, Lapp/personal/habits/LogDialog$3;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/LogDialog$3;->val$id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/LogDialog$3;->val$day:Ljava/time/LocalDate;
    const-wide/16 v4, 0
    invoke-static { v0, v1, v2, v4, v5 }, Lapp/personal/habits/Actions;->setHabitValue(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;D)V
  .line 90
    iget-object v0, p0, Lapp/personal/habits/LogDialog$3;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 91
    iget-object v0, p0, Lapp/personal/habits/LogDialog$3;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 92
    return-void
.end method
