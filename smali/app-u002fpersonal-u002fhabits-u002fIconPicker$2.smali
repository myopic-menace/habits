.class Lapp/personal/habits/IconPicker$2;
.super Landroid/widget/BaseAdapter;
.source "IconPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/IconPicker;->show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$color:I

.field final synthetic val$items:Ljava/util/List;

.method constructor <init>(Ljava/util/List;Landroid/content/Context;I)V
  .registers 4
  .prologue
  .line 73
    iput-object p1, p0, Lapp/personal/habits/IconPicker$2;->val$items:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    iput p3, p0, Lapp/personal/habits/IconPicker$2;->val$color:I
    invoke-direct { p0 }, Landroid/widget/BaseAdapter;-><init>()V
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 74
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
  .registers 3
  .prologue
  .line 75
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public getItemId(I)J
  .registers 4
  .prologue
  .line 76
    int-to-long v0, p1
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 8
  .prologue
  .line 78
    instance-of v0, p2, Landroid/widget/ImageView;
    if-eqz v0, :L1
    check-cast p2, Landroid/widget/ImageView;
  :L0
  .line 79
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    const/high16 v1, 16672
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 80
    invoke-virtual { p2, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 81
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;
    const/4 v1, -1
    iget-object v2, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    const/high16 v3, 16960
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 82
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    const v1, 0x14ffffff
    const v2, 0x21ffffff
    const/high16 v3, 16736
    invoke-static { v0, v1, v2, v3 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 83
    iget-object v1, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    iget v2, p0, Lapp/personal/habits/IconPicker$2;->val$color:I
    invoke-static { v2 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v2
    invoke-static { v1, v0, v2 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 84
    return-object p2
  :L1
  .line 78
    new-instance p2, Landroid/widget/ImageView;
    iget-object v0, p0, Lapp/personal/habits/IconPicker$2;->val$c:Landroid/content/Context;
    invoke-direct { p2, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    goto :L0
.end method
