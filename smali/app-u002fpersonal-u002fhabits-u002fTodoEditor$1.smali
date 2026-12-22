.class Lapp/personal/habits/TodoEditor$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$flag:[Z

.field final synthetic val$flagChip:Landroid/widget/TextView;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.method constructor <init>(Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 117
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$1;->val$flagChip:Landroid/widget/TextView;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$1;->val$flag:[Z
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 119
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$1;->val$flagChip:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$1;->val$flag:[Z
    aget-boolean v0, v0, v4
    if-eqz v0, :L1
    const-string v0, "\ue004  Flagged"
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 120
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$1;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$1;->val$flagChip:Landroid/widget/TextView;
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$1;->val$flag:[Z
    aget-boolean v3, v3, v4
    const v4, -0x3c2b01
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 121
    return-void
  :L1
  .line 119
    const-string v0, "\ue004  Flag it"
    goto :L0
.end method
