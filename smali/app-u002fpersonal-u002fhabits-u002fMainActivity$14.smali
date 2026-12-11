.class Lapp/personal/habits/MainActivity$14;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->renderPage()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 563
    iput-object p1, p0, Lapp/personal/habits/MainActivity$14;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 564
    iget-object v0, p0, Lapp/personal/habits/MainActivity$14;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$14;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/MainActivity;->access$1000(Lapp/personal/habits/MainActivity;)Landroid/widget/LinearLayout;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/MainActivity$14;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/MainActivity;->access$1000(Lapp/personal/habits/MainActivity;)Landroid/widget/LinearLayout;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-static { v0, v1 }, Lapp/personal/habits/MainActivity;->access$1100(Lapp/personal/habits/MainActivity;Landroid/view/View;)V
    return-void
.end method
