.class Lapp/personal/habits/MainActivity$22;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->addMenu(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 658
    iput-object p1, p0, Lapp/personal/habits/MainActivity$22;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 6
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 660
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    if-ne v0, v3, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity$22;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2, v2 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 663
    return v3
  :L1
  .line 661
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L2
    iget-object v0, p0, Lapp/personal/habits/MainActivity$22;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2, v2, v3 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L0
  :L2
  .line 662
    iget-object v0, p0, Lapp/personal/habits/MainActivity$22;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2 }, Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
.end method
