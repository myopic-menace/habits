.class Lapp/personal/habits/TodoWidgetConfigActivity$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnApplyWindowInsetsListener;
.source "TodoWidgetConfigActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoWidgetConfigActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoWidgetConfigActivity;

.method constructor <init>(Lapp/personal/habits/TodoWidgetConfigActivity;)V
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lapp/personal/habits/TodoWidgetConfigActivity$1;->this$0:Lapp/personal/habits/TodoWidgetConfigActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
  .registers 7
  .prologue
  .line 58
    invoke-static { }, Landroid/view/WindowInsets$Type;->systemBars()I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;
    move-result-object v0
  .line 59
    iget v1, v0, Landroid/graphics/Insets;->left:I
    iget v2, v0, Landroid/graphics/Insets;->top:I
    iget v3, v0, Landroid/graphics/Insets;->right:I
    iget v0, v0, Landroid/graphics/Insets;->bottom:I
    invoke-virtual { p1, v1, v2, v3, v0 }, Landroid/view/View;->setPadding(IIII)V
  .line 60
    sget-object v0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;
    return-object v0
.end method
