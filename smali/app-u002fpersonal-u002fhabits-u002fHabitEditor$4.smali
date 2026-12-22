.class Lapp/personal/habits/HabitEditor$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$color:[I

.field final synthetic val$colors:Landroid/widget/LinearLayout;

.field final synthetic val$drawColors:[Ljava/lang/Runnable;

.field final synthetic val$drawIcon:Ljava/lang/Runnable;

.method constructor <init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;[I[Ljava/lang/Runnable;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 135
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$4;->val$colors:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$4;->val$color:[I
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$4;->val$drawColors:[Ljava/lang/Runnable;
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$4;->val$drawIcon:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 11
  .prologue
    const/high16 v9, 16448
    const/4 v1, 0
  .line 137
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$4;->val$colors:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 138
    sget-object v2, Lapp/personal/habits/Store;->PALETTE:[I
    array-length v3, v2
    move v0, v1
  :L0
    if-ge v0, v3, :L2
    aget v4, v2, v0
  .line 139
    new-instance v5, Landroid/view/View;
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { v5, v6 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 140
    invoke-static { v4 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v6
  .line 141
    iget-object v7, p0, Lapp/personal/habits/HabitEditor$4;->val$color:[I
    aget v7, v7, v1
    if-ne v4, v7, :L1
    iget-object v7, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v7, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const v8, -0xb0906
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
  :L1
  .line 142
    invoke-virtual { v5, v6 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 143
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v7, 16864
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-static { v1, v6 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
  .line 144
    const/high16 v7, 16256
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 145
    iget-object v7, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v7, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v8, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v6, v7, v1, v8, v1 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 146
    new-instance v7, Lapp/personal/habits/HabitEditor$4$1;
    invoke-direct { v7, p0, v4 }, Lapp/personal/habits/HabitEditor$4$1;-><init>(Lapp/personal/habits/HabitEditor$4;I)V
    invoke-static { v5, v7 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 149
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$4;->val$colors:Landroid/widget/LinearLayout;
    invoke-virtual { v4, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 151
    return-void
.end method
