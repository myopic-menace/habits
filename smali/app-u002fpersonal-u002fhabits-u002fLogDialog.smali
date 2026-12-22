.class final Lapp/personal/habits/LogDialog;
.super Ljava/lang/Object;
.source "LogDialog.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
  .registers 22
  .prologue
  .line 18
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v4
  .line 19
    move-object/from16 v0, p1
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v13
  .line 20
    if-nez v13, :L1
  :L0
  .line 94
    return-void
  :L1
  .line 21
    iget v4, v13, Lapp/personal/habits/Habit;->kind:I
    const/4 v5, 2
    if-ne v4, v5, :L10
    const/4 v4, 1
    move v10, v4
  :L2
  .line 22
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v14
  .line 23
    const/high16 v4, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual { v14, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 25
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v10, :L11
    const-string v4, "Minutes on "
  :L3
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
    move-object/from16 v0, p2
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
  .line 26
    iget v4, v13, Lapp/personal/habits/Habit;->kind:I
    const/4 v6, 1
    if-ne v4, v6, :L12
    iget-object v4, v13, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L12
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, " ("
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v6, v13, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, ")"
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L4
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16720
    const v6, -0x342c18
    const/4 v7, 0
  .line 25
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 27
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 28
    new-instance v15, Landroid/widget/EditText;
    move-object/from16 v0, p0
    invoke-direct { v15, v0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 29
    const/16 v4, 8194
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setInputType(I)V
  .line 30
    const/high16 v4, 16864
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setTextSize(F)V
  .line 31
    const/16 v4, 17
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setGravity(I)V
  .line 32
    const v4, -0xb0906
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setTextColor(I)V
  .line 33
    move-object/from16 v0, p2
    invoke-virtual { v13, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
  .line 34
    const-wide/16 v6, 0
    cmpl-double v6, v4, v6
    if-lez v6, :L13
    if-eqz v10, :L5
    invoke-static { v4, v5 }, Ljava/lang/Math;->round(D)J
    move-result-wide v4
    long-to-double v4, v4
  :L5
    invoke-static { v4, v5 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v4
  :L6
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 35
    const/4 v4, 1
    invoke-virtual { v15, v4 }, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V
  .line 36
    invoke-virtual { v14, v15 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 38
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v16
  .line 39
    const/16 v4, 17
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 40
    if-eqz v10, :L14
    const/4 v4, 4
    new-array v4, v4, [D
    fill-array-data v4, :L19
    move-object v11, v4
  :L7
  .line 41
    array-length v0, v11
    move/from16 v17, v0
    const/4 v4, 0
    move v12, v4
  :L8
    move/from16 v0, v17
    if-ge v12, v0, :L16
    aget-wide v6, v11, v12
  .line 42
    move-object/from16 v0, p0
    iget-object v5, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "+"
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    if-eqz v10, :L15
    invoke-static { v6, v7 }, Lapp/personal/habits/Habit;->minutes(D)Ljava/lang/String;
    move-result-object v4
  :L9
    invoke-virtual { v8, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v8, 0
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v5, v4, v8, v9 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v18
  .line 43
    new-instance v4, Lapp/personal/habits/LogDialog$1;
    invoke-direct { v4, v15, v6, v7 }, Lapp/personal/habits/LogDialog$1;-><init>(Landroid/widget/EditText;D)V
    move-object/from16 v0, v18
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 54
    const/4 v4, -2
    const/4 v5, -2
    const/high16 v6, 16448
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 16448
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v16
    move-object/from16 v1, v18
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    add-int/lit8 v4, v12, 1
    move v12, v4
    goto :L8
  :L10
  .line 21
    const/4 v4, 0
    move v10, v4
    goto/16 :L2
  :L11
  .line 25
    const-string v4, "Total for "
    goto/16 :L3
  :L12
  .line 26
    const-string v4, ""
    goto/16 :L4
  :L13
  .line 34
    const-string v4, ""
    goto/16 :L6
  :L14
  .line 40
    const/4 v4, 4
    new-array v4, v4, [D
    const/4 v5, 0
    iget-wide v6, v13, Lapp/personal/habits/Habit;->step:D
    aput-wide v6, v4, v5
    const/4 v5, 1
    iget-wide v6, v13, Lapp/personal/habits/Habit;->step:D
    const-wide/high16 v8, 16384
    mul-double/2addr v6, v8
    aput-wide v6, v4, v5
    const/4 v5, 2
    iget-wide v6, v13, Lapp/personal/habits/Habit;->step:D
    const-wide/high16 v8, 16404
    mul-double/2addr v6, v8
    aput-wide v6, v4, v5
    const/4 v5, 3
    iget-wide v6, v13, Lapp/personal/habits/Habit;->step:D
    const-wide/high16 v8, 16420
    mul-double/2addr v6, v8
    aput-wide v6, v4, v5
    move-object v11, v4
    goto/16 :L7
  :L15
  .line 42
    invoke-static { v6, v7 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v4
    goto :L9
  :L16
  .line 56
    move-object/from16 v0, v16
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 57
    iget v4, v13, Lapp/personal/habits/Habit;->kind:I
    if-eqz v4, :L17
  .line 58
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Goal: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v13 }, Lapp/personal/habits/Habit;->goalText()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16704
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 59
    const/16 v5, 17
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 60
    const/4 v5, 0
    const/high16 v6, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 61
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L17
  .line 64
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    iget-object v5, v13, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 65
    invoke-virtual { v4, v5 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 66
    invoke-virtual { v4, v14 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    const-string v5, "Save"
    const/4 v6, 0
  .line 67
    invoke-virtual { v4, v5, v6 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    const-string v5, "Clear"
    const/4 v6, 0
  .line 68
    invoke-virtual { v4, v5, v6 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    const-string v5, "Cancel"
    const/4 v6, 0
  .line 69
    invoke-virtual { v4, v5, v6 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 70
    invoke-virtual { v4 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v9
  .line 71
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    if-eqz v4, :L18
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    const/4 v5, 4
    invoke-virtual { v4, v5 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L18
  .line 72
    invoke-virtual { v9 }, Landroid/app/AlertDialog;->show()V
  .line 73
    invoke-virtual { v15 }, Landroid/widget/EditText;->requestFocus()Z
  .line 74
    const/4 v4, -1
    invoke-virtual { v9, v4 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v10
    new-instance v4, Lapp/personal/habits/LogDialog$2;
    move-object v5, v15
    move-object/from16 v6, p0
    move-object/from16 v7, p1
    move-object/from16 v8, p2
    invoke-direct/range { v4 .. v9 }, Lapp/personal/habits/LogDialog$2;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;Landroid/app/AlertDialog;)V
    invoke-virtual { v10, v4 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 87
    const/4 v4, -3
    invoke-virtual { v9, v4 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v4
    new-instance v5, Lapp/personal/habits/LogDialog$3;
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-direct { v5, v0, v1, v2, v9 }, Lapp/personal/habits/LogDialog$3;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;Landroid/app/AlertDialog;)V
    invoke-virtual { v4, v5 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto/16 :L0
  .line 40
  :L19
  .array-data 8
    0t 0t 0t 0t 0t 0t 20t 64t
    0t 0t 0t 0t 0t 0t 36t 64t
    0t 0t 0t 0t 0t 0t 46t 64t
    0t 0t 0t 0t 0t 0t 62t 64t
  .end array-data
.end method
