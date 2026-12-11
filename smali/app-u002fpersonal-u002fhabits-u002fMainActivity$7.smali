.class Lapp/personal/habits/MainActivity$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->buildShell()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 400
    iput-object p1, p0, Lapp/personal/habits/MainActivity$7;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 12
  .prologue
  .line 402
    sub-int v0, p4, p2
    sub-int v1, p8, p6
    if-ne v0, v1, :L0
    sub-int v0, p5, p3
    sub-int v1, p9, p7
    if-eq v0, v1, :L1
  :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity$7;->this$0:Lapp/personal/habits/MainActivity;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lapp/personal/habits/MainActivity;->access$600(Lapp/personal/habits/MainActivity;Z)V
  :L1
  .line 403
    return-void
.end method
