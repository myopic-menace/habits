.class final Lapp/personal/habits/QuickAddBar;
.super Ljava/lang/Object;
.source "QuickAddBar.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 18
    invoke-static { p0, p1, p2 }, Lapp/personal/habits/QuickAddBar;->describe(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static add(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
  .registers 16
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 132
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v5
  .line 133
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
  .line 134
    if-nez p2, :L3
    const/4 v0, 0
    move-object v4, v0
  :L0
  .line 135
    if-eqz v4, :L8
    invoke-virtual { v4 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L8
  .line 137
    const-string v0, "[,\\n]"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v6
    array-length v7, v6
    move v3, v1
    move v0, v1
  :L1
    if-ge v3, v7, :L5
    aget-object v8, v6, v3
  .line 138
    invoke-virtual { v8 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v8
  .line 139
    invoke-virtual { v8 }, Ljava/lang/String;->isEmpty()Z
    move-result v9
    if-eqz v9, :L4
  :L2
  .line 137
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 134
    invoke-virtual { v5, p2 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    move-object v4, v0
    goto :L0
  :L4
  .line 140
    new-instance v9, Lapp/personal/habits/Todo;
    invoke-direct { v9 }, Lapp/personal/habits/Todo;-><init>()V
  .line 141
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v10
    iput-object v10, v9, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 142
    iget-object v10, v4, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iput-object v10, v9, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 143
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v11 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    invoke-virtual { v8, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v10, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    iput-object v8, v9, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 144
    iget-object v8, v4, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v5, v8 }, Lapp/personal/habits/Store$Data;->nextOrder(Ljava/lang/String;)J
    move-result-wide v10
    iput-wide v10, v9, Lapp/personal/habits/Todo;->order:J
  .line 145
    iput-boolean p3, v9, Lapp/personal/habits/Todo;->flagged:Z
  .line 146
    iget-object v8, v5, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v8, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 147
    add-int/lit8 v0, v0, 1
    goto :L2
  :L5
  .line 149
    invoke-static { p0, v5 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 150
    if-ne v0, v2, :L7
    const-string v0, "Added 1 item"
  :L6
  .line 168
    return-object v0
  :L7
  .line 150
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Added "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " items"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L8
  .line 152
    invoke-static { p1, v3 }, Lapp/personal/habits/QuickAdd;->parse(Ljava/lang/String;Ljava/time/LocalDate;)Lapp/personal/habits/QuickAdd$Result;
    move-result-object v4
  .line 153
    iget-object v0, v4, Lapp/personal/habits/QuickAdd$Result;->listTag:Ljava/lang/String;
    invoke-static { v5, p2, v0 }, Lapp/personal/habits/QuickAddBar;->pick(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v6
  .line 154
    invoke-virtual { v4 }, Lapp/personal/habits/QuickAdd$Result;->toTodo()Lapp/personal/habits/Todo;
    move-result-object v7
  .line 155
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v0
    iput-object v0, v7, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 156
    iget-object v0, v6, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iput-object v0, v7, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 157
    iget-object v0, v6, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/Store$Data;->nextOrder(Ljava/lang/String;)J
    move-result-wide v8
    iput-wide v8, v7, Lapp/personal/habits/Todo;->order:J
  .line 158
    iget-boolean v0, v4, Lapp/personal/habits/QuickAdd$Result;->flagged:Z
    if-nez v0, :L9
    if-eqz p3, :L14
  :L9
    move v0, v2
  :L10
    iput-boolean v0, v7, Lapp/personal/habits/Todo;->flagged:Z
  .line 159
    invoke-virtual { v6 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-nez v0, :L15
    invoke-static { }, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/LocalTime;->getHour()I
    move-result v0
    mul-int/lit8 v0, v0, 60
    invoke-static { }, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/time/LocalTime;->getMinute()I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual { v4, v3, v0 }, Lapp/personal/habits/QuickAdd$Result;->due(Ljava/time/LocalDate;I)Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, v7, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  :L11
  .line 164
    iget-object v0, v5, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 165
    invoke-static { p0, v5 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 166
    iget v0, v7, Lapp/personal/habits/Todo;->time:I
    if-ltz v0, :L12
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  :L12
  .line 167
    iget-object v0, v5, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v7, v0 }, Lapp/personal/habits/Todo;->repeatLabel(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v0
  .line 168
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Added \u201c"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, v7, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\u201d"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L16
    const-string v0, ""
  :L13
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L6
  :L14
    move v0, v1
  .line 158
    goto :L10
  :L15
  .line 161
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v0, v7, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 162
    const/4 v0, -1
    iput v0, v7, Lapp/personal/habits/Todo;->time:I
    goto :L11
  :L16
  .line 168
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, " \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L13
.end method

.method private static describe(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 10
  .prologue
  .line 114
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
  .line 115
    invoke-static { p1, v1 }, Lapp/personal/habits/QuickAdd;->parse(Ljava/lang/String;Ljava/time/LocalDate;)Lapp/personal/habits/QuickAdd$Result;
    move-result-object v2
  .line 116
    invoke-virtual { v2 }, Lapp/personal/habits/QuickAdd$Result;->hasSchedule()Z
    move-result v0
    if-nez v0, :L1
    const-string v0, ""
  :L0
  .line 127
    return-object v0
  :L1
  .line 117
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 118
    iget-object v3, v2, Lapp/personal/habits/QuickAdd$Result;->listTag:Ljava/lang/String;
    invoke-static { v0, p2, v3 }, Lapp/personal/habits/QuickAddBar;->pick(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v3
  .line 119
    new-instance v4, Ljava/lang/StringBuilder;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "\u201c"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, v2, Lapp/personal/habits/QuickAdd$Result;->title:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "\u201d"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 120
    invoke-virtual { v3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v5
    if-eqz v5, :L2
    const-string v0, "  \u2192  "
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, v3, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L2
  .line 121
    invoke-static { }, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/time/LocalTime;->getHour()I
    move-result v5
    mul-int/lit8 v5, v5, 60
    invoke-static { }, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/time/LocalTime;->getMinute()I
    move-result v6
    add-int/2addr v5, v6
    invoke-virtual { v2, v1, v5 }, Lapp/personal/habits/QuickAdd$Result;->due(Ljava/time/LocalDate;I)Ljava/time/LocalDate;
    move-result-object v5
  .line 122
    invoke-virtual { v2 }, Lapp/personal/habits/QuickAdd$Result;->toTodo()Lapp/personal/habits/Todo;
    move-result-object v6
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v6, v0 }, Lapp/personal/habits/Todo;->repeatLabel(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v0
  .line 123
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :L3
    const-string v6, "  \u00b7  \ue003 "
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
  .line 124
    if-eqz v5, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L9
    const-string v0, "  \u00b7  "
  :L4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v5, v1 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 125
    iget v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
    if-ltz v0, :L6
    const-string v0, "  \u00b7  \ue002 "
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 126
    iget-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->listTag:Ljava/lang/String;
    if-nez v0, :L7
    if-nez p2, :L8
  :L7
    const-string v0, "  \u00b7  "
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, v3, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L8
  .line 127
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L9
  .line 124
    const-string v0, " from "
    goto :L4
.end method

.method static make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
  .registers 14
  .prologue
    const/high16 v10, 16640
    const/high16 v9, 16576
    const/high16 v8, 16384
    const/4 v0, 1
    const/4 v6, 0
  .line 25
  .line 26
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 27
    if-nez p1, :L5
    const/4 v1, 0
  :L0
  .line 28
    if-eqz v1, :L6
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-eqz v1, :L6
    move v2, v0
  :L1
  .line 30
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 31
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 32
    const/high16 v1, 16736
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static { p0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v3, v1, v4, v5, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 33
    const/high16 v1, 16832
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 34
    if-eqz v2, :L7
    const-string v1, "shopping-cart"
  :L2
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 20
    invoke-static { p0, v1, v4, v5 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 35
    new-instance v8, Landroid/widget/EditText;
    invoke-direct { v8, p0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 36
    const/4 v1, 0
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 37
    invoke-virtual { v8, v0 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 38
    const/high16 v1, 16752
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setTextSize(F)V
  .line 39
    const v1, -0xb0906
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setTextColor(I)V
  .line 40
    const v1, -0x342c18
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setHintTextColor(I)V
  .line 41
    if-eqz v2, :L8
    const-string v1, "Add items: milk, eggs, bread"
  :L3
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 42
    const/4 v1, 6
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setImeOptions(I)V
  .line 43
    const/16 v1, 16385
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 44
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
  .line 45
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 46
    invoke-virtual { v3, v8, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 47
    const-string v1, "arrow-up"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 36
    invoke-static { p0, v1, v4, v5, v0 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v1
  .line 48
    const/16 v0, 8
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 49
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 50
    invoke-virtual { v7, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 52
    const-string v0, ""
    const/high16 v3, 16704
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v0, v3, v4, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v5
  .line 53
    const/high16 v0, 16768
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v5, v0, v3, v4, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 54
    const/16 v0, 8
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 55
    invoke-virtual { v7, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 57
    new-instance v0, Lapp/personal/habits/QuickAddBar$1;
    move-object v3, p0
    move-object v4, p1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/QuickAddBar$1;-><init>(Landroid/widget/ImageView;ZLapp/personal/habits/MainActivity;Ljava/lang/String;Landroid/widget/TextView;)V
    invoke-virtual { v8, v0 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v8, v0 }, Lapp/personal/habits/Care;->draft(Landroid/widget/EditText;Ljava/lang/String;)V
  .line 68
    new-instance v0, Lapp/personal/habits/QuickAddBar$2;
    invoke-direct { v0, v8, p0, p1, p2 }, Lapp/personal/habits/QuickAddBar$2;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)V
  .line 80
    invoke-static { v1, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 81
    new-instance v1, Lapp/personal/habits/QuickAddBar$3;
    invoke-direct { v1, v0 }, Lapp/personal/habits/QuickAddBar$3;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { v8, v1 }, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V
  .line 87
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->focusQuickAdd:Z
    if-eqz v0, :L4
  .line 88
    iput-boolean v6, p0, Lapp/personal/habits/MainActivity;->focusQuickAdd:Z
  .line 89
    new-instance v0, Lapp/personal/habits/QuickAddBar$4;
    invoke-direct { v0, v8, p0 }, Lapp/personal/habits/QuickAddBar$4;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V
    invoke-virtual { v8, v0 }, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z
  :L4
  .line 97
    return-object v7
  :L5
  .line 27
    invoke-virtual { v1, p1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v1
    goto/16 :L0
  :L6
    move v2, v6
  .line 28
    goto/16 :L1
  :L7
  .line 34
    const-string v1, "sparkles"
    goto/16 :L2
  :L8
  .line 41
    const-string v1, "Add \u201ccall Sam 8pm\u201d"
    goto/16 :L3
.end method

.method private static pick(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/lang/String;)Lapp/personal/habits/TodoList;
  .registers 9
  .prologue
  .line 101
    if-eqz p2, :L4
  .line 102
    const-string v0, "-"
    const-string v1, ""
    invoke-virtual { p2, v0, v1 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "_"
    const-string v2, ""
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
  .line 103
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    iget-object v3, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    const-string v4, " "
    const-string v5, ""
    invoke-virtual { v3, v4, v5 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
  :L1
  .line 109
    return-object v0
  :L2
  .line 104
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    iget-object v3, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    const-string v4, " "
    const-string v5, ""
    invoke-virtual { v3, v4, v5 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L3
    goto :L1
  :L4
  .line 106
    if-nez p1, :L7
    const/4 v0, 0
  :L5
  .line 107
    if-nez v0, :L1
  .line 108
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v2
    if-nez v2, :L6
    goto :L1
  :L7
  .line 106
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    goto :L5
  :L8
  .line 109
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
    goto :L1
.end method
