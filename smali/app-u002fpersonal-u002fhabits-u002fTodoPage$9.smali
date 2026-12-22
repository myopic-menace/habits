.class Lapp/personal/habits/TodoPage$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$box:Landroid/widget/ImageView;

.field final synthetic val$done:[Z

.field final synthetic val$list:Lapp/personal/habits/TodoList;

.field final synthetic val$st:Landroid/widget/TextView;

.method constructor <init>(Landroid/widget/ImageView;Lapp/personal/habits/MainActivity;[ZLapp/personal/habits/TodoList;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 411
    iput-object p1, p0, Lapp/personal/habits/TodoPage$9;->val$box:Landroid/widget/ImageView;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$9;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/TodoPage$9;->val$done:[Z
    iput-object p4, p0, Lapp/personal/habits/TodoPage$9;->val$list:Lapp/personal/habits/TodoList;
    iput-object p5, p0, Lapp/personal/habits/TodoPage$9;->val$st:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const v2, -0x342c18
    const/4 v5, 0
  .line 413
    iget-object v3, p0, Lapp/personal/habits/TodoPage$9;->val$box:Landroid/widget/ImageView;
    iget-object v4, p0, Lapp/personal/habits/TodoPage$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/TodoPage$9;->val$done:[Z
    aget-boolean v0, v0, v5
    if-eqz v0, :L4
    const-string v0, "square-check"
  :L0
    iget-object v1, p0, Lapp/personal/habits/TodoPage$9;->val$done:[Z
    aget-boolean v1, v1, v5
    if-eqz v1, :L5
    iget-object v1, p0, Lapp/personal/habits/TodoPage$9;->val$list:Lapp/personal/habits/TodoList;
    iget v1, v1, Lapp/personal/habits/TodoList;->color:I
  :L1
    invoke-static { v4, v0, v1 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 414
    iget-object v0, p0, Lapp/personal/habits/TodoPage$9;->val$st:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/TodoPage$9;->val$done:[Z
    aget-boolean v1, v1, v5
    if-eqz v1, :L6
  :L2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 415
    iget-object v1, p0, Lapp/personal/habits/TodoPage$9;->val$st:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoPage$9;->val$done:[Z
    aget-boolean v0, v0, v5
    if-eqz v0, :L7
    iget-object v0, p0, Lapp/personal/habits/TodoPage$9;->val$st:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaintFlags()I
    move-result v0
    or-int/lit8 v0, v0, 16
  :L3
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setPaintFlags(I)V
  .line 417
    return-void
  :L4
  .line 413
    const-string v0, "square"
    goto :L0
  :L5
    move v1, v2
    goto :L1
  :L6
  .line 414
    const v2, -0xb0906
    goto :L2
  :L7
  .line 416
    iget-object v0, p0, Lapp/personal/habits/TodoPage$9;->val$st:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaintFlags()I
    move-result v0
    and-int/lit8 v0, v0, -17
    goto :L3
.end method
