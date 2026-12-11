.class Lapp/personal/habits/TodoPage$4;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/DragList$OnReorder;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->renderReorder(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage;

.field final synthetic val$l:Lapp/personal/habits/TodoList;

.method constructor <init>(Lapp/personal/habits/TodoPage;Lapp/personal/habits/TodoList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 201
    iput-object p1, p0, Lapp/personal/habits/TodoPage$4;->this$0:Lapp/personal/habits/TodoPage;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$4;->val$l:Lapp/personal/habits/TodoList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onReorder(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 12
  .prologue
    const-wide/16 v4, 1
    const/4 v6, 1
  .line 203
    iget-object v0, p0, Lapp/personal/habits/TodoPage$4;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v7
  .line 205
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v8
    move-wide v2, v4
  :L0
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 206
    invoke-virtual { v7, v0 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v9
  .line 207
    if-eqz v9, :L7
    add-long v0, v2, v4
    iput-wide v2, v9, Lapp/personal/habits/Todo;->order:J
  :L1
    move-wide v2, v0
  .line 208
    goto :L0
  :L2
  .line 209
    iget-object v0, p0, Lapp/personal/habits/TodoPage$4;->val$l:Lapp/personal/habits/TodoList;
    iget-object v0, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v7, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v1
  .line 210
    if-eqz v1, :L6
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->manual()Z
    move-result v0
    if-nez v0, :L6
    move v0, v6
  :L3
  .line 211
    if-eqz v0, :L4
    iput v6, v1, Lapp/personal/habits/TodoList;->sort:I
  :L4
  .line 212
    iget-object v1, p0, Lapp/personal/habits/TodoPage$4;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v1 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    invoke-static { v1, v7 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 213
    iget-object v1, p0, Lapp/personal/habits/TodoPage$4;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v1 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    invoke-static { v1 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 214
    if-eqz v0, :L5
    iget-object v0, p0, Lapp/personal/habits/TodoPage$4;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const-string v1, "This list now uses your order. Change it in Edit list."
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L5
  .line 215
    return-void
  :L6
  .line 210
    const/4 v0, 0
    goto :L3
  :L7
    move-wide v0, v2
    goto :L1
.end method
