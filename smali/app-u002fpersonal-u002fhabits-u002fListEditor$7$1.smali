.class Lapp/personal/habits/ListEditor$7$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ListEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/ListEditor$7;->onClick(Landroid/content/DialogInterface;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/ListEditor$7;

.method constructor <init>(Lapp/personal/habits/ListEditor$7;)V
  .registers 2
  .prologue
  .line 107
    iput-object p1, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 109
    iget-object v0, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    iget-object v0, v0, Lapp/personal/habits/ListEditor$7;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 110
    iget-object v0, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    iget-object v0, v0, Lapp/personal/habits/ListEditor$7;->val$src:Lapp/personal/habits/TodoList;
    iget-object v0, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v2, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
  .line 111
    if-eqz v0, :L0
    iget-object v1, v2, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v3, 2
    if-ge v1, v3, :L1
  :L0
  .line 117
    return-void
  :L1
  .line 112
    iget-object v1, v2, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 113
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L2
    if-ltz v1, :L4
  .line 114
    iget-object v0, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    iget-object v0, v0, Lapp/personal/habits/ListEditor$7;->val$src:Lapp/personal/habits/TodoList;
    iget-object v3, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v3, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L3
  .line 113
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L2
  :L4
  .line 115
    iget-object v0, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    iget-object v0, v0, Lapp/personal/habits/ListEditor$7;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 116
    iget-object v0, p0, Lapp/personal/habits/ListEditor$7$1;->this$0:Lapp/personal/habits/ListEditor$7;
    iget-object v0, v0, Lapp/personal/habits/ListEditor$7;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, ""
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
    goto :L0
.end method
