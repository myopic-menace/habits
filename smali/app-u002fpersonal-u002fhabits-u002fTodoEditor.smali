.class final Lapp/personal/habits/TodoEditor;
.super Ljava/lang/Object;
.source "TodoEditor.java"

.field private final static LABELS:[Ljava/lang/String;

.field private final static NAG:[I

.field private final static OPTS:[Lapp/personal/habits/Repeat;

.method static constructor <clinit>()V
  .registers 8
  .prologue
    const/4 v7, 3
    const/4 v6, 2
    const/4 v5, 1
    const/4 v4, 0
    const/4 v3, 6
  .line 28
    const/16 v0, 9
    new-array v0, v0, [Lapp/personal/habits/Repeat;
    sget-object v1, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    aput-object v1, v0, v4
    sget-object v1, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    aput-object v1, v0, v5
    sget-object v1, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    aput-object v1, v0, v6
    sget-object v1, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    aput-object v1, v0, v7
    const/4 v1, 4
    sget-object v2, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 5
    sget-object v2, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    sget-object v1, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    aput-object v1, v0, v3
    const/4 v1, 7
    sget-object v2, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/16 v1, 8
    sget-object v2, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
  .line 32
    const/16 v0, 9
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "Once"
    aput-object v1, v0, v4
    const-string v1, "Every few days"
    aput-object v1, v0, v5
    const-string v1, "Every few weeks"
    aput-object v1, v0, v6
    const-string v1, "Every few months"
    aput-object v1, v0, v7
    const/4 v1, 4
    const-string v2, "Every few years"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "On weekdays I pick"
    aput-object v2, v0, v1
    const-string v1, "On dates of the month"
    aput-object v1, v0, v3
    const/4 v1, 7
    const-string v2, "Start of each quarter"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "Start of each year"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/TodoEditor;->LABELS:[Ljava/lang/String;
  .line 36
    new-array v0, v3, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/TodoEditor;->NAG:[I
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
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
  .registers 3
  .prologue
  .line 27
    invoke-static { p0, p1 }, Lapp/personal/habits/TodoEditor;->unit(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$100()[Lapp/personal/habits/Repeat;
  .registers 1
  .prologue
  .line 27
    sget-object v0, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
    return-object v0
.end method

.method static synthetic access$200(Lapp/personal/habits/MainActivity;Landroid/widget/TextView;ZF)V
  .registers 4
  .prologue
  .line 27
    invoke-static { p0, p1, p2, p3 }, Lapp/personal/habits/TodoEditor;->styleCell(Lapp/personal/habits/MainActivity;Landroid/widget/TextView;ZF)V
    return-void
.end method

.method static synthetic access$300()[I
  .registers 1
  .prologue
  .line 27
    sget-object v0, Lapp/personal/habits/TodoEditor;->NAG:[I
    return-object v0
.end method

.method private static scroller(Lapp/personal/habits/MainActivity;Landroid/view/View;)Landroid/widget/HorizontalScrollView;
  .registers 4
  .prologue
  .line 52
    new-instance v0, Landroid/widget/HorizontalScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 53
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 54
    invoke-virtual { v0, p1 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 55
    return-object v0
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 64
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
  .line 65
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
  .registers 73
  .prologue
  .line 69
    move-object/from16 v0, p0
    iget-object v10, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
  .line 70
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v53
  .line 71
    if-nez p1, :L2
    const/16 v56, 0
  :L0
  .line 72
    if-eqz p1, :L3
    if-nez v56, :L3
  :L1
  .line 536
    return-void
  :L2
  .line 71
    move-object/from16 v0, v53
    move-object/from16 v1, p1
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v56
    goto :L0
  :L3
  .line 73
    move-object/from16 v0, v53
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    move-object/from16 v32, v0
  .line 74
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v38
  .line 76
    move-object/from16 v0, v53
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    const/4 v5, 0
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/TodoList;
    iget-object v5, v4, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
  .line 77
    move-object/from16 v0, v53
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L4
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L77
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/TodoList;
    invoke-virtual { v4 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v7
    if-nez v7, :L4
    iget-object v4, v4, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
  :L5
  .line 78
    const/4 v5, 1
    new-array v0, v5, [Ljava/lang/String;
    move-object/from16 v51, v0
    const/4 v5, 0
    if-eqz v56, :L19
    move-object/from16 v0, v53
    move-object/from16 v1, v56
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v4
    iget-object v0, v4, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    move-object/from16 p2, v0
  :L6
  .line 79
    aput-object p2, v51, v5
  .line 80
    const/4 v4, 1
    new-array v15, v4, [Lapp/personal/habits/Repeat;
    const/4 v5, 0
    if-nez v56, :L21
    sget-object v4, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
  :L7
    aput-object v4, v15, v5
  .line 81
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v24, v0
    const/4 v5, 0
    if-nez v56, :L22
    const/4 v4, 1
  :L8
    aput v4, v24, v5
  .line 82
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v31, v0
    const/4 v5, 0
    if-eqz v56, :L9
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->dayMask:I
    if-nez v4, :L23
  :L9
    invoke-virtual/range { v38 .. v38 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v4
    invoke-static { v4 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v4
  :L10
    aput v4, v31, v5
  .line 83
    const/4 v4, 1
    new-array v0, v4, [J
    move-object/from16 v34, v0
    const/4 v6, 0
    if-eqz v56, :L11
    move-object/from16 v0, v56
    iget-wide v4, v0, Lapp/personal/habits/Todo;->monthDays:J
    const-wide/16 v8, 0
    cmp-long v4, v4, v8
    if-nez v4, :L24
  :L11
    const-wide/16 v4, 1
    invoke-virtual/range { v38 .. v38 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v7
    shl-long/2addr v4, v7
  :L12
    aput-wide v4, v34, v6
  .line 84
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v26, v0
    const/4 v5, 0
    if-eqz v56, :L25
    move-object/from16 v0, v56
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->fromCompletion:Z
    if-eqz v4, :L25
    const/4 v4, 1
  :L13
    aput-boolean v4, v26, v5
  .line 85
    const/4 v4, 1
    new-array v0, v4, [Ljava/time/LocalDate;
    move-object/from16 v37, v0
    const/4 v5, 0
    if-nez v56, :L26
    move-object/from16 v4, v38
  :L14
    aput-object v4, v37, v5
  .line 86
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v41, v0
    const/4 v5, 0
    if-nez v56, :L27
    const/4 v4, -1
  :L15
    aput v4, v41, v5
  .line 87
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v47, v0
    const/4 v5, 0
    if-nez v56, :L28
    const/4 v4, 0
  :L16
    aput v4, v47, v5
  .line 88
    const/4 v4, 1
    new-array v0, v4, [I
    move-object/from16 v46, v0
    const/4 v5, 0
    if-nez v56, :L29
    const/4 v4, 0
  :L17
    aput v4, v46, v5
  .line 89
    new-instance v66, Ljava/util/ArrayList;
    invoke-direct/range { v66 .. v66 }, Ljava/util/ArrayList;-><init>()V
  .line 90
    if-eqz v56, :L30
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L18
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L30
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Todo$Sub;
    new-instance v6, Lapp/personal/habits/Todo$Sub;
    iget-object v7, v4, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    iget-boolean v4, v4, Lapp/personal/habits/Todo$Sub;->done:Z
    invoke-direct { v6, v7, v4 }, Lapp/personal/habits/Todo$Sub;-><init>(Ljava/lang/String;Z)V
    move-object/from16 v0, v66
    invoke-virtual { v0, v6 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L18
  :L19
  .line 79
    if-eqz p2, :L20
    move-object/from16 v0, v53
    move-object/from16 v1, p2
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v6
    if-nez v6, :L6
  :L20
    move-object/from16 p2, v4
    goto/16 :L6
  :L21
  .line 80
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    goto/16 :L7
  :L22
  .line 81
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->every:I
    goto/16 :L8
  :L23
  .line 82
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->dayMask:I
    goto/16 :L10
  :L24
  .line 83
    move-object/from16 v0, v56
    iget-wide v4, v0, Lapp/personal/habits/Todo;->monthDays:J
    goto/16 :L12
  :L25
  .line 84
    const/4 v4, 0
    goto/16 :L13
  :L26
  .line 85
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    goto :L14
  :L27
  .line 86
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->time:I
    goto :L15
  :L28
  .line 87
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->dice:I
    goto :L16
  :L29
  .line 88
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->nag:I
    goto :L17
  :L30
  .line 92
    new-instance v54, Landroid/widget/ScrollView;
    move-object/from16 v0, v54
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 93
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v55
  .line 94
    const/high16 v4, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16816
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    move-object/from16 v0, v55
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 95
    invoke-virtual/range { v54 .. v55 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 97
    new-instance v60, Landroid/widget/EditText;
    move-object/from16 v0, v60
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 98
    const-string v4, "Task, e.g. Mop the floors"
    move-object/from16 v0, v60
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 99
    const/4 v4, 1
    move-object/from16 v0, v60
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 100
    const/16 v4, 16385
    move-object/from16 v0, v60
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setInputType(I)V
  .line 101
    if-eqz v56, :L31
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    move-object/from16 v0, v60
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L31
  .line 102
    move-object/from16 v0, v55
    move-object/from16 v1, v60
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 103
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v58, v0
    const/4 v5, 0
    if-eqz v56, :L35
    move-object/from16 v0, v56
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v4, :L35
    const/4 v4, 1
  :L32
    aput-boolean v4, v58, v5
  .line 104
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v11
  .line 105
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-virtual { v11, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 106
    const-string v4, ""
    const/4 v5, 0
    const v6, -0x3c2b01
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v12
  .line 107
    invoke-virtual { v11, v12 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 108
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v52, v0
    const/4 v5, 0
    if-nez v56, :L36
    move/from16 v4, p3
  :L33
    aput-boolean v4, v52, v5
  .line 109
    const-string v4, ""
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v57
  .line 110
    const/4 v4, -2
    const/4 v5, -2
    const/high16 v6, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v57
    invoke-virtual { v11, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 111
    move-object/from16 v0, v55
    invoke-virtual { v0, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 112
    const-string v4, "Side quest: no due date and never overdue. It sits in Anytime as something to do whenever you're up for it, and stays after you check it off, so you can do it again."
    const/high16 v5, 16704
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v11
  .line 115
    const/4 v4, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-virtual { v11, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 116
    move-object/from16 v0, v55
    invoke-virtual { v0, v11 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 117
    new-instance v4, Lapp/personal/habits/TodoEditor$1;
    move-object/from16 v0, v58
    move-object/from16 v1, p0
    invoke-direct { v4, v12, v0, v1, v10 }, Lapp/personal/habits/TodoEditor$1;-><init>(Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;)V
  .line 123
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 124
    new-instance v5, Lapp/personal/habits/TodoEditor$2;
    move-object/from16 v0, v58
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$2;-><init>([ZLjava/lang/Runnable;)V
    invoke-static { v12, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 127
    const-string v4, "List"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    move-object/from16 v0, v55
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 128
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v12
  .line 129
    move-object/from16 v0, p0
    invoke-static { v0, v12 }, Lapp/personal/habits/TodoEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/view/View;)Landroid/widget/HorizontalScrollView;
    move-result-object v4
    move-object/from16 v0, v55
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 132
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v14
  .line 133
    move-object/from16 v0, v55
    invoke-virtual { v0, v14 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 134
    const-string v4, "Repeat"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 135
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v17
  .line 136
    move-object/from16 v0, p0
    move-object/from16 v1, v17
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/view/View;)Landroid/widget/HorizontalScrollView;
    move-result-object v4
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 137
    sget-object v4, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
    array-length v4, v4
    new-array v0, v4, [Landroid/widget/TextView;
    move-object/from16 v16, v0
  .line 138
    const/4 v4, 0
    move v13, v4
  :L34
    sget-object v4, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
    array-length v4, v4
    if-ge v13, v4, :L37
  .line 139
    sget-object v4, Lapp/personal/habits/TodoEditor;->LABELS:[Ljava/lang/String;
    aget-object v4, v4, v13
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v4
    aput-object v4, v16, v13
  .line 140
    aget-object v18, v16, v13
    const/4 v4, -2
    const/4 v5, -2
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v17
    move-object/from16 v1, v18
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    add-int/lit8 v4, v13, 1
    move v13, v4
    goto :L34
  :L35
  .line 103
    const/4 v4, 0
    goto/16 :L32
  :L36
  .line 108
    move-object/from16 v0, v56
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->quest:Z
    goto/16 :L33
  :L37
  .line 142
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v18, v0
    const/4 v5, 0
    if-nez v56, :L40
    const/4 v4, 1
  :L38
    aput-boolean v4, v18, v5
  .line 143
    const-string v4, ""
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v17
  .line 144
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 145
    const/4 v5, 0
    const/high16 v6, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 146
    move-object/from16 v0, v17
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 147
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 148
    const-string v4, ""
    const/high16 v5, 16704
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v19
  .line 149
    const/4 v4, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v19
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 150
    move-object/from16 v0, v19
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 151
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v20
  .line 152
    const/4 v4, 0
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v20
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 153
    const-string v4, "Every"
    const/high16 v5, 16752
    const v6, -0xb0906
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
    const/high16 v5, 16256
    invoke-static { v5 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    move-object/from16 v0, v20
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 154
    const-string v4, ""
    const/high16 v5, 16752
    const v6, -0xb0906
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v23
  .line 155
    const/4 v4, 0
    aget v6, v24, v4
    const/4 v7, 1
    const/16 v8, 365
    new-instance v9, Lapp/personal/habits/TodoEditor$3;
    move-object/from16 v0, v24
    move-object/from16 v1, v23
    invoke-direct { v9, v0, v1, v15 }, Lapp/personal/habits/TodoEditor$3;-><init>([ILandroid/widget/TextView;[Lapp/personal/habits/Repeat;)V
    move-object/from16 v4, p0
    move-object v5, v10
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v4
    move-object/from16 v0, v20
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 158
    const/high16 v4, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v23
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 159
    const/high16 v4, 17024
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, -2
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v20
    move-object/from16 v1, v23
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 160
    move-object/from16 v0, v20
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 161
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v13
  .line 162
    const/4 v4, 0
    const/high16 v5, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-virtual { v13, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 163
    const-string v4, "On a fixed schedule"
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v25
  .line 164
    const-string v4, "After I finish it"
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v27
  .line 165
    const/4 v4, -2
    const/4 v5, -2
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v25
    invoke-virtual { v13, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 166
    move-object/from16 v0, v27
    invoke-virtual { v13, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 167
    move-object/from16 v0, p0
    invoke-static { v0, v13 }, Lapp/personal/habits/TodoEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/view/View;)Landroid/widget/HorizontalScrollView;
    move-result-object v21
  .line 168
    move-object/from16 v0, v21
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 169
    const-string v4, ""
    const/high16 v5, 16704
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v22
  .line 170
    const/4 v4, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v22
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 171
    move-object/from16 v0, v22
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 173
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v28
  .line 174
    const/4 v4, 0
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v28
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 175
    const/4 v4, 7
    new-array v0, v4, [Landroid/widget/TextView;
    move-object/from16 v30, v0
  .line 176
    const/4 v4, 0
  :L39
    const/4 v5, 7
    if-ge v4, v5, :L41
  .line 177
    int-to-long v6, v4
    move-object/from16 v0, v32
    invoke-virtual { v0, v6, v7 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v5
    invoke-static { v5 }, Lapp/personal/habits/Habit;->dayName(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Lapp/personal/habits/U;->short2(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const/high16 v6, 16720
    const v7, -0xb0906
    const/4 v8, 1
    move-object/from16 v0, p0
    invoke-static { v0, v5, v6, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v5
  .line 178
    const/16 v6, 17
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setGravity(I)V
  .line 179
    aput-object v5, v30, v4
  .line 180
    const/4 v6, 0
    const/high16 v7, 16920
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
  .line 181
    const/high16 v7, 16256
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 182
    const/high16 v7, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/4 v8, 0
    const/high16 v9, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v13, 0
    invoke-virtual { v6, v7, v8, v9, v13 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 183
    move-object/from16 v0, v28
    invoke-virtual { v0, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 176
    add-int/lit8 v4, v4, 1
    goto :L39
  :L40
  .line 142
    move-object/from16 v0, v56
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->roll:Z
    goto/16 :L38
  :L41
  .line 185
    move-object/from16 v0, v28
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 187
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v29
  .line 188
    const/4 v4, 0
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v29
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 189
    const/16 v4, 32
    new-array v0, v4, [Landroid/widget/TextView;
    move-object/from16 v33, v0
  .line 190
    const/4 v5, 0
  .line 191
    const/4 v4, 1
    move v13, v4
  :L42
    const/16 v4, 32
    if-gt v13, v4, :L48
  .line 192
    add-int/lit8 v4, v13, -1
    rem-int/lit8 v4, v4, 7
    if-nez v4, :L43
  .line 193
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v35
  .line 194
    const/4 v4, -1
    const/4 v5, -2
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/high16 v9, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v29
    move-object/from16 v1, v35
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move-object/from16 v5, v35
  :L43
  .line 196
    const/16 v4, 32
    if-ne v13, v4, :L46
    const/4 v4, 0
    move v6, v4
  :L44
  .line 197
    const/16 v4, 32
    if-ne v13, v4, :L47
    const-string v4, "Last"
  :L45
    const/high16 v7, 16720
    const v8, -0xb0906
    const/4 v9, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v7, v8, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 198
    const/16 v7, 17
    invoke-virtual { v4, v7 }, Landroid/widget/TextView;->setGravity(I)V
  .line 199
    aput-object v4, v33, v6
  .line 200
    const/4 v6, 0
    const/high16 v7, 16904
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
  .line 201
    const/high16 v7, 16256
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 202
    const/high16 v7, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/4 v8, 0
    const/high16 v9, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/16 v35, 0
    move/from16 v0, v35
    invoke-virtual { v6, v7, v8, v9, v0 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 203
    invoke-virtual { v5, v4, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 191
    add-int/lit8 v4, v13, 1
    move v13, v4
    goto :L42
  :L46
    move v6, v13
  .line 196
    goto :L44
  :L47
  .line 197
    invoke-static { v13 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    goto :L45
  :L48
  .line 205
    const/4 v4, 0
  :L49
    const/4 v6, 3
    if-ge v4, v6, :L50
  .line 206
    const/4 v6, 0
    const/high16 v7, 16904
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-static { v6, v7 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
  .line 207
    const/high16 v7, 16256
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 208
    const/high16 v7, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/4 v8, 0
    const/high16 v9, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    const/4 v13, 0
    invoke-virtual { v6, v7, v8, v9, v13 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 209
    new-instance v7, Landroid/view/View;
    move-object/from16 v0, p0
    invoke-direct { v7, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-virtual { v5, v7, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 205
    add-int/lit8 v4, v4, 1
    goto :L49
  :L50
  .line 211
    move-object/from16 v0, v29
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 213
    const-string v4, "Due"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v35
  .line 214
    move-object/from16 v0, v35
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 215
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 216
    const-string v5, ""
    const/4 v6, 0
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v5, v6, v7 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v36
  .line 217
    const-string v5, "Clear"
    const/high16 v6, 16736
    const v7, -0x342c18
    const/4 v8, 1
    move-object/from16 v0, p0
    invoke-static { v0, v5, v6, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v39
  .line 218
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    move-object/from16 v0, v39
    invoke-virtual { v0, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 219
    move-object/from16 v0, v36
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 220
    move-object/from16 v0, v39
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 221
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 223
    const-string v4, "Reminder"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 224
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 225
    const-string v5, ""
    const/4 v6, 0
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v5, v6, v7 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v40
  .line 226
    const-string v5, "Clear"
    const/high16 v6, 16736
    const v7, -0x342c18
    const/4 v8, 1
    move-object/from16 v0, p0
    invoke-static { v0, v5, v6, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v42
  .line 227
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    move-object/from16 v0, v42
    invoke-virtual { v0, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 228
    move-object/from16 v0, v40
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 229
    move-object/from16 v0, v42
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 230
    invoke-virtual { v14, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 231
    const-string v4, "Keep reminding until it's done"
    const/high16 v5, 16720
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v43
  .line 232
    const/4 v4, 0
    const/high16 v5, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    move-object/from16 v0, v43
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 233
    move-object/from16 v0, v43
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 234
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v44
  .line 235
    sget-object v4, Lapp/personal/habits/TodoEditor;->NAG:[I
    array-length v4, v4
    new-array v0, v4, [Landroid/widget/TextView;
    move-object/from16 v45, v0
  .line 236
    const/4 v4, 0
    move v13, v4
  :L51
    sget-object v4, Lapp/personal/habits/TodoEditor;->NAG:[I
    array-length v4, v4
    if-ge v13, v4, :L55
  .line 237
    sget-object v4, Lapp/personal/habits/TodoEditor;->NAG:[I
    aget v4, v4, v13
    if-nez v4, :L53
    const-string v4, "Off"
  :L52
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v4
    aput-object v4, v45, v13
  .line 238
    aget-object v48, v45, v13
    const/4 v4, -2
    const/4 v5, -2
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/4 v9, 0
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v44
    move-object/from16 v1, v48
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 236
    add-int/lit8 v4, v13, 1
    move v13, v4
    goto :L51
  :L53
  .line 237
    sget-object v4, Lapp/personal/habits/TodoEditor;->NAG:[I
    aget v4, v4, v13
    const/16 v5, 60
    if-ne v4, v5, :L54
    const-string v4, "Every hour"
    goto :L52
  :L54
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Every "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v5, Lapp/personal/habits/TodoEditor;->NAG:[I
    aget v5, v5, v13
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "m"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto :L52
  :L55
  .line 240
    move-object/from16 v0, p0
    move-object/from16 v1, v44
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoEditor;->scroller(Lapp/personal/habits/MainActivity;Landroid/view/View;)Landroid/widget/HorizontalScrollView;
    move-result-object v44
  .line 241
    move-object/from16 v0, v44
    invoke-virtual { v14, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 244
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v50
  .line 245
    const-string v4, "Dice roll"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    move-object/from16 v0, v50
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 246
    const-string v4, ""
    const/4 v5, 0
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4, v5, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v48
  .line 247
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 248
    move-object/from16 v0, v48
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 249
    move-object/from16 v0, v50
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 250
    const-string v4, ""
    const/high16 v5, 16704
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v49
  .line 251
    const/4 v4, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v49
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 252
    move-object/from16 v0, v50
    move-object/from16 v1, v49
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 253
    move-object/from16 v0, v55
    move-object/from16 v1, v50
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 256
    const-string v4, "Steps"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    move-object/from16 v0, v55
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 257
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 258
    move-object/from16 v0, v55
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 260
    const-string v4, "Notes"
    move-object/from16 v0, p0
    invoke-static { v0, v10, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4
    move-object/from16 v0, v55
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 261
    new-instance v59, Landroid/widget/EditText;
    move-object/from16 v0, v59
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 262
    const-string v4, "Optional"
    move-object/from16 v0, v59
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 263
    const v4, 147457
    move-object/from16 v0, v59
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setInputType(I)V
  .line 264
    const/4 v4, 2
    move-object/from16 v0, v59
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setMinLines(I)V
  .line 265
    const v4, 8388659
    move-object/from16 v0, v59
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setGravity(I)V
  .line 266
    if-eqz v56, :L56
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    move-object/from16 v0, v59
    invoke-virtual { v0, v4 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L56
  .line 267
    move-object/from16 v0, v55
    move-object/from16 v1, v59
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 269
    if-eqz v56, :L59
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->doneCount:I
    if-lez v4, :L59
  .line 270
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Done "
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    move-object/from16 v0, v56
    iget v6, v0, Lapp/personal/habits/Todo;->doneCount:I
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    move-object/from16 v0, v56
    iget v4, v0, Lapp/personal/habits/Todo;->doneCount:I
    const/4 v7, 1
    if-ne v4, v7, :L61
    const-string v4, " time"
  :L57
    invoke-virtual { v6, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
  .line 271
    move-object/from16 v0, v56
    iget-object v4, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    if-eqz v4, :L62
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, " \u00b7 last "
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    move-object/from16 v0, v56
    iget-object v7, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    move-object/from16 v0, v38
    invoke-static { v7, v0 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L58
    invoke-virtual { v6, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v6, 16720
    const v7, -0x342c18
    const/4 v8, 0
  .line 270
    move-object/from16 v0, p0
    invoke-static { v0, v4, v6, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 272
    const/4 v6, 0
    const/high16 v7, 16736
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v4, v6, v7, v8, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 273
    move-object/from16 v0, v55
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L59
  .line 276
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Runnable;
  .line 277
    const/4 v6, 0
    new-instance v7, Lapp/personal/habits/TodoEditor$4;
    move-object/from16 v0, v66
    move-object/from16 v1, p0
    invoke-direct { v7, v5, v0, v1, v4 }, Lapp/personal/habits/TodoEditor$4;-><init>(Landroid/widget/LinearLayout;Ljava/util/ArrayList;Lapp/personal/habits/MainActivity;[Ljava/lang/Runnable;)V
    aput-object v7, v4, v6
  .line 337
    const/4 v5, 0
    aget-object v4, v4, v5
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 339
    const/4 v4, 1
    new-array v13, v4, [Ljava/lang/Runnable;
  .line 340
    new-instance v4, Lapp/personal/habits/TodoEditor$5;
    move-object/from16 v5, v53
    move-object/from16 v6, v51
    move-object/from16 v7, v57
    move-object/from16 v8, v52
    move-object/from16 v9, p0
    invoke-direct/range { v4 .. v50 }, Lapp/personal/habits/TodoEditor$5;-><init>(Lapp/personal/habits/Store$Data;[Ljava/lang/String;Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;Landroid/widget/LinearLayout;[Lapp/personal/habits/Repeat;[Landroid/widget/TextView;Landroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;Landroid/widget/TextView;[ILandroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Landroid/widget/TextView;[ILjava/time/DayOfWeek;[Landroid/widget/TextView;[JLandroid/widget/TextView;Landroid/widget/TextView;[Ljava/time/LocalDate;Ljava/time/LocalDate;Landroid/widget/TextView;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[Landroid/widget/TextView;[I[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .line 408
    const/4 v5, 0
    aput-object v4, v13, v5
  .line 409
    new-instance v5, Lapp/personal/habits/TodoEditor$6;
    move-object/from16 v0, v18
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$6;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v17
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 410
    new-instance v5, Lapp/personal/habits/TodoEditor$7;
    move-object/from16 v0, v47
    move-object/from16 v1, v41
    move-object/from16 v2, v52
    invoke-direct { v5, v0, v1, v2, v4 }, Lapp/personal/habits/TodoEditor$7;-><init>([I[I[ZLjava/lang/Runnable;)V
    move-object/from16 v0, v48
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 416
    new-instance v5, Lapp/personal/habits/TodoEditor$8;
    move-object/from16 v0, v52
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$8;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v57
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 417
    const/4 v5, 0
  :L60
    sget-object v6, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
    array-length v6, v6
    if-ge v5, v6, :L63
  .line 418
    sget-object v6, Lapp/personal/habits/TodoEditor;->OPTS:[Lapp/personal/habits/Repeat;
    aget-object v6, v6, v5
  .line 419
    aget-object v7, v16, v5
    new-instance v8, Lapp/personal/habits/TodoEditor$9;
    invoke-direct { v8, v15, v6, v4 }, Lapp/personal/habits/TodoEditor$9;-><init>([Lapp/personal/habits/Repeat;Lapp/personal/habits/Repeat;Ljava/lang/Runnable;)V
    invoke-static { v7, v8 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 417
    add-int/lit8 v5, v5, 1
    goto :L60
  :L61
  .line 270
    const-string v4, " times"
    goto/16 :L57
  :L62
  .line 271
    const-string v4, ""
    goto/16 :L58
  :L63
  .line 421
    new-instance v5, Lapp/personal/habits/TodoEditor$10;
    move-object/from16 v0, v26
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$10;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v25
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 422
    new-instance v5, Lapp/personal/habits/TodoEditor$11;
    move-object/from16 v0, v26
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$11;-><init>([ZLjava/lang/Runnable;)V
    move-object/from16 v0, v27
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 423
    const/4 v5, 0
  :L64
    const/4 v6, 7
    if-ge v5, v6, :L65
  .line 424
    int-to-long v6, v5
    move-object/from16 v0, v32
    invoke-virtual { v0, v6, v7 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v6
    invoke-static { v6 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v6
  .line 425
    aget-object v7, v30, v5
    new-instance v8, Lapp/personal/habits/TodoEditor$12;
    move-object/from16 v0, v31
    invoke-direct { v8, v0, v6, v4 }, Lapp/personal/habits/TodoEditor$12;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v7, v8 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 423
    add-int/lit8 v5, v5, 1
    goto :L64
  :L65
  .line 427
    const/4 v5, 0
  :L66
    const/16 v6, 32
    if-ge v5, v6, :L67
  .line 428
    const-wide/16 v6, 1
    shl-long/2addr v6, v5
  .line 429
    aget-object v8, v33, v5
    new-instance v9, Lapp/personal/habits/TodoEditor$13;
    move-object/from16 v0, v34
    invoke-direct { v9, v0, v6, v7, v4 }, Lapp/personal/habits/TodoEditor$13;-><init>([JJLjava/lang/Runnable;)V
    invoke-static { v8, v9 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 427
    add-int/lit8 v5, v5, 1
    goto :L66
  :L67
  .line 431
    const/4 v5, 0
  :L68
    sget-object v6, Lapp/personal/habits/TodoEditor;->NAG:[I
    array-length v6, v6
    if-ge v5, v6, :L69
  .line 432
    sget-object v6, Lapp/personal/habits/TodoEditor;->NAG:[I
    aget v6, v6, v5
  .line 433
    aget-object v7, v45, v5
    new-instance v8, Lapp/personal/habits/TodoEditor$14;
    move-object/from16 v0, v46
    invoke-direct { v8, v0, v6, v4 }, Lapp/personal/habits/TodoEditor$14;-><init>([IILjava/lang/Runnable;)V
    invoke-static { v7, v8 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 431
    add-int/lit8 v5, v5, 1
    goto :L68
  :L69
  .line 435
    new-instance v5, Lapp/personal/habits/TodoEditor$15;
    move-object/from16 v0, v37
    move-object/from16 v1, v38
    move-object/from16 v2, p0
    invoke-direct { v5, v0, v1, v2, v4 }, Lapp/personal/habits/TodoEditor$15;-><init>([Ljava/time/LocalDate;Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
    move-object/from16 v0, v36
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 446
    new-instance v5, Lapp/personal/habits/TodoEditor$16;
    move-object/from16 v0, v37
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$16;-><init>([Ljava/time/LocalDate;Ljava/lang/Runnable;)V
    move-object/from16 v0, v39
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 447
    new-instance v5, Lapp/personal/habits/TodoEditor$17;
    move-object/from16 v0, v41
    move-object/from16 v1, p0
    invoke-direct { v5, v0, v1, v4 }, Lapp/personal/habits/TodoEditor$17;-><init>([ILapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
    move-object/from16 v0, v40
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 458
    new-instance v5, Lapp/personal/habits/TodoEditor$18;
    move-object/from16 v0, v41
    invoke-direct { v5, v0, v4 }, Lapp/personal/habits/TodoEditor$18;-><init>([ILjava/lang/Runnable;)V
    move-object/from16 v0, v42
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 459
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 461
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v5
  .line 462
    if-nez v56, :L75
    if-eqz p3, :L74
    const-string v4, "New side quest"
  :L70
    invoke-virtual { v5, v4 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 463
    move-object/from16 v0, v54
    invoke-virtual { v4, v0 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v5
  .line 464
    if-nez v56, :L76
    const-string v4, "Add"
  :L71
    const/4 v6, 0
    invoke-virtual { v5, v4, v6 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
    const-string v5, "Cancel"
    const/4 v6, 0
  .line 465
    invoke-virtual { v4, v5, v6 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v4
  .line 466
    if-eqz v56, :L72
  .line 467
    const-string v5, "Delete"
    new-instance v6, Lapp/personal/habits/TodoEditor$19;
    move-object/from16 v0, p0
    move-object/from16 v1, v56
    invoke-direct { v6, v0, v1 }, Lapp/personal/habits/TodoEditor$19;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    invoke-virtual { v4, v5, v6 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L72
  .line 471
    invoke-virtual { v4 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v57
  .line 472
    if-nez v56, :L73
    invoke-virtual/range { v57 .. v57 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    if-eqz v4, :L73
  .line 473
    invoke-virtual/range { v57 .. v57 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v4
    const/4 v5, 4
    invoke-virtual { v4, v5 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L73
  .line 474
    invoke-virtual/range { v57 .. v57 }, Landroid/app/AlertDialog;->show()V
  .line 475
    const/4 v4, -1
    move-object/from16 v0, v57
    invoke-virtual { v0, v4 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v4
    new-instance v48, Lapp/personal/habits/TodoEditor$20;
    move-object/from16 v49, v60
    move-object/from16 v50, p0
    move-object/from16 v53, v15
    move-object/from16 v54, v31
    move-object/from16 v55, v34
    move-object/from16 v60, v24
    move-object/from16 v61, v26
    move-object/from16 v62, v18
    move-object/from16 v63, v47
    move-object/from16 v64, v41
    move-object/from16 v65, v46
    move-object/from16 v67, v37
    move-object/from16 v68, v38
    invoke-direct/range { v48 .. v68 }, Lapp/personal/habits/TodoEditor$20;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;[Ljava/lang/String;[Z[Lapp/personal/habits/Repeat;[I[JLapp/personal/habits/Todo;Landroid/app/AlertDialog;[ZLandroid/widget/EditText;[I[Z[Z[I[I[ILjava/util/ArrayList;[Ljava/time/LocalDate;Ljava/time/LocalDate;)V
    move-object/from16 v0, v48
    invoke-virtual { v4, v0 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto/16 :L1
  :L74
  .line 462
    const-string v4, "New task"
    goto :L70
  :L75
    const-string v4, "Edit task"
    goto :L70
  :L76
  .line 464
    const-string v4, "Save"
    goto :L71
  :L77
    move-object v4, v5
    goto/16 :L5
.end method

.method private static styleCell(Lapp/personal/habits/MainActivity;Landroid/widget/TextView;ZF)V
  .registers 6
  .prologue
  .line 59
    if-eqz p2, :L2
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
  :L0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 60
    if-eqz p2, :L3
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v0, p3 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 61
    return-void
  :L2
  .line 59
    const v0, -0xb0906
    goto :L0
  :L3
  .line 60
    const v0, 0x14ffffff
    const v1, 0x21ffffff
    invoke-static { p0, v0, v1, p3 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
.end method

.method private static unit(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 42
    sget-object v0, Lapp/personal/habits/TodoEditor$21;->$SwitchMap$app$personal$habits$Repeat:[I
    invoke-virtual { p0 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L6
  .line 46
    const-string v0, "year"
  :L0
  .line 48
    const/4 v1, 1
    if-ne p1, v1, :L5
  :L1
    return-object v0
  :L2
  .line 43
    const-string v0, "day"
    goto :L0
  :L3
  .line 44
    const-string v0, "week"
    goto :L0
  :L4
  .line 45
    const-string v0, "month"
    goto :L0
  :L5
  .line 48
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "s"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  .line 42
  :L6
  .packed-switch 1
    :L2
    :L3
    :L4
  .end packed-switch
.end method
