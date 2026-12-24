.class Lapp/personal/habits/ListEditor$8;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "ListEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$color:[I

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$sort:[I

.field final synthetic val$src:Lapp/personal/habits/TodoList;

.field final synthetic val$type:[I

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Lapp/personal/habits/TodoList;[I[I[ILandroid/app/AlertDialog;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 126
    iput-object p1, p0, Lapp/personal/habits/ListEditor$8;->val$name:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/ListEditor$8;->val$src:Lapp/personal/habits/TodoList;
    iput-object p4, p0, Lapp/personal/habits/ListEditor$8;->val$color:[I
    iput-object p5, p0, Lapp/personal/habits/ListEditor$8;->val$type:[I
    iput-object p6, p0, Lapp/personal/habits/ListEditor$8;->val$sort:[I
    iput-object p7, p0, Lapp/personal/habits/ListEditor$8;->val$dlg:Landroid/app/AlertDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 9
  .prologue
    const/4 v6, 0
  .line 128
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$name:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 129
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  .line 130
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Give it a name"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 162
    return-void
  :L1
    iget-object v1, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/ListEditor$8;->val$src:Lapp/personal/habits/TodoList;
    iget-object v3, p0, Lapp/personal/habits/ListEditor$8;->val$type:[I
    aget v3, v3, v6
    invoke-static { v1, v2, v3, p1 }, Lapp/personal/habits/Care;->mayTurn(Lapp/personal/habits/MainActivity;Lapp/personal/habits/TodoList;ILandroid/view/View;)Z
    move-result v1
    if-eqz v1, :L0
  .line 133
    iget-object v1, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 134
    iget-object v2, p0, Lapp/personal/habits/ListEditor$8;->val$src:Lapp/personal/habits/TodoList;
    if-nez v2, :L3
  .line 135
    new-instance v2, Lapp/personal/habits/TodoList;
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v3
    iget-object v4, p0, Lapp/personal/habits/ListEditor$8;->val$color:[I
    aget v4, v4, v6
    invoke-direct { v2, v3, v0, v4 }, Lapp/personal/habits/TodoList;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
  .line 136
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$type:[I
    aget v0, v0, v6
    iput v0, v2, Lapp/personal/habits/TodoList;->type:I
  .line 137
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$sort:[I
    aget v0, v0, v6
    iput v0, v2, Lapp/personal/habits/TodoList;->sort:I
  .line 138
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 139
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, v2, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
  :L2
  .line 159
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 160
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 161
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L3
  .line 141
    iget-object v2, p0, Lapp/personal/habits/ListEditor$8;->val$src:Lapp/personal/habits/TodoList;
    iget-object v2, v2, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v2
  .line 142
    if-eqz v2, :L2
  .line 143
    iput-object v0, v2, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
  .line 144
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$color:[I
    aget v0, v0, v6
    iput v0, v2, Lapp/personal/habits/TodoList;->color:I
  .line 145
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$sort:[I
    aget v0, v0, v6
    iput v0, v2, Lapp/personal/habits/TodoList;->sort:I
  .line 146
    iget v0, v2, Lapp/personal/habits/TodoList;->type:I
    iget-object v3, p0, Lapp/personal/habits/ListEditor$8;->val$type:[I
    aget v3, v3, v6
    if-eq v0, v3, :L2
  .line 147
    iget-object v0, p0, Lapp/personal/habits/ListEditor$8;->val$type:[I
    aget v0, v0, v6
    iput v0, v2, Lapp/personal/habits/TodoList;->type:I
  .line 148
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 149
    iget-object v4, v2, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v5, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L4
  .line 150
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v4
    if-eqz v4, :L5
  .line 151
    sget-object v4, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v4, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 152
    const/4 v4, 0
    iput-object v4, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 153
    const/4 v4, -1
    iput v4, v0, Lapp/personal/habits/Todo;->time:I
    goto :L4
  :L5
  .line 154
    iput-boolean v6, v0, Lapp/personal/habits/Todo;->checked:Z
    goto :L4
.end method
