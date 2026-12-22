.class final Lapp/personal/habits/IconPicker;
.super Ljava/lang/Object;
.source "IconPicker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/IconPicker$Picked;
  }
.end annotation

.field final static EMOJI:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 27
    const/16 v0, 24
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "\ud83d\udca7"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "\ud83e\uddd8"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "\ud83d\udcda"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "\ud83c\udfc3"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "\ud83d\udcaa"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "\ud83e\udd57"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "\ud83d\ude34"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "\ud83e\uddb7"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "\ud83d\udc8a"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "\ud83e\uddf9"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "\ud83d\udc08"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "\u270d\ufe0f"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "\ud83c\udfb8"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "\ud83d\udeb6"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "\u2600\ufe0f"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "\ud83d\ude4f"
    aput-object v2, v0, v1
    const/16 v1, 16
    const-string v2, "\ud83d\udcb0"
    aput-object v2, v0, v1
    const/16 v1, 17
    const-string v2, "\ud83e\uddf4"
    aput-object v2, v0, v1
    const/16 v1, 18
    const-string v2, "\ud83d\udead"
    aput-object v2, v0, v1
    const/16 v1, 19
    const-string v2, "\ud83c\udf7a"
    aput-object v2, v0, v1
    const/16 v1, 20
    const-string v2, "\ud83d\udcf5"
    aput-object v2, v0, v1
    const/16 v1, 21
    const-string v2, "\ud83c\udf6c"
    aput-object v2, v0, v1
    const/16 v1, 22
    const-string v2, "\u2615"
    aput-object v2, v0, v1
    const/16 v1, 23
    const-string v2, "\ud83c\udfae"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/IconPicker;->EMOJI:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
  .registers 15
  .prologue
  .line 35
  .line 36
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 37
    const/high16 v0, 16784
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16784
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/4 v4, 0
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 39
    new-instance v2, Landroid/widget/EditText;
    invoke-direct { v2, p0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 40
    const-string v0, "Search 5,000+ icons (water, cat, gym\u2026)"
    invoke-virtual { v2, v0 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 41
    const/4 v0, 1
    invoke-virtual { v2, v0 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 42
    const v0, -0xb0906
    invoke-virtual { v2, v0 }, Landroid/widget/EditText;->setTextColor(I)V
  .line 43
    const v0, -0x342c18
    invoke-virtual { v2, v0 }, Landroid/widget/EditText;->setHintTextColor(I)V
  .line 44
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 46
    new-instance v3, Landroid/widget/HorizontalScrollView;
    invoke-direct { v3, p0 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 47
    const/4 v0, 0
    invoke-virtual { v3, v0 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 48
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 49
    const/4 v0, 1
    new-array v5, v0, [Landroid/app/AlertDialog;
  .line 50
    sget-object v6, Lapp/personal/habits/IconPicker;->EMOJI:[Ljava/lang/String;
    array-length v7, v6
    const/4 v0, 0
  :L0
    if-ge v0, v7, :L1
    aget-object v8, v6, v0
  .line 51
    const/high16 v9, 16816
    const v10, -0xb0906
    const/4 v11, 0
    invoke-static { p0, v8, v9, v10, v11 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v9
  .line 52
    const/16 v10, 17
    invoke-virtual { v9, v10 }, Landroid/widget/TextView;->setGravity(I)V
  .line 53
    const/high16 v10, 16936
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/high16 v11, 16944
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v11
    invoke-static { v10, v11 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 54
    new-instance v10, Lapp/personal/habits/IconPicker$1;
    invoke-direct { v10, p2, v8, v5 }, Lapp/personal/habits/IconPicker$1;-><init>(Lapp/personal/habits/IconPicker$Picked;Ljava/lang/String;[Landroid/app/AlertDialog;)V
    invoke-static { v9, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 60
    invoke-virtual { v4, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 50
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 62
    invoke-virtual { v3, v4 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 63
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v4, "Emoji"
    invoke-static { p0, v0, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 64
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 65
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Icons"
    invoke-static { p0, v0, v3 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 67
    new-instance v0, Ljava/util/ArrayList;
    const-string v3, ""
    invoke-static { p0, v3 }, Lapp/personal/habits/Ico;->search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    move-result-object v3
    invoke-direct { v0, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 68
    new-instance v3, Landroid/widget/GridView;
    invoke-direct { v3, p0 }, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V
  .line 69
    const/4 v4, 6
    invoke-virtual { v3, v4 }, Landroid/widget/GridView;->setNumColumns(I)V
  .line 70
    const/high16 v4, 16512
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/widget/GridView;->setVerticalSpacing(I)V
  .line 71
    const/4 v4, 2
    invoke-virtual { v3, v4 }, Landroid/widget/GridView;->setStretchMode(I)V
  .line 72
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;
    const/4 v6, 0
    invoke-direct { v4, v6 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { v3, v4 }, Landroid/widget/GridView;->setSelector(Landroid/graphics/drawable/Drawable;)V
  .line 73
    new-instance v4, Lapp/personal/habits/IconPicker$2;
    invoke-direct { v4, v0, p0, p1 }, Lapp/personal/habits/IconPicker$2;-><init>(Ljava/util/List;Landroid/content/Context;I)V
  .line 87
    invoke-virtual { v3, v4 }, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V
  .line 88
    new-instance v6, Lapp/personal/habits/IconPicker$3;
    invoke-direct { v6, p2, v0, v5 }, Lapp/personal/habits/IconPicker$3;-><init>(Lapp/personal/habits/IconPicker$Picked;Ljava/util/List;[Landroid/app/AlertDialog;)V
    invoke-virtual { v3, v6 }, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 94
    const/4 v6, -1
    const/high16 v7, 17317
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
  .line 95
    invoke-virtual { v1, v3, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 96
    new-instance v6, Lapp/personal/habits/IconPicker$4;
    invoke-direct { v6, v0, p0, v4, v3 }, Lapp/personal/habits/IconPicker$4;-><init>(Ljava/util/List;Landroid/content/Context;Landroid/widget/BaseAdapter;Landroid/widget/GridView;)V
    invoke-virtual { v2, v6 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 107
    const/4 v0, 0
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    const-string v3, "Choose an icon"
    invoke-virtual { v2, v3 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Cancel"
    const/4 v3, 0
  .line 108
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "None"
    new-instance v3, Lapp/personal/habits/IconPicker$5;
    invoke-direct { v3, p2 }, Lapp/personal/habits/IconPicker$5;-><init>(Lapp/personal/habits/IconPicker$Picked;)V
  .line 109
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 112
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v1
    aput-object v1, v5, v0
  .line 113
    const/4 v0, 0
    aget-object v0, v5, v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 114
    return-void
.end method
