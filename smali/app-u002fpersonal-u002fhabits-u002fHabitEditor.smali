.class final Lapp/personal/habits/HabitEditor;
.super Ljava/lang/Object;
.source "HabitEditor.java"

.field private final static NAG:[I

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 25
    const/4 v0, 6
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/HabitEditor;->NAG:[I
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    5t 0t 0t 0t
    10t 0t 0t 0t
    15t 0t 0t 0t
    30t 0t 0t 0t
    60t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()[I
  .registers 1
  .prologue
  .line 24
    sget-object v0, Lapp/personal/habits/HabitEditor;->NAG:[I
    return-object v0
.end method

.method static synthetic access$100(Landroid/widget/EditText;D)D
  .registers 6
  .prologue
  .line 24
    invoke-static { p0, p1, p2 }, Lapp/personal/habits/HabitEditor;->parse(Landroid/widget/EditText;D)D
    move-result-wide v0
    return-wide v0
.end method

.method private static chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
  .registers 11
  .prologue
    const/4 v0, -2
    const/4 v2, 0
  .line 39
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v1, p2, v2, v3 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v6
  .line 40
    if-eqz p3, :L1
    move v4, v2
  :L0
    move v1, v0
    move v3, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    return-object v6
  :L1
  .line 40
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    goto :L0
.end method

.method private static parse(Landroid/widget/EditText;D)D
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 8
  :L0
  .prologue
  .line 31
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
  :L1
    move-result-wide v0
  .line 32
    const-wide/16 v2, 0
    cmpl-double v2, v0, v2
    if-lez v2, :L2
    move-wide p1, v0
  :L2
  .line 34
    return-wide p1
  :L3
  .line 33
    move-exception v0
    goto :L2
.end method

.method private static scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
  .registers 4
  .prologue
  .line 45
    new-instance v0, Landroid/widget/HorizontalScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 46
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 47
    invoke-virtual { v0, p1 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 48
    return-object v0
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
  .registers 106
  .prologue
  .line 52
    move-object/from16 v0, p0
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    move-object/from16 v86, v0
  .line 53
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v8
  .line 54
    if-nez p1, :L2
    const/4 v4, 0
    move-object/from16 v85, v4
  :L0
  .line 55
    if-eqz p1, :L3
    if-nez v85, :L3
  :L1
  .line 642
    return-void
  :L2
  .line 54
    move-object/from16 v0, p1
    invoke-virtual { v8, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v4
    move-object/from16 v85, v4
    goto :L0
  :L3
  .line 56
    iget-object v0, v8, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    move-object/from16 v61, v0
  .line 58
    const/4 v4, 1
    new-array v6, v4, [Ljava/lang/String;
    const/4 v5, 0
    if-nez v85, :L31
    const-string v4, ""
  :L4
    aput-object v4, v6, v5
  .line 59
    const/4 v4, 1
    new-array v7, v4, [Ljava/lang/String;
    const/4 v5, 0
    if-nez v85, :L32
    const-string v4, ""
  :L5
    aput-object v4, v7, v5
  .line 60
    const/4 v4, 1
    new-array v5, v4, [I
    const/4 v9, 0
    if-nez v85, :L33
    sget-object v4, Lapp/personal/habits/Store;->PALETTE:[I
    iget-object v8, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v8 }, Ljava/util/ArrayList;->size()I
    move-result v8
    sget-object v10, Lapp/personal/habits/Store;->PALETTE:[I
    array-length v10, v10
    rem-int/2addr v8, v10
    aget v4, v4, v8
  :L6
    aput v4, v5, v9
  .line 61
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v87, v0
    const/4 v8, 0
    if-eqz v85, :L34
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v4, :L34
    const/4 v4, 1
  :L7
    aput-boolean v4, v87, v8
  .line 62
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v78, v0
    const/4 v8, 0
    if-nez v85, :L35
    const/4 v4, 0
  :L8
    aput v4, v78, v8
  .line 63
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v54, v0
    const/4 v8, 0
    if-nez v85, :L36
    const/4 v4, 0
  :L9
    aput v4, v54, v8
  .line 64
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v60, v0
    const/4 v8, 0
    if-nez v85, :L37
    const/16 v4, 127
  :L10
    aput v4, v60, v8
  .line 65
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v89, v0
    const/4 v8, 0
    if-nez v85, :L38
    const/4 v4, 3
  :L11
    aput v4, v89, v8
  .line 66
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v90, v0
    const/4 v8, 0
    if-nez v85, :L39
    const/4 v4, 1
  :L12
    aput v4, v90, v8
  .line 67
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v88, v0
    const/4 v8, 0
    if-nez v85, :L40
    const/4 v4, 0
  :L13
    aput v4, v88, v8
  .line 68
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v64, v0
    const/4 v8, 0
    if-nez v85, :L41
    const/4 v4, 0
  :L14
    aput v4, v64, v8
  .line 69
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v71, v0
    const/4 v8, 0
    if-nez v85, :L42
    const/4 v4, 0
  :L15
    aput v4, v71, v8
  .line 70
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v49, v0
    const/4 v8, 0
    if-eqz v85, :L43
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->sched:I
    const/4 v9, 3
    if-ne v4, v9, :L43
    const/4 v4, 1
  :L16
    aput-boolean v4, v49, v8
  .line 71
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v20, v0
    const/4 v8, 0
    if-eqz v85, :L44
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v4, :L44
    const/4 v4, 1
  :L17
    aput-boolean v4, v20, v8
  .line 72
    const/4 v4, 1
    new-array v0, v4, [Ljava/lang/String;
    move-object/from16 v25, v0
    const/4 v8, 0
    if-eqz v85, :L18
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    const-string v9, "gratitude"
    invoke-virtual { v4, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L18
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    const-string v9, "evening"
    invoke-virtual { v4, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L45
  :L18
    const-string v4, "reflect"
  :L19
    aput-object v4, v25, v8
  .line 73
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v92, v0
    const/4 v8, 0
    if-nez v85, :L46
    const/4 v4, 3
  :L20
    aput v4, v92, v8
  .line 74
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v35, v0
    const/4 v8, 0
    if-eqz v85, :L47
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->gentle:Z
    if-eqz v4, :L47
    const/4 v4, 1
  :L21
    aput-boolean v4, v35, v8
  .line 75
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v37, v0
    const/4 v8, 0
    if-eqz v85, :L48
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->essential:Z
    if-eqz v4, :L48
    const/4 v4, 1
  :L22
    aput-boolean v4, v37, v8
  .line 76
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v39, v0
    const/4 v8, 0
    if-eqz v85, :L49
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->drill:Z
    if-eqz v4, :L49
    const/4 v4, 1
  :L23
    aput-boolean v4, v39, v8
  .line 77
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v72, v0
    const/4 v8, 0
    if-nez v85, :L50
    const/4 v4, 0
  :L24
    aput v4, v72, v8
  .line 78
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v29, v0
    const/4 v8, 0
    if-eqz v85, :L51
    move-object/from16 v0, v85
    iget-boolean v4, v0, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v4, :L51
    const/4 v4, 1
  :L25
    aput-boolean v4, v29, v8
  .line 79
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v32, v0
    const/4 v8, 0
    if-nez v85, :L52
    const/4 v4, 0
  :L26
    aput v4, v32, v8
  .line 80
    new-instance v67, Ljava/util/ArrayList;
    if-nez v85, :L53
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  :L27
    move-object/from16 v0, v67
    invoke-direct { v0, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 82
    new-instance v91, Landroid/widget/ScrollView;
    move-object/from16 v0, v91
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 83
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v77
  .line 84
    const/high16 v4, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v8, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v9, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/high16 v10, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    move-object/from16 v0, v77
    invoke-virtual { v0, v4, v8, v9, v10 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 85
    move-object/from16 v0, v91
    move-object/from16 v1, v77
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 88
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 89
    new-instance v9, Lapp/personal/habits/Ring$RingView;
    move-object/from16 v0, p0
    invoke-direct { v9, v0 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 90
    const/high16 v8, 16976
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v10, 16976
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    invoke-static { v8, v10 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v8
    invoke-virtual { v4, v9, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 91
    new-instance v8, Landroid/widget/EditText;
    move-object/from16 v0, p0
    invoke-direct { v8, v0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 92
    const-string v10, "Name, e.g. Drink water"
    invoke-virtual { v8, v10 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 93
    const/4 v10, 1
    invoke-virtual { v8, v10 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 94
    const/16 v10, 16385
    invoke-virtual { v8, v10 }, Landroid/widget/EditText;->setInputType(I)V
  .line 95
    if-eqz v85, :L28
    move-object/from16 v0, v85
    iget-object v10, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v8, v10 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L28
  .line 96
    const/high16 v10, 16256
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
  .line 97
    const/high16 v11, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v11
    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 98
    invoke-virtual { v4, v8, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 99
    move-object/from16 v0, v77
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 100
    const-string v4, "Tap the circle to pick an icon"
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 101
    const/4 v10, 0
    const/high16 v11, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v11
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v4, v10, v11, v12, v13 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 102
    move-object/from16 v0, v77
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 103
    new-instance v4, Lapp/personal/habits/HabitEditor$1;
    invoke-direct/range { v4 .. v9 }, Lapp/personal/habits/HabitEditor$1;-><init>([I[Ljava/lang/String;[Ljava/lang/String;Landroid/widget/EditText;Lapp/personal/habits/Ring$RingView;)V
  .line 113
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 114
    new-instance v10, Lapp/personal/habits/HabitEditor$2;
    move-object/from16 v11, p0
    move-object v12, v5
    move-object v13, v6
    move-object v14, v7
    move-object v15, v4
    invoke-direct/range { v10 .. v15 }, Lapp/personal/habits/HabitEditor$2;-><init>(Lapp/personal/habits/MainActivity;[I[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static { v9, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 125
    new-instance v9, Lapp/personal/habits/HabitEditor$3;
    invoke-direct { v9, v4 }, Lapp/personal/habits/HabitEditor$3;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { v8, v9 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 132
    const-string v9, "Color"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v9
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 133
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v10
  .line 134
    const/4 v9, 1
    new-array v13, v9, [Ljava/lang/Runnable;
  .line 135
    const/4 v15, 0
    new-instance v9, Lapp/personal/habits/HabitEditor$4;
    move-object/from16 v11, p0
    move-object v12, v5
    move-object v14, v4
    invoke-direct/range { v9 .. v14 }, Lapp/personal/habits/HabitEditor$4;-><init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;[I[Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    aput-object v9, v13, v15
  .line 153
    const/4 v9, 0
    aget-object v9, v13, v9
    invoke-interface { v9 }, Ljava/lang/Runnable;->run()V
  .line 154
    move-object/from16 v0, v77
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 157
    const-string v9, "Type"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v9
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 158
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 159
    const-string v10, "Build a habit"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v79
  .line 160
    const-string v10, "Avoid something"
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v15
  .line 161
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v9
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 162
    const-string v9, ""
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v16
  .line 163
    const/4 v9, 0
    const/high16 v10, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v16
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 164
    move-object/from16 v0, v77
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 167
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v17
  .line 168
    const/4 v9, 0
    const/high16 v10, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v17
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 169
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 170
    const-string v10, "Allowed per day"
    const/high16 v11, 16752
    const v12, -0xb0906
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 171
    const-string v10, "0 = none. e.g. 2 for \u201cmax 2 coffees\u201d"
    const/high16 v11, 16704
    const v12, -0x342c18
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 172
    const/high16 v10, 16256
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    move-object/from16 v0, v17
    invoke-virtual { v0, v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 173
    const/4 v9, 0
    aget v11, v88, v9
    const/4 v12, 0
    const/16 v13, 20
    new-instance v14, Lapp/personal/habits/HabitEditor$5;
    move-object/from16 v0, v88
    invoke-direct { v14, v0 }, Lapp/personal/habits/HabitEditor$5;-><init>([I)V
    move-object/from16 v9, p0
    move-object/from16 v10, v86
    invoke-static/range { v9 .. v14 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v9
    move-object/from16 v0, v17
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 176
    move-object/from16 v0, v77
    move-object/from16 v1, v17
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 179
    const-string v9, "Track"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v18
  .line 180
    move-object/from16 v0, v77
    move-object/from16 v1, v18
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 181
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 182
    const-string v10, "Check-ins"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v21
  .line 183
    const-string v10, "Amount"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v41
  .line 184
    const-string v10, "Time"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v42
  .line 185
    const-string v10, "Journal"
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v22
  .line 186
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v19
  .line 187
    move-object/from16 v0, v77
    move-object/from16 v1, v19
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 190
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v23
  .line 191
    const/4 v9, 0
    const/high16 v10, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v23
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 192
    const-string v9, "Prompts"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v9
    move-object/from16 v0, v23
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 193
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v11
  .line 194
    sget-object v9, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v9, v9
    new-array v0, v9, [Landroid/widget/TextView;
    move-object/from16 v24, v0
  .line 195
    const/4 v9, 0
  :L29
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v10, v10
    if-ge v9, v10, :L55
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    aget-object v10, v10, v9
    iget-object v12, v10, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v10, v10
    add-int/lit8 v10, v10, -1
    if-ne v9, v10, :L54
    const/4 v10, 1
  :L30
    move-object/from16 v0, p0
    invoke-static { v0, v11, v12, v10 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v10
    aput-object v10, v24, v9
    add-int/lit8 v9, v9, 1
    goto :L29
  :L31
  .line 58
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    goto/16 :L4
  :L32
  .line 59
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    goto/16 :L5
  :L33
  .line 60
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->color:I
    goto/16 :L6
  :L34
  .line 61
    const/4 v4, 0
    goto/16 :L7
  :L35
  .line 62
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->kind:I
    goto/16 :L8
  :L36
  .line 63
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->sched:I
    goto/16 :L9
  :L37
  .line 64
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->dayMask:I
    goto/16 :L10
  :L38
  .line 65
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->perWeek:I
    goto/16 :L11
  :L39
  .line 66
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->perDay:I
    goto/16 :L12
  :L40
  .line 67
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->limit:I
    goto/16 :L13
  :L41
  .line 68
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->tod:I
    goto/16 :L14
  :L42
  .line 69
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->nag:I
    goto/16 :L15
  :L43
  .line 70
    const/4 v4, 0
    goto/16 :L16
  :L44
  .line 71
    const/4 v4, 0
    goto/16 :L17
  :L45
  .line 72
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    goto/16 :L19
  :L46
  .line 73
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->lines:I
    goto/16 :L20
  :L47
  .line 74
    const/4 v4, 0
    goto/16 :L21
  :L48
  .line 75
    const/4 v4, 0
    goto/16 :L22
  :L49
  .line 76
    const/4 v4, 0
    goto/16 :L23
  :L50
  .line 77
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->dice:I
    goto/16 :L24
  :L51
  .line 78
    const/4 v4, 0
    goto/16 :L25
  :L52
  .line 79
    move-object/from16 v0, v85
    iget v4, v0, Lapp/personal/habits/Habit;->pattern:I
    goto/16 :L26
  :L53
  .line 80
    move-object/from16 v0, v85
    iget-object v4, v0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    goto/16 :L27
  :L54
  .line 195
    const/4 v10, 0
    goto/16 :L30
  :L55
  .line 196
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v9
    move-object/from16 v0, v23
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 197
    const-string v9, ""
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v26
  .line 198
    const/4 v9, 0
    const/high16 v10, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v26
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 199
    move-object/from16 v0, v23
    move-object/from16 v1, v26
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 200
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 201
    const/4 v10, 0
    const/high16 v11, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v11
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v9, v10, v11, v12, v13 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 202
    const-string v10, "Lines to fill"
    const/high16 v11, 16752
    const v12, -0xb0906
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
    const/high16 v11, 16256
    invoke-static { v11 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v11
    invoke-virtual { v9, v10, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 203
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v10
  .line 204
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 205
    move-object/from16 v0, v23
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 206
    move-object/from16 v0, v77
    move-object/from16 v1, v23
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 207
    new-instance v93, Lapp/personal/habits/HabitEditor$6;
    move-object/from16 v0, v93
    move-object/from16 v1, p0
    move-object/from16 v2, v86
    move-object/from16 v3, v92
    invoke-direct { v0, v10, v1, v2, v3 }, Lapp/personal/habits/HabitEditor$6;-><init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;[I)V
  .line 215
    invoke-interface/range { v93 .. v93 }, Ljava/lang/Runnable;->run()V
  .line 218
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v27
  .line 219
    const/4 v9, 0
    const/high16 v10, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v27
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 220
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 221
    const-string v10, ""
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v28
  .line 222
    move-object/from16 v0, v27
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 223
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v11
  .line 224
    const/4 v9, 0
    const/high16 v10, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v11, v9, v10, v12, v13 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 225
    sget-object v9, Lapp/personal/habits/Breathe;->NAMES:[Ljava/lang/String;
    array-length v9, v9
    new-array v0, v9, [Landroid/widget/TextView;
    move-object/from16 v33, v0
  .line 226
    const/4 v9, 0
  :L56
    move-object/from16 v0, v33
    array-length v10, v0
    if-ge v9, v10, :L59
    sget-object v10, Lapp/personal/habits/Breathe;->NAMES:[Ljava/lang/String;
    aget-object v12, v10, v9
    move-object/from16 v0, v33
    array-length v10, v0
    add-int/lit8 v10, v10, -1
    if-ne v9, v10, :L58
    const/4 v10, 1
  :L57
    move-object/from16 v0, p0
    invoke-static { v0, v11, v12, v10 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v10
    aput-object v10, v33, v9
    add-int/lit8 v9, v9, 1
    goto :L56
  :L58
    const/4 v10, 0
    goto :L57
  :L59
  .line 227
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v30
  .line 228
    move-object/from16 v0, v27
    move-object/from16 v1, v30
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 229
    const-string v9, ""
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v31
  .line 230
    const/4 v9, 0
    const/high16 v10, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v31
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 231
    move-object/from16 v0, v27
    move-object/from16 v1, v31
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 232
    move-object/from16 v0, v77
    move-object/from16 v1, v27
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 235
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v59
  .line 236
    const/4 v9, 0
    const/high16 v10, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v59
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 237
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 238
    const-string v10, "Times a day"
    const/high16 v11, 16752
    const v12, -0xb0906
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 239
    const-string v10, "e.g. 2 for morning and night"
    const/high16 v11, 16704
    const v12, -0x342c18
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 240
    const/high16 v10, 16256
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    move-object/from16 v0, v59
    invoke-virtual { v0, v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 241
    const/4 v9, 0
    aget v11, v90, v9
    const/4 v12, 1
    const/16 v13, 99
    new-instance v14, Lapp/personal/habits/HabitEditor$7;
    move-object/from16 v0, v90
    invoke-direct { v14, v0 }, Lapp/personal/habits/HabitEditor$7;-><init>([I)V
    move-object/from16 v9, p0
    move-object/from16 v10, v86
    invoke-static/range { v9 .. v14 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v9
    move-object/from16 v0, v59
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 244
    move-object/from16 v0, v77
    move-object/from16 v1, v59
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 247
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v43
  .line 248
    const/4 v9, 0
    const/high16 v10, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v43
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 249
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v10
  .line 250
    const-string v9, "Goal"
    const/high16 v11, 16752
    const v12, -0xb0906
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v9
  .line 251
    const/high16 v11, 16256
    invoke-static { v11 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v11
    invoke-virtual { v10, v9, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 252
    new-instance v47, Landroid/widget/EditText;
    move-object/from16 v0, v47
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 253
    const/16 v9, 8194
    move-object/from16 v0, v47
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setInputType(I)V
  .line 254
    const/16 v9, 17
    move-object/from16 v0, v47
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setGravity(I)V
  .line 255
    const/high16 v9, 17076
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v11, -2
    invoke-static { v9, v11 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v9
    move-object/from16 v0, v47
    invoke-virtual { v10, v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 256
    new-instance v44, Landroid/widget/EditText;
    move-object/from16 v0, v44
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 257
    const-string v9, "unit"
    move-object/from16 v0, v44
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 258
    const/4 v9, 1
    move-object/from16 v0, v44
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 259
    if-eqz v85, :L65
    move-object/from16 v0, v85
    iget-object v9, v0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  :L60
    move-object/from16 v0, v44
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 260
    const/high16 v9, 17116
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v11, -2
    invoke-static { v9, v11 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v9
    move-object/from16 v0, v44
    invoke-virtual { v10, v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 261
    const-string v9, "minutes"
    const/high16 v11, 16752
    const v12, -0x342c18
    const/4 v13, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v45
  .line 262
    const/high16 v9, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v11, 0
    const/4 v12, 0
    const/4 v13, 0
    move-object/from16 v0, v45
    invoke-virtual { v0, v9, v11, v12, v13 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 263
    move-object/from16 v0, v45
    invoke-virtual { v10, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 264
    move-object/from16 v0, v43
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 265
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v46
  .line 266
    const-string v9, "Each tap adds"
    const/high16 v10, 16752
    const v11, -0xb0906
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v9
    const/high16 v10, 16256
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    move-object/from16 v0, v46
    invoke-virtual { v0, v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 267
    new-instance v100, Landroid/widget/EditText;
    move-object/from16 v0, v100
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 268
    const/16 v9, 8194
    move-object/from16 v0, v100
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setInputType(I)V
  .line 269
    const/16 v9, 17
    move-object/from16 v0, v100
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setGravity(I)V
  .line 270
    if-eqz v85, :L66
    move-object/from16 v0, v85
    iget-wide v10, v0, Lapp/personal/habits/Habit;->step:D
  :L61
    invoke-static { v10, v11 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v9
    move-object/from16 v0, v100
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 271
    const/high16 v9, 17076
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v10, -2
    invoke-static { v9, v10 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v9
    move-object/from16 v0, v46
    move-object/from16 v1, v100
    invoke-virtual { v0, v1, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 272
    move-object/from16 v0, v43
    move-object/from16 v1, v46
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 273
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 274
    const/4 v10, 0
    const/high16 v11, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v11
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v9, v10, v11, v12, v13 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 275
    const-string v10, "Per day"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v48
  .line 276
    const-string v10, "Per week"
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v50
  .line 277
    move-object/from16 v0, v43
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 278
    move-object/from16 v0, v77
    move-object/from16 v1, v43
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 279
    if-eqz v85, :L67
    move-object/from16 v0, v85
    iget v9, v0, Lapp/personal/habits/Habit;->kind:I
    if-eqz v9, :L67
    move-object/from16 v0, v85
    iget-wide v10, v0, Lapp/personal/habits/Habit;->goal:D
  :L62
  .line 280
    const-wide/16 v12, 0
    cmpl-double v9, v10, v12
    if-lez v9, :L68
    invoke-static { v10, v11 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v9
  :L63
    move-object/from16 v0, v47
    invoke-virtual { v0, v9 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 283
    const-string v9, "Which days"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v51
  .line 284
    move-object/from16 v0, v77
    move-object/from16 v1, v51
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 285
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 286
    const-string v10, "Every day"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v55
  .line 287
    const-string v10, "Some days"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v56
  .line 288
    const-string v10, "\u00d7 a week"
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v53
  .line 289
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v52
  .line 290
    move-object/from16 v0, v77
    move-object/from16 v1, v52
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 291
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v57
  .line 292
    const/4 v9, 0
    const/high16 v10, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v57
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 293
    const/4 v9, 7
    new-array v0, v9, [Landroid/widget/TextView;
    move-object/from16 v62, v0
  .line 294
    const/4 v9, 0
  :L64
    const/4 v10, 7
    if-ge v9, v10, :L69
  .line 295
    int-to-long v10, v9
    move-object/from16 v0, v61
    invoke-virtual { v0, v10, v11 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v10
    invoke-static { v10 }, Lapp/personal/habits/Habit;->dayName(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v10
    invoke-static { v10 }, Lapp/personal/habits/U;->short2(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const/high16 v11, 16720
    const v12, -0xb0906
    const/4 v13, 1
    move-object/from16 v0, p0
    invoke-static { v0, v10, v11, v12, v13 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
  .line 296
    const/16 v11, 17
    invoke-virtual { v10, v11 }, Landroid/widget/TextView;->setGravity(I)V
  .line 297
    aput-object v10, v62, v9
  .line 298
    const/4 v11, 0
    const/high16 v12, 16920
    move-object/from16 v0, p0
    invoke-static { v0, v12 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v12
    invoke-static { v11, v12 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v11
  .line 299
    const/high16 v12, 16256
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 300
    const/high16 v12, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v12 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v12
    const/4 v13, 0
    const/high16 v14, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v14 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v14
    const/16 v34, 0
    move/from16 v0, v34
    invoke-virtual { v11, v12, v13, v14, v0 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 301
    move-object/from16 v0, v57
    invoke-virtual { v0, v10, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 294
    add-int/lit8 v9, v9, 1
    goto :L64
  :L65
  .line 259
    const-string v9, ""
    goto/16 :L60
  :L66
  .line 270
    const-wide/high16 v10, 16368
    goto/16 :L61
  :L67
  .line 279
    const-wide/16 v10, 0
    goto/16 :L62
  :L68
  .line 280
    const-string v9, ""
    goto/16 :L63
  :L69
  .line 303
    move-object/from16 v0, v77
    move-object/from16 v1, v57
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 304
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v58
  .line 305
    const/4 v9, 0
    const/high16 v10, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v58
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 306
    const-string v9, "Days a week"
    const/high16 v10, 16752
    const v11, -0xb0906
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v9
    const/high16 v10, 16256
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v10
    move-object/from16 v0, v58
    invoke-virtual { v0, v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 307
    const/4 v9, 0
    aget v11, v89, v9
    const/4 v12, 1
    const/4 v13, 6
    new-instance v14, Lapp/personal/habits/HabitEditor$8;
    move-object/from16 v0, v89
    invoke-direct { v14, v0 }, Lapp/personal/habits/HabitEditor$8;-><init>([I)V
    move-object/from16 v9, p0
    move-object/from16 v10, v86
    invoke-static/range { v9 .. v14 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v9
    move-object/from16 v0, v58
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 310
    move-object/from16 v0, v77
    move-object/from16 v1, v58
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 313
    const-string v9, "Time of day"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v9
  .line 314
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 315
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v11
  .line 316
    const/4 v9, 4
    new-array v0, v9, [Landroid/widget/TextView;
    move-object/from16 v63, v0
  .line 317
    const/4 v9, 4
    new-array v12, v9, [I
    fill-array-data v12, :L96
  .line 318
    const/4 v9, 0
    move v10, v9
  :L70
    const/4 v9, 4
    if-ge v10, v9, :L73
    aget v13, v12, v10
    aget v9, v12, v10
    invoke-static { v9 }, Lapp/personal/habits/Habit;->todName(I)Ljava/lang/String;
    move-result-object v14
    const/4 v9, 3
    if-ne v10, v9, :L72
    const/4 v9, 1
  :L71
    move-object/from16 v0, p0
    invoke-static { v0, v11, v14, v9 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v9
    aput-object v9, v63, v13
    add-int/lit8 v9, v10, 1
    move v10, v9
    goto :L70
  :L72
    const/4 v9, 0
    goto :L71
  :L73
  .line 319
    move-object/from16 v0, p0
    invoke-static { v0, v11 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v9
  .line 320
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 323
    const-string v9, "Be kind to yourself"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v9
  .line 324
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 325
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 326
    const-string v10, "Gentle streak"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v34
  .line 327
    const-string v10, "Essential on low days"
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v36
  .line 328
    const-string v10, "Pause on drill days"
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v38
  .line 329
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v9
  .line 330
    move-object/from16 v0, v77
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 331
    const-string v9, ""
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v40
  .line 332
    const/4 v9, 0
    const/high16 v10, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v40
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 333
    move-object/from16 v0, v77
    move-object/from16 v1, v40
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 336
    const-string v9, "Reminders"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v65
  .line 337
    move-object/from16 v0, v77
    move-object/from16 v1, v65
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 338
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v66
  .line 339
    move-object/from16 v0, v77
    move-object/from16 v1, v66
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 340
    const-string v9, "Keep reminding until it's done"
    const/high16 v10, 16720
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v68
  .line 341
    const/4 v9, 0
    const/high16 v10, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/high16 v12, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v12 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v12
    move-object/from16 v0, v68
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 342
    move-object/from16 v0, v77
    move-object/from16 v1, v68
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 343
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v12
  .line 344
    sget-object v9, Lapp/personal/habits/HabitEditor;->NAG:[I
    array-length v9, v9
    new-array v0, v9, [Landroid/widget/TextView;
    move-object/from16 v70, v0
  .line 345
    const/4 v9, 0
  :L74
    sget-object v10, Lapp/personal/habits/HabitEditor;->NAG:[I
    array-length v10, v10
    if-ge v9, v10, :L80
  .line 346
    sget-object v10, Lapp/personal/habits/HabitEditor;->NAG:[I
    aget v10, v10, v9
    if-nez v10, :L77
    const-string v10, "Off"
  :L75
    sget-object v11, Lapp/personal/habits/HabitEditor;->NAG:[I
    array-length v11, v11
    add-int/lit8 v11, v11, -1
    if-ne v9, v11, :L79
    const/4 v11, 1
  :L76
    move-object/from16 v0, p0
    invoke-static { v0, v12, v10, v11 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v10
    aput-object v10, v70, v9
  .line 345
    add-int/lit8 v9, v9, 1
    goto :L74
  :L77
  .line 346
    sget-object v10, Lapp/personal/habits/HabitEditor;->NAG:[I
    aget v10, v10, v9
    const/16 v11, 60
    if-ne v10, v11, :L78
    const-string v10, "Every hour"
    goto :L75
  :L78
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, "Every "
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    sget-object v11, Lapp/personal/habits/HabitEditor;->NAG:[I
    aget v11, v11, v9
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v10
    const-string v11, "m"
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    invoke-virtual { v10 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    goto :L75
  :L79
    const/4 v11, 0
    goto :L76
  :L80
  .line 347
    move-object/from16 v0, p0
    invoke-static { v0, v12 }, Lapp/personal/habits/HabitEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;)Landroid/widget/HorizontalScrollView;
    move-result-object v69
  .line 348
    move-object/from16 v0, v77
    move-object/from16 v1, v69
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 351
    const-string v9, "Dice roll"
    move-object/from16 v0, p0
    move-object/from16 v1, v86
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v75
  .line 352
    move-object/from16 v0, v77
    move-object/from16 v1, v75
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 353
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v76
  .line 354
    const-string v9, ""
    const/4 v10, 1
    move-object/from16 v0, p0
    move-object/from16 v1, v76
    invoke-static { v0, v1, v9, v10 }, Lapp/personal/habits/HabitEditor;->chipRow(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v73
  .line 355
    move-object/from16 v0, v77
    move-object/from16 v1, v76
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 356
    const-string v9, ""
    const/high16 v10, 16704
    const v11, -0x342c18
    const/4 v12, 0
    move-object/from16 v0, p0
    invoke-static { v0, v9, v10, v11, v12 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v74
  .line 357
    const/4 v9, 0
    const/high16 v10, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, v74
    invoke-virtual { v0, v9, v10, v11, v12 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 358
    move-object/from16 v0, v77
    move-object/from16 v1, v74
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 360
    new-instance v9, Lapp/personal/habits/HabitEditor$9;
    move-object/from16 v10, v87
    move-object/from16 v11, v78
    move-object/from16 v12, p0
    move-object/from16 v13, v86
    move-object/from16 v14, v79
    invoke-direct/range { v9 .. v76 }, Lapp/personal/habits/HabitEditor$9;-><init>([Z[ILapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;[Landroid/widget/TextView;[Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ZLandroid/widget/HorizontalScrollView;Landroid/widget/TextView;[I[Landroid/widget/TextView;Landroid/widget/TextView;[ZLandroid/widget/TextView;[ZLandroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;[ILjava/time/DayOfWeek;[Landroid/widget/TextView;[Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[Landroid/widget/TextView;[I[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .line 443
    new-instance v10, Lapp/personal/habits/HabitEditor$10;
    move-object/from16 v0, v87
    invoke-direct { v10, v0, v9 }, Lapp/personal/habits/HabitEditor$10;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v79
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 444
    new-instance v10, Lapp/personal/habits/HabitEditor$11;
    move-object/from16 v0, v87
    invoke-direct { v10, v0, v9 }, Lapp/personal/habits/HabitEditor$11;-><init>([ZLjava/lang/Runnable;)V
    invoke-static { v15, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 445
    new-instance v10, Lapp/personal/habits/HabitEditor$12;
    move-object/from16 v0, v78
    move-object/from16 v1, v20
    invoke-direct { v10, v0, v1, v9 }, Lapp/personal/habits/HabitEditor$12;-><init>([I[ZLjava/lang/Runnable;)V
    move-object/from16 v0, v21
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 446
    new-instance v10, Lapp/personal/habits/HabitEditor$13;
    move-object/from16 v0, v78
    move-object/from16 v1, v20
    invoke-direct { v10, v0, v1, v9 }, Lapp/personal/habits/HabitEditor$13;-><init>([I[ZLjava/lang/Runnable;)V
    move-object/from16 v0, v41
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 447
    new-instance v10, Lapp/personal/habits/HabitEditor$14;
    move-object/from16 v0, v78
    move-object/from16 v1, v20
    invoke-direct { v10, v0, v1, v9 }, Lapp/personal/habits/HabitEditor$14;-><init>([I[ZLjava/lang/Runnable;)V
    move-object/from16 v0, v42
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 448
    new-instance v74, Lapp/personal/habits/HabitEditor$15;
    move-object/from16 v75, v20
    move-object/from16 v76, v85
    move-object/from16 v77, v35
    move-object/from16 v79, v8
    move-object/from16 v80, v25
    move-object/from16 v81, v6
    move-object/from16 v82, v7
    move-object/from16 v83, v4
    move-object/from16 v84, v9
    invoke-direct/range { v74 .. v84 }, Lapp/personal/habits/HabitEditor$15;-><init>([ZLapp/personal/habits/Habit;[Z[ILandroid/widget/EditText;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    move-object/from16 v0, v22
    move-object/from16 v1, v74
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 461
    const/4 v10, 0
    move/from16 v18, v10
  :L81
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v10, v10
    move/from16 v0, v18
    if-ge v0, v10, :L82
  .line 462
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    aget-object v13, v10, v18
  .line 463
    aget-object v19, v24, v18
    new-instance v10, Lapp/personal/habits/HabitEditor$16;
    move-object/from16 v11, v25
    move-object v12, v8
    move-object/from16 v14, v92
    move-object/from16 v15, v93
    move-object/from16 v16, v4
    move-object/from16 v17, v9
    invoke-direct/range { v10 .. v17 }, Lapp/personal/habits/HabitEditor$16;-><init>([Ljava/lang/String;Landroid/widget/EditText;Lapp/personal/habits/Mind$Pack;[ILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    move-object/from16 v0, v19
    invoke-static { v0, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 461
    add-int/lit8 v10, v18, 1
    move/from16 v18, v10
    goto :L81
  :L82
  .line 477
    new-instance v4, Lapp/personal/habits/HabitEditor$17;
    move-object/from16 v0, v29
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$17;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v28
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 478
    const/4 v4, 0
  :L83
    move-object/from16 v0, v33
    array-length v10, v0
    if-ge v4, v10, :L84
  .line 480
    aget-object v10, v33, v4
    new-instance v11, Lapp/personal/habits/HabitEditor$18;
    move-object/from16 v0, v32
    invoke-direct { v11, v0, v4, v9 }, Lapp/personal/habits/HabitEditor$18;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v10, v11 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 478
    add-int/lit8 v4, v4, 1
    goto :L83
  :L84
  .line 482
    new-instance v4, Lapp/personal/habits/HabitEditor$19;
    move-object/from16 v0, v35
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$19;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v34
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 483
    new-instance v4, Lapp/personal/habits/HabitEditor$20;
    move-object/from16 v0, v37
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$20;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v36
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 484
    new-instance v4, Lapp/personal/habits/HabitEditor$21;
    move-object/from16 v0, v39
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$21;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v38
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 485
    new-instance v4, Lapp/personal/habits/HabitEditor$22;
    move-object/from16 v0, v72
    move-object/from16 v1, v67
    invoke-direct { v4, v0, v1, v9 }, Lapp/personal/habits/HabitEditor$22;-><init>([ILjava/util/ArrayList;Ljava/lang/Runnable;)V
    move-object/from16 v0, v73
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 491
    new-instance v4, Lapp/personal/habits/HabitEditor$23;
    move-object/from16 v0, v49
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$23;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v48
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 492
    new-instance v4, Lapp/personal/habits/HabitEditor$24;
    move-object/from16 v0, v49
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$24;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v50
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 493
    const/4 v4, 0
  :L85
    const/4 v10, 7
    if-ge v4, v10, :L86
  .line 494
    int-to-long v10, v4
    move-object/from16 v0, v61
    invoke-virtual { v0, v10, v11 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v10
    invoke-static { v10 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v10
  .line 495
    aget-object v11, v62, v4
    new-instance v12, Lapp/personal/habits/HabitEditor$25;
    move-object/from16 v0, v60
    invoke-direct { v12, v0, v10, v9 }, Lapp/personal/habits/HabitEditor$25;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v11, v12 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 493
    add-int/lit8 v4, v4, 1
    goto :L85
  :L86
  .line 497
    new-instance v4, Lapp/personal/habits/HabitEditor$26;
    move-object/from16 v0, v54
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$26;-><init>([ILjava/lang/Runnable;)V
    move-object/from16 v0, v55
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 498
    new-instance v4, Lapp/personal/habits/HabitEditor$27;
    move-object/from16 v0, v54
    move-object/from16 v1, v60
    invoke-direct { v4, v0, v1, v9 }, Lapp/personal/habits/HabitEditor$27;-><init>([I[ILjava/lang/Runnable;)V
    move-object/from16 v0, v56
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 505
    new-instance v4, Lapp/personal/habits/HabitEditor$28;
    move-object/from16 v0, v54
    invoke-direct { v4, v0, v9 }, Lapp/personal/habits/HabitEditor$28;-><init>([ILjava/lang/Runnable;)V
    move-object/from16 v0, v53
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 506
    const/4 v4, 0
  :L87
    const/4 v10, 4
    if-ge v4, v10, :L88
  .line 508
    aget-object v10, v63, v4
    new-instance v11, Lapp/personal/habits/HabitEditor$29;
    move-object/from16 v0, v64
    invoke-direct { v11, v0, v4, v9 }, Lapp/personal/habits/HabitEditor$29;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v10, v11 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 506
    add-int/lit8 v4, v4, 1
    goto :L87
  :L88
  .line 510
    const/4 v4, 0
  :L89
    sget-object v10, Lapp/personal/habits/HabitEditor;->NAG:[I
    array-length v10, v10
    if-ge v4, v10, :L90
  .line 511
    sget-object v10, Lapp/personal/habits/HabitEditor;->NAG:[I
    aget v10, v10, v4
  .line 512
    aget-object v11, v70, v4
    new-instance v12, Lapp/personal/habits/HabitEditor$30;
    move-object/from16 v0, v71
    invoke-direct { v12, v0, v10, v9 }, Lapp/personal/habits/HabitEditor$30;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v11, v12 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 510
    add-int/lit8 v4, v4, 1
    goto :L89
  :L90
  .line 515
    const/4 v4, 1
    new-array v14, v4, [Ljava/lang/Runnable;
  .line 516
    const/4 v4, 0
    new-instance v10, Lapp/personal/habits/HabitEditor$31;
    move-object/from16 v11, v66
    move-object/from16 v12, v67
    move-object/from16 v13, p0
    move-object v15, v9
    move-object/from16 v16, v86
    move-object/from16 v17, v64
    invoke-direct/range { v10 .. v17 }, Lapp/personal/habits/HabitEditor$31;-><init>(Landroid/widget/LinearLayout;Ljava/util/ArrayList;Lapp/personal/habits/MainActivity;[Ljava/lang/Runnable;Ljava/lang/Runnable;Lapp/personal/habits/U$Theme;[I)V
    aput-object v10, v14, v4
  .line 553
    const/4 v4, 0
    aget-object v4, v14, v4
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 554
    invoke-interface { v9 }, Ljava/lang/Runnable;->run()V
  .line 556
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v9
  .line 557
    if-nez v85, :L94
    const-string v4, "New habit"
  :L91
    invoke-virtual { v9, v4 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 558
    move-object/from16 v0, v91
    invoke-virtual { v4, v0 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v9
  .line 559
    if-nez v85, :L95
    const-string v4, "Add"
  :L92
    const/4 v10, 0
    invoke-virtual { v9, v4, v10 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    const-string v9, "Cancel"
    const/4 v10, 0
  .line 560
    invoke-virtual { v4, v9, v10 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 561
    invoke-virtual { v4 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v84
  .line 562
    if-nez v85, :L93
    invoke-virtual/range { v84 .. v84 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    if-eqz v4, :L93
  .line 563
    invoke-virtual/range { v84 .. v84 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    const/4 v9, 4
    invoke-virtual { v4, v9 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L93
  .line 564
    invoke-virtual/range { v84 .. v84 }, Landroid/app/AlertDialog;->show()V
  .line 565
    const/4 v4, -1
    move-object/from16 v0, v84
    invoke-virtual { v0, v4 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v4
    new-instance v73, Lapp/personal/habits/HabitEditor$32;
    move-object/from16 v74, v8
    move-object/from16 v75, p0
    move-object/from16 v76, v87
    move-object/from16 v77, v20
    move-object/from16 v79, v54
    move-object/from16 v80, v49
    move-object/from16 v81, v60
    move-object/from16 v82, v47
    move-object/from16 v83, v85
    move-object/from16 v85, v6
    move-object/from16 v86, v7
    move-object/from16 v87, v5
    move-object/from16 v91, v25
    move-object/from16 v93, v35
    move-object/from16 v94, v37
    move-object/from16 v95, v39
    move-object/from16 v96, v72
    move-object/from16 v97, v29
    move-object/from16 v98, v32
    move-object/from16 v99, v44
    move-object/from16 v101, v64
    move-object/from16 v102, v71
    move-object/from16 v103, v67
    invoke-direct/range { v73 .. v103 }, Lapp/personal/habits/HabitEditor$32;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;[Z[Z[I[I[Z[ILandroid/widget/EditText;Lapp/personal/habits/Habit;Landroid/app/AlertDialog;[Ljava/lang/String;[Ljava/lang/String;[I[I[I[I[Ljava/lang/String;[I[Z[Z[Z[I[Z[ILandroid/widget/EditText;Landroid/widget/EditText;[I[ILjava/util/ArrayList;)V
    move-object/from16 v0, v73
    invoke-virtual { v4, v0 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto/16 :L1
  :L94
  .line 557
    const-string v4, "Edit habit"
    goto :L91
  :L95
  .line 559
    const-string v4, "Save"
    goto :L92
  .line 317
  :L96
  .array-data 4
    0t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
.end method
