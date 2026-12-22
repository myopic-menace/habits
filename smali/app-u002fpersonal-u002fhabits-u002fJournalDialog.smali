.class final Lapp/personal/habits/JournalDialog;
.super Ljava/lang/Object;
.source "JournalDialog.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
  .registers 21
  .prologue
  .line 24
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 25
    move-object/from16 v0, p1
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v4
  .line 26
    if-nez v4, :L1
  :L0
  .line 106
    return-void
  :L1
  .line 27
    iget-object v1, v4, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v3
  .line 28
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
  .line 29
    iget-object v1, v4, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    move-object/from16 v0, p2
    invoke-virtual { v1, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Lapp/personal/habits/Mind$Entry;
  .line 30
    const/4 v1, 1
    iget v2, v4, Lapp/personal/habits/Habit;->lines:I
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v14
  .line 31
    const/4 v1, 1
    new-array v2, v1, [I
    const/4 v1, 0
    const/4 v6, 0
    aput v6, v2, v1
  .line 32
    const/4 v1, 1
    new-array v6, v1, [Ljava/lang/String;
    const/4 v7, 0
    if-eqz v13, :L9
    iget-object v1, v13, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L9
    iget-object v1, v13, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  :L2
    aput-object v1, v6, v7
  .line 34
    new-instance v15, Landroid/widget/ScrollView;
    move-object/from16 v0, p0
    invoke-direct { v15, v0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 35
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v16
  .line 36
    const/high16 v1, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v7, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v9, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    move-object/from16 v0, v16
    invoke-virtual { v0, v1, v7, v8, v9 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 37
    invoke-virtual/range { v15 .. v16 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 39
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    move-object/from16 v0, p2
    invoke-virtual { v0, v5 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L10
    const-string v1, "TODAY"
  :L3
    invoke-virtual { v7, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v5, " \u00b7 "
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v5, v4, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 40
    invoke-virtual { v5 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v5, 16696
    iget v7, v4, Lapp/personal/habits/Habit;->color:I
    invoke-static { v7 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v7
    const/4 v8, 1
  .line 39
    move-object/from16 v0, p0
    invoke-static { v0, v1, v5, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 41
    const v5, 1034147594
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 42
    move-object/from16 v0, v16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 43
    const/4 v1, 0
    aget-object v1, v6, v1
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L5
  .line 44
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 45
    const/16 v1, 48
    invoke-virtual { v8, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 46
    const/4 v1, 0
    aget-object v1, v6, v1
    const/high16 v5, 16800
    const v7, -0xb0906
    const/4 v9, 0
    move-object/from16 v0, p0
    invoke-static { v0, v1, v5, v7, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v7
  .line 47
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v7, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 48
    const/4 v1, 0
    const v5, 1066192077
    invoke-virtual { v7, v1, v5 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 49
    const/4 v1, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v9, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/high16 v10, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    invoke-virtual { v7, v1, v5, v9, v10 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 50
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v8, v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 51
    iget-object v1, v3, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    array-length v1, v1
    const/4 v5, 1
    if-le v1, v5, :L4
  .line 52
    const-string v1, "arrows-shuffle"
    const v5, -0x342c18
    const/16 v9, 36
    const/4 v10, 0
    move-object/from16 v0, p0
    invoke-static { v0, v1, v5, v9, v10 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v9
  .line 53
    const-string v1, "Different prompt"
    invoke-virtual { v9, v1 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 54
    new-instance v1, Lapp/personal/habits/JournalDialog$1;
    move-object/from16 v5, p2
    invoke-direct/range { v1 .. v7 }, Lapp/personal/habits/JournalDialog$1;-><init>([ILapp/personal/habits/Mind$Pack;Lapp/personal/habits/Habit;Ljava/time/LocalDate;[Ljava/lang/String;Landroid/widget/TextView;)V
    invoke-static { v9, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 63
    invoke-virtual { v8, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L4
  .line 65
    move-object/from16 v0, v16
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L5
  .line 67
    new-instance v17, Ljava/util/ArrayList;
    invoke-direct/range { v17 .. v17 }, Ljava/util/ArrayList;-><init>()V
  .line 68
    const/4 v1, 0
    move v2, v1
  :L6
    if-ge v2, v14, :L12
  .line 69
    new-instance v5, Landroid/widget/EditText;
    move-object/from16 v0, p0
    invoke-direct { v5, v0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 70
    invoke-static { v3, v2 }, Lapp/personal/habits/Mind;->label(Lapp/personal/habits/Mind$Pack;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v5, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 71
    const v1, 147457
    invoke-virtual { v5, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 72
    const/4 v1, 1
    if-ne v14, v1, :L11
    const/4 v1, 4
  :L7
    invoke-virtual { v5, v1 }, Landroid/widget/EditText;->setMinLines(I)V
  .line 73
    const v1, 8388659
    invoke-virtual { v5, v1 }, Landroid/widget/EditText;->setGravity(I)V
  .line 74
    if-eqz v13, :L8
    iget-object v1, v13, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v2, v1, :L8
    iget-object v1, v13, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v5, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L8
  .line 75
    const/4 v7, -1
    const/4 v8, -2
    const/4 v9, 0
    const/high16 v1, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    invoke-static/range { v7 .. v12 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 76
    move-object/from16 v0, v17
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 68
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L6
  :L9
  .line 32
    iget-object v1, v4, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    const/4 v8, 0
    move-object/from16 v0, p2
    invoke-static { v3, v1, v0, v8 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v1
    goto/16 :L2
  :L10
  .line 39
    const-string v1, "EEE, MMM d"
    invoke-static { v1 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v1
    move-object/from16 v0, p2
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v1
    goto/16 :L3
  :L11
  .line 72
    const/4 v1, 1
    goto :L7
  :L12
  .line 78
    const-string v1, "It counts once every line has something in it. A few words is plenty."
    const/high16 v2, 16704
    const v5, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v1, v2, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 79
    const/4 v2, 0
    const/high16 v5, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v1, v2, v5, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 80
    const/4 v2, 1
    if-le v14, v2, :L13
    move-object/from16 v0, v16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L13
  .line 82
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
  .line 83
    sget-object v1, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
    if-ne v3, v1, :L17
    iget-object v1, v4, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  :L14
    invoke-virtual { v2, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 84
    invoke-virtual { v1, v15 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Save"
    const/4 v3, 0
  .line 85
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Cancel"
    const/4 v3, 0
  .line 86
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 87
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v9
  .line 88
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :L16
    if-eqz v13, :L15
    invoke-virtual { v13 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v1
    if-eqz v1, :L16
  :L15
  .line 89
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L16
  .line 90
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->show()V
  .line 91
    const/4 v1, 0
    move-object/from16 v0, v17
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->requestFocus()Z
  .line 92
    const/4 v1, -1
    invoke-virtual { v9, v1 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v1
    new-instance v5, Lapp/personal/habits/JournalDialog$2;
    move-object/from16 v7, v17
    move v8, v14
    move-object/from16 v10, p0
    move-object v11, v4
    move-object/from16 v12, p1
    move-object/from16 v13, p2
    invoke-direct/range { v5 .. v13 }, Lapp/personal/habits/JournalDialog$2;-><init>([Ljava/lang/String;Ljava/util/List;ILandroid/app/AlertDialog;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/lang/String;Ljava/time/LocalDate;)V
    invoke-virtual { v1, v5 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto/16 :L0
  :L17
  .line 83
    iget-object v1, v3, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
    goto :L14
.end method
