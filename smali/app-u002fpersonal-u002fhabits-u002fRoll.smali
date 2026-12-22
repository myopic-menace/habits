.class final Lapp/personal/habits/Roll;
.super Ljava/lang/Object;
.source "Roll.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Roll$Pick;
  }
.end annotation

.field private final static RND:Ljava/util/Random;

.field private static lastPick:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 18
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    sput-object v0, Lapp/personal/habits/Roll;->RND:Ljava/util/Random;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .registers 3
  .prologue
  .line 15
    invoke-static { p0, p1, p2 }, Lapp/personal/habits/Roll;->done(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
    return-void
.end method

.method static synthetic access$100(Ljava/util/List;Lapp/personal/habits/Roll$Pick;)Lapp/personal/habits/Roll$Pick;
  .registers 3
  .prologue
  .line 15
    invoke-static { p0, p1 }, Lapp/personal/habits/Roll;->pick(Ljava/util/List;Lapp/personal/habits/Roll$Pick;)Lapp/personal/habits/Roll$Pick;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$200(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .registers 5
  .prologue
  .line 15
    invoke-static { p0, p1, p2, p3, p4 }, Lapp/personal/habits/Roll;->bind(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
    return-void
.end method

.method private static bind(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .registers 15
  .prologue
  .line 103
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 106
    new-instance v9, Lapp/personal/habits/Ring$RingView;
    invoke-direct { v9, p0 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 107
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
    if-eqz v0, :L3
  .line 108
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v0
  .line 109
    if-nez v0, :L0
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
  :L0
  .line 110
    iget v3, v0, Lapp/personal/habits/Habit;->color:I
  .line 111
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v1
    invoke-static { v0, p4, v1 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v1
  .line 112
    const/4 v2, 0
    iput-boolean v2, v1, Lapp/personal/habits/Ring$Look;->done:Z
  .line 113
    const/4 v2, 0
    iput v2, v1, Lapp/personal/habits/Ring$Look;->badge:I
  .line 114
    invoke-virtual { v9, v1 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 115
    const-string v2, "HABIT"
  .line 116
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v1
    invoke-static { v0, p4, v1 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v1
    move-object v6, v1
    move-object v7, v2
    move v8, v3
  :L1
  .line 134
    const-string v0, "HOW ABOUT\u2026"
    const/high16 v1, 16696
    const v2, -0x342c18
    const/4 v3, 1
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 135
    const v1, 1036831949
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 136
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 137
    const/4 v1, -1
    const/4 v2, -2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    const/high16 v0, 17048
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v1, 17048
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v2, 0
    const/high16 v3, 16736
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/4 v4, 0
    const/high16 v5, 16704
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 139
    const/high16 v0, 16696
    const/4 v1, 1
    invoke-static { p0, v7, v0, v8, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 140
    const v1, 1034147594
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 141
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 142
    const/4 v1, -1
    const/4 v2, -2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 143
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
    if-eqz v0, :L18
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
    iget-object v0, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  :L2
    const/high16 v1, 16832
    const v2, -0xb0906
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 144
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 145
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 146
    const/4 v1, 0
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 147
    const/4 v1, -1
    const/4 v2, -2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 148
    const/high16 v0, 16720
    const v1, -0x342c18
    const/4 v2, 0
    invoke-static { p0, v6, v0, v1, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 149
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 150
    const/4 v1, -1
    const/4 v2, -2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 151
    invoke-virtual { v9 }, Lapp/personal/habits/Ring$RingView;->pop()V
  .line 152
    return-void
  :L3
  .line 118
    iget-object v3, p3, Lapp/personal/habits/Roll$Pick;->t:Lapp/personal/habits/Todo;
  .line 119
    invoke-virtual { p2, v3 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v2
  .line 120
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L8
    iget v0, v2, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L4
  .line 121
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v4
  .line 122
    iget-boolean v1, v3, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v1, :L9
    const-string v1, "sword"
  :L5
    iput-object v1, v4, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
  .line 123
    invoke-virtual { v9, v4 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 124
    iget-boolean v1, v3, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v1, :L14
  .line 125
    iget-object v1, v3, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v1
  .line 126
    if-nez v1, :L11
    const/4 v1, 0
  :L6
  .line 127
    const-string v2, "SIDE QUEST"
  .line 128
    if-nez v1, :L12
    const-string v1, "Whenever you're up for it"
  :L7
    move-object v6, v1
    move-object v7, v2
    move v8, v0
  .line 129
    goto/16 :L1
  :L8
  .line 120
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    goto :L4
  :L9
  .line 122
    iget-boolean v1, v3, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v1, :L10
    const-string v1, "flag"
    goto :L5
  :L10
    const-string v1, "checklist"
    goto :L5
  :L11
  .line 126
    invoke-virtual { v1, p4 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v1
    goto :L6
  :L12
  .line 128
    const/4 v3, 1
    if-ne v1, v3, :L13
    const-string v1, "Done once today"
    goto :L7
  :L13
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Done "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "\u00d7 today"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L7
  :L14
  .line 130
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "TASK \u00b7 "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, v2, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 131
    invoke-virtual { v3, p4 }, Lapp/personal/habits/Todo;->overdue(Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L16
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Overdue \u00b7 "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-static { v3, p4 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L15
    move-object v6, v1
    move-object v7, v2
    move v8, v0
    goto/16 :L1
  :L16
    iget-object v1, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-nez v1, :L17
    const-string v1, "Anytime"
    goto :L15
  :L17
    const-string v1, "Due today"
    goto :L15
  :L18
  .line 143
    iget-object v0, p3, Lapp/personal/habits/Roll$Pick;->t:Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    goto/16 :L2
.end method

.method static candidates(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Roll$Pick;",
      ">;"
    }
  .end annotation
  .registers 7
  .prologue
  .line 32
    invoke-virtual { p0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v1
  .line 33
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 34
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 35
    invoke-static { v0, p1, v1 }, Lapp/personal/habits/Auto;->rollable(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v4
    if-eqz v4, :L0
  .line 36
    new-instance v4, Lapp/personal/habits/Roll$Pick;
    invoke-direct { v4 }, Lapp/personal/habits/Roll$Pick;-><init>()V
  .line 37
    iput-object v0, v4, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
  .line 38
    invoke-interface { v2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 40
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 41
    invoke-static { p0, v0, p1 }, Lapp/personal/habits/Auto;->rollable(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;)Z
    move-result v3
    if-eqz v3, :L2
  .line 42
    new-instance v3, Lapp/personal/habits/Roll$Pick;
    invoke-direct { v3 }, Lapp/personal/habits/Roll$Pick;-><init>()V
  .line 43
    iput-object v0, v3, Lapp/personal/habits/Roll$Pick;->t:Lapp/personal/habits/Todo;
  .line 44
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 46
    return-object v2
.end method

.method private static done(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .registers 6
  .prologue
    const/4 v2, 2
  .line 155
    iget-object v0, p1, Lapp/personal/habits/Roll$Pick;->t:Lapp/personal/habits/Todo;
    if-eqz v0, :L1
  .line 156
    iget-object v0, p1, Lapp/personal/habits/Roll$Pick;->t:Lapp/personal/habits/Todo;
    invoke-static { p0, v0 }, Lapp/personal/habits/TodoPage;->complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  :L0
  .line 182
    return-void
  :L1
  .line 159
    iget-object v0, p1, Lapp/personal/habits/Roll$Pick;->h:Lapp/personal/habits/Habit;
  .line 160
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v1, :L2
  .line 161
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v0, p2 }, Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L2
  .line 164
    iget-boolean v1, v0, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v1, :L3
    iget v1, v0, Lapp/personal/habits/Habit;->kind:I
    if-ne v1, v2, :L3
  .line 165
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v0 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
  :L3
  .line 168
    iget v1, v0, Lapp/personal/habits/Habit;->kind:I
    if-ne v1, v2, :L4
  .line 169
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  .line 170
    iget-object v1, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v1, p2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
  .line 171
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 172
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Timer started \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v0, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L4
  .line 175
    iget v1, v0, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 1
    if-ne v1, v2, :L5
  .line 176
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v0, p2 }, Lapp/personal/habits/LogDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
    goto :L0
  :L5
  .line 179
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Done \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lapp/personal/habits/Roll$3;
    invoke-direct { v2, p0, v0, p2 }, Lapp/personal/habits/Roll$3;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-virtual { p0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
.end method

.method private static pick(Ljava/util/List;Lapp/personal/habits/Roll$Pick;)Lapp/personal/habits/Roll$Pick;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Roll$Pick;",
      ">;",
      "Lapp/personal/habits/Roll$Pick;",
      ")",
      "Lapp/personal/habits/Roll$Pick;"
    }
  .end annotation
  .registers 7
  .prologue
  .line 90
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 91
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Roll$Pick;
  .line 92
    if-eqz p1, :L1
    invoke-virtual { v0 }, Lapp/personal/habits/Roll$Pick;->key()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p1 }, Lapp/personal/habits/Roll$Pick;->key()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
  :L1
  .line 93
    if-nez p1, :L2
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v3
    const/4 v4, 1
    if-le v3, v4, :L2
    invoke-virtual { v0 }, Lapp/personal/habits/Roll$Pick;->key()Ljava/lang/String;
    move-result-object v3
    sget-object v4, Lapp/personal/habits/Roll;->lastPick:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
  :L2
  .line 94
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 96
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
  :L4
  .line 97
    sget-object v0, Lapp/personal/habits/Roll;->RND:Ljava/util/Random;
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/util/Random;->nextInt(I)I
    move-result v0
    invoke-interface { p0, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Roll$Pick;
  .line 98
    invoke-virtual { v0 }, Lapp/personal/habits/Roll$Pick;->key()Ljava/lang/String;
    move-result-object v1
    sput-object v1, Lapp/personal/habits/Roll;->lastPick:Ljava/lang/String;
  .line 99
    return-object v0
  :L5
    move-object p0, v1
    goto :L4
.end method

.method static show(Lapp/personal/habits/MainActivity;)V
  .registers 12
  .prologue
    const/4 v10, 0
    const/high16 v7, 16816
    const/4 v9, 1
    const/4 v3, 0
  .line 50
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
  .line 51
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 52
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 53
    invoke-static { v0, v5 }, Lapp/personal/habits/Roll;->candidates(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v2
  .line 54
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  .line 55
    const-string v0, "Nothing to pick from. Add a side quest task, like a Duolingo lesson."
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 86
    return-void
  :L1
  .line 58
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 59
    invoke-virtual { v4, v9 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 60
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v6, 16784
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    const/high16 v8, 16576
    invoke-static { p0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v4, v1, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 61
    new-array v1, v9, [Lapp/personal/habits/Roll$Pick;
    invoke-static { v2, v3 }, Lapp/personal/habits/Roll;->pick(Ljava/util/List;Lapp/personal/habits/Roll$Pick;)Lapp/personal/habits/Roll$Pick;
    move-result-object v6
    aput-object v6, v1, v10
  .line 62
    aget-object v6, v1, v10
    invoke-static { p0, v4, v0, v6, v5 }, Lapp/personal/habits/Roll;->bind(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .line 64
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 65
    invoke-virtual { v0, v4 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v6, "Done"
  .line 66
    invoke-virtual { v0, v6, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v6
  .line 67
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v0
    if-le v0, v9, :L3
    const-string v0, "Another"
  :L2
    invoke-virtual { v6, v0, v3 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v6, "Not now"
  .line 68
    invoke-virtual { v0, v6, v3 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 69
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 70
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 71
    const/4 v3, -1
    invoke-virtual { v0, v3 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v3
    new-instance v6, Lapp/personal/habits/Roll$1;
    invoke-direct { v6, v0, p0, v1, v5 }, Lapp/personal/habits/Roll$1;-><init>(Landroid/app/AlertDialog;Lapp/personal/habits/MainActivity;[Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
    invoke-virtual { v3, v6 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 77
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v3
    if-le v3, v9, :L0
  .line 78
    const/4 v3, -3
    invoke-virtual { v0, v3 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v6
    new-instance v0, Lapp/personal/habits/Roll$2;
    move-object v3, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Roll$2;-><init>([Lapp/personal/habits/Roll$Pick;Ljava/util/List;Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/time/LocalDate;)V
    invoke-virtual { v6, v0 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L0
  :L3
    move-object v0, v3
  .line 67
    goto :L2
.end method
