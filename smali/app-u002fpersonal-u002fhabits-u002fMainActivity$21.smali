.class Lapp/personal/habits/MainActivity$21;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->addMenuAndPlus(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$menu:Landroid/widget/ImageView;

.method constructor <init>(Lapp/personal/habits/MainActivity;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 642
    iput-object p1, p0, Lapp/personal/habits/MainActivity$21;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$21;->val$menu:Landroid/widget/ImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 643
    iget-object v0, p0, Lapp/personal/habits/MainActivity$21;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$21;->val$menu:Landroid/widget/ImageView;
    invoke-static { v0, v1 }, Lapp/personal/habits/MainActivity;->access$1200(Lapp/personal/habits/MainActivity;Landroid/view/View;)V
    return-void
.end method
