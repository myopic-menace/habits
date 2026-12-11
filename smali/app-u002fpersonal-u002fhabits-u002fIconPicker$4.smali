.class Lapp/personal/habits/IconPicker$4;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "IconPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/IconPicker;->show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$adapter:Landroid/widget/BaseAdapter;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$grid:Landroid/widget/GridView;

.field final synthetic val$items:Ljava/util/List;

.method constructor <init>(Ljava/util/List;Landroid/content/Context;Landroid/widget/BaseAdapter;Landroid/widget/GridView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 96
    iput-object p1, p0, Lapp/personal/habits/IconPicker$4;->val$items:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/IconPicker$4;->val$c:Landroid/content/Context;
    iput-object p3, p0, Lapp/personal/habits/IconPicker$4;->val$adapter:Landroid/widget/BaseAdapter;
    iput-object p4, p0, Lapp/personal/habits/IconPicker$4;->val$grid:Landroid/widget/GridView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 5
  .prologue
  .line 100
    iget-object v0, p0, Lapp/personal/habits/IconPicker$4;->val$items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 101
    iget-object v0, p0, Lapp/personal/habits/IconPicker$4;->val$items:Ljava/util/List;
    iget-object v1, p0, Lapp/personal/habits/IconPicker$4;->val$c:Landroid/content/Context;
    invoke-interface { p1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Ico;->search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 102
    iget-object v0, p0, Lapp/personal/habits/IconPicker$4;->val$adapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v0 }, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
  .line 103
    iget-object v0, p0, Lapp/personal/habits/IconPicker$4;->val$grid:Landroid/widget/GridView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/GridView;->setSelection(I)V
  .line 104
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 97
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 98
    return-void
.end method
