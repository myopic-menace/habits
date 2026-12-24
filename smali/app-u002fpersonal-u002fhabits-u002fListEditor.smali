.class final Lapp/personal/habits/ListEditor;
.super Ljava/lang/Object;
.source "ListEditor.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
  .registers 25
  .prologue
  .line 18
    move-object/from16 v0, p0
    iget-object v15, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
  .line 19
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v16
  .line 20
    if-nez p1, :L2
    const/4 v2, 0
    move-object v14, v2
  :L0
  .line 21
    if-eqz p1, :L3
    if-nez v14, :L3
  :L1
  .line 164
    return-void
  :L2
  .line 20
    move-object/from16 v0, v16
    move-object/from16 v1, p1
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v2
    move-object v14, v2
    goto :L0
  :L3
  .line 22
    const/4 v2, 1
    new-array v0, v2, [I
    move-object/from16 v17, v0
    const/4 v3, 0
    if-eqz v14, :L12
    iget v2, v14, Lapp/personal/habits/TodoList;->color:I
  :L4
    aput v2, v17, v3
  .line 23
    const/4 v2, 1
    new-array v0, v2, [I
    move-object/from16 v18, v0
    const/4 v3, 0
    if-eqz v14, :L13
    iget v2, v14, Lapp/personal/habits/TodoList;->type:I
  :L5
    aput v2, v18, v3
  .line 24
    const/4 v2, 1
    new-array v10, v2, [I
    const/4 v3, 0
    if-eqz v14, :L14
    iget v2, v14, Lapp/personal/habits/TodoList;->sort:I
  :L6
    aput v2, v10, v3
  .line 26
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v19
  .line 27
    const/high16 v2, 16832
    move-object/from16 v0, p0
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16832
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    move-object/from16 v0, v19
    invoke-virtual { v0, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 28
    new-instance v20, Landroid/widget/EditText;
    move-object/from16 v0, v20
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 29
    const-string v2, "List name, e.g. Home or Groceries"
    move-object/from16 v0, v20
    invoke-virtual { v0, v2 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 30
    const/4 v2, 1
    move-object/from16 v0, v20
    invoke-virtual { v0, v2 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 31
    const/16 v2, 8193
    move-object/from16 v0, v20
    invoke-virtual { v0, v2 }, Landroid/widget/EditText;->setInputType(I)V
  .line 32
    if-eqz v14, :L7
    iget-object v2, v14, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    move-object/from16 v0, v20
    invoke-virtual { v0, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L7
  .line 33
    invoke-virtual/range { v19 .. v20 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 35
    const-string v2, "Kind"
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    move-object/from16 v0, v19
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 36
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 37
    const-string v2, "Tasks"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v21
  .line 38
    const-string v2, "Checklist / shopping"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v12
  .line 39
    const/4 v2, -2
    const/4 v3, -2
    const/4 v4, 0
    const/4 v5, 0
    const/high16 v6, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, v21
    invoke-virtual { v8, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 40
    invoke-virtual { v8, v12 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 41
    move-object/from16 v0, v19
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 42
    const-string v2, ""
    const/high16 v3, 16704
    const v4, -0x342c18
    const/4 v5, 0
    move-object/from16 v0, p0
    invoke-static { v0, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v13
  .line 43
    const/4 v2, 0
    const/high16 v3, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v13, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 44
    move-object/from16 v0, v19
    invoke-virtual { v0, v13 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 45
    const-string v2, "Sort"
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v22
  .line 46
    move-object/from16 v0, v19
    move-object/from16 v1, v22
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 47
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 48
    const-string v2, "By date"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v9
  .line 49
    const-string v2, "My order"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v11
  .line 50
    const/4 v2, -2
    const/4 v3, -2
    const/4 v4, 0
    const/4 v5, 0
    const/high16 v6, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v8, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    invoke-virtual { v8, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 52
    move-object/from16 v0, v19
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 53
    new-instance v2, Lapp/personal/habits/ListEditor$1;
    move-object/from16 v3, p0
    move-object v4, v15
    move-object/from16 v5, v21
    move-object/from16 v6, v18
    move-object/from16 v7, v22
    invoke-direct/range { v2 .. v13 }, Lapp/personal/habits/ListEditor$1;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
  .line 66
    invoke-interface { v2 }, Ljava/lang/Runnable;->run()V
  .line 67
    new-instance v3, Lapp/personal/habits/ListEditor$2;
    invoke-direct { v3, v10, v2 }, Lapp/personal/habits/ListEditor$2;-><init>([ILjava/lang/Runnable;)V
    invoke-static { v9, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 68
    new-instance v3, Lapp/personal/habits/ListEditor$3;
    invoke-direct { v3, v10, v2 }, Lapp/personal/habits/ListEditor$3;-><init>([ILjava/lang/Runnable;)V
    invoke-static { v11, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 69
    new-instance v3, Lapp/personal/habits/ListEditor$4;
    move-object/from16 v0, v18
    invoke-direct { v3, v0, v2 }, Lapp/personal/habits/ListEditor$4;-><init>([ILjava/lang/Runnable;)V
    move-object/from16 v0, v21
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 70
    new-instance v3, Lapp/personal/habits/ListEditor$5;
    move-object/from16 v0, v18
    invoke-direct { v3, v0, v2 }, Lapp/personal/habits/ListEditor$5;-><init>([ILjava/lang/Runnable;)V
    invoke-static { v12, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 72
    const-string v2, "Color"
    move-object/from16 v0, p0
    invoke-static { v0, v15, v2 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    move-object/from16 v0, v19
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 73
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 74
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Runnable;
  .line 75
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/ListEditor$6;
    move-object/from16 v0, p0
    move-object/from16 v1, v17
    invoke-direct { v5, v2, v0, v1, v3 }, Lapp/personal/habits/ListEditor$6;-><init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;[I[Ljava/lang/Runnable;)V
    aput-object v5, v3, v4
  .line 93
    const/4 v4, 0
    aget-object v3, v3, v4
    invoke-interface { v3 }, Ljava/lang/Runnable;->run()V
  .line 94
    move-object/from16 v0, v19
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 96
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v3
  .line 97
    if-nez v14, :L15
    const-string v2, "New list"
  :L8
    invoke-virtual { v3, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
  .line 98
    move-object/from16 v0, v19
    invoke-virtual { v2, v0 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v3
  .line 99
    if-nez v14, :L16
    const-string v2, "Add"
  :L9
    const/4 v4, 0
    invoke-virtual { v3, v2, v4 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    const-string v3, "Cancel"
    const/4 v4, 0
  .line 100
    invoke-virtual { v2, v3, v4 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 101
    if-eqz v14, :L18
    move-object/from16 v0, v16
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 1
    if-le v2, v3, :L18
  .line 102
    const/4 v2, 0
  .line 103
    move-object/from16 v0, v16
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v3, v2
  :L10
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L17
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Todo;
    iget-object v6, v14, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v2, v2, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v6, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L20
    add-int/lit8 v2, v3, 1
  :L11
    move v3, v2
    goto :L10
  :L12
  .line 22
    sget-object v2, Lapp/personal/habits/Store;->PALETTE:[I
    move-object/from16 v0, v16
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    add-int/lit8 v4, v4, 1
    sget-object v5, Lapp/personal/habits/Store;->PALETTE:[I
    array-length v5, v5
    rem-int/2addr v4, v5
    aget v2, v2, v4
    goto/16 :L4
  :L13
  .line 23
    const/4 v2, 0
    goto/16 :L5
  :L14
  .line 24
    const/4 v2, 0
    goto/16 :L6
  :L15
  .line 97
    const-string v2, "Edit list"
    goto :L8
  :L16
  .line 99
    const-string v2, "Save"
    goto :L9
  :L17
  .line 105
    const-string v2, "Delete"
    new-instance v5, Lapp/personal/habits/ListEditor$7;
    move-object/from16 v0, p0
    invoke-direct { v5, v0, v14, v3 }, Lapp/personal/habits/ListEditor$7;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/TodoList;I)V
    invoke-virtual { v4, v2, v5 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L18
  .line 122
    invoke-virtual { v4 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v11
  .line 123
    if-nez v14, :L19
    invoke-virtual { v11 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    if-eqz v2, :L19
  .line 124
    invoke-virtual { v11 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    const/4 v3, 4
    invoke-virtual { v2, v3 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L19
  .line 125
    invoke-virtual { v11 }, Landroid/app/AlertDialog;->show()V
  .line 126
    const/4 v2, -1
    invoke-virtual { v11, v2 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v2
    new-instance v4, Lapp/personal/habits/ListEditor$8;
    move-object/from16 v5, v20
    move-object/from16 v6, p0
    move-object v7, v14
    move-object/from16 v8, v17
    move-object/from16 v9, v18
    invoke-direct/range { v4 .. v11 }, Lapp/personal/habits/ListEditor$8;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Lapp/personal/habits/TodoList;[I[I[ILandroid/app/AlertDialog;)V
    invoke-virtual { v2, v4 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto/16 :L1
  :L20
    move v2, v3
    goto :L11
.end method
