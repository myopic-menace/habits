.class Lapp/personal/habits/MainActivity$26;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->showMenu(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 783
    iput-object p1, p0, Lapp/personal/habits/MainActivity$26;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 4
  .prologue
  .line 785
    iget-object v0, p0, Lapp/personal/habits/MainActivity$26;->this$0:Lapp/personal/habits/MainActivity;
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v1
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->onMenu(I)V
  .line 786
    const/4 v0, 1
    return v0
.end method
