.class Lapp/personal/habits/IconPicker$3;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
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

.field final synthetic val$items:Ljava/util/List;

.method constructor <init>(Lapp/personal/habits/IconPicker$Picked;Ljava/util/List;[Landroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 88
    iput-object p1, p0, Lapp/personal/habits/IconPicker$3;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    iput-object p2, p0, Lapp/personal/habits/IconPicker$3;->val$items:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/IconPicker$3;->val$dlg:[Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView",
      "<*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 10
  .prologue
    const/4 v3, 0
  .line 90
    iget-object v1, p0, Lapp/personal/habits/IconPicker$3;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    iget-object v0, p0, Lapp/personal/habits/IconPicker$3;->val$items:Ljava/util/List;
    invoke-interface { v0, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    const-string v2, ""
    invoke-interface { v1, v0, v2 }, Lapp/personal/habits/IconPicker$Picked;->on(Ljava/lang/String;Ljava/lang/String;)V
  .line 91
    iget-object v0, p0, Lapp/personal/habits/IconPicker$3;->val$dlg:[Landroid/app/AlertDialog;
    aget-object v0, v0, v3
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/IconPicker$3;->val$dlg:[Landroid/app/AlertDialog;
    aget-object v0, v0, v3
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  :L0
  .line 92
    return-void
.end method
