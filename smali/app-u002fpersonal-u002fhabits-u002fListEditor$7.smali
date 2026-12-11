.class Lapp/personal/habits/ListEditor$7;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "ListEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$count:I

.field final synthetic val$src:Lapp/personal/habits/TodoList;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/TodoList;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 105
    iput-object p1, p0, Lapp/personal/habits/ListEditor$7;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/ListEditor$7;->val$src:Lapp/personal/habits/TodoList;
    iput p3, p0, Lapp/personal/habits/ListEditor$7;->val$count:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 7
  .prologue
  .line 107
    iget-object v1, p0, Lapp/personal/habits/ListEditor$7;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Deleted list \u00b7 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lapp/personal/habits/ListEditor$7;->val$src:Lapp/personal/habits/TodoList;
    iget-object v2, v2, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v0, p0, Lapp/personal/habits/ListEditor$7;->val$count:I
    if-lez v0, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, " ("
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lapp/personal/habits/ListEditor$7;->val$count:I
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ")"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v2, Lapp/personal/habits/ListEditor$7$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/ListEditor$7$1;-><init>(Lapp/personal/habits/ListEditor$7;)V
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 119
    return-void
  :L1
  .line 107
    const-string v0, ""
    goto :L0
.end method
