.class Lapp/personal/habits/IconPicker$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "IconPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/IconPicker;->show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$cb:Lapp/personal/habits/IconPicker$Picked;

.field final synthetic val$dlg:[Landroid/app/AlertDialog;

.field final synthetic val$e:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/IconPicker$Picked;Ljava/lang/String;[Landroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 54
    iput-object p1, p0, Lapp/personal/habits/IconPicker$1;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    iput-object p2, p0, Lapp/personal/habits/IconPicker$1;->val$e:Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/IconPicker$1;->val$dlg:[Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 56
    iget-object v0, p0, Lapp/personal/habits/IconPicker$1;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    const-string v1, ""
    iget-object v2, p0, Lapp/personal/habits/IconPicker$1;->val$e:Ljava/lang/String;
    invoke-interface { v0, v1, v2 }, Lapp/personal/habits/IconPicker$Picked;->on(Ljava/lang/String;Ljava/lang/String;)V
  .line 57
    iget-object v0, p0, Lapp/personal/habits/IconPicker$1;->val$dlg:[Landroid/app/AlertDialog;
    aget-object v0, v0, v3
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/IconPicker$1;->val$dlg:[Landroid/app/AlertDialog;
    aget-object v0, v0, v3
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  :L0
  .line 58
    return-void
.end method
