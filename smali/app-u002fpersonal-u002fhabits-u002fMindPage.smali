.class final Lapp/personal/habits/MindPage;
.super Ljava/lang/Object;
.source "MindPage.java"

.field private final a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    iput-object p1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
  .line 17
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 12
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 20
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private gapLp()Landroid/widget/LinearLayout$LayoutParams;
  .registers 3
  .prologue
  .line 79
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
  .line 80
    const/high16 v1, 16640
    invoke-direct { p0, v1 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 81
    return-object v0
.end method

.method static lowBanner(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)Landroid/view/View;
  .registers 9
  .prologue
    const/4 v3, 1
    const/high16 v5, 16768
    const/high16 v6, 16704
    const/4 v2, 0
  .line 155
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 156
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    const/high16 v1, 16800
    invoke-static { p0, v0, v1 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 157
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v0, v1, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 158
    const-string v0, "Low day \u00b7 just the essentials"
    const/high16 v1, 16752
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v5
    invoke-static { p0, v0, v1, v5, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 160
    iget-object v0, p1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v1, v2
  :L0
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-boolean v0, v0, Lapp/personal/habits/Habit;->essential:Z
    if-eqz v0, :L5
    move v0, v3
  :L1
    move v1, v0
    goto :L0
  :L2
  .line 161
    if-eqz v1, :L4
  .line 162
    const-string v0, "Only essential habits and flagged tasks are showing. Everything else is paused and streaks won't break."
  :L3
  .line 163
    const/high16 v1, 16720
    const v3, -0xb0906
  .line 161
    invoke-static { p0, v0, v1, v3, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 165
    const/4 v1, 0
    const v3, 1066359849
    invoke-virtual { v0, v1, v3 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 166
    const/high16 v1, 16512
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v2, v1, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 167
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 168
    return-object v4
  :L4
  .line 163
    const-string v0, "Everything is paused and streaks won't break. To keep a couple of things on low days, turn on \u201cEssential on low days\u201d in a habit's editor, or flag a task."
    goto :L3
  :L5
    move v0, v1
    goto :L1
.end method

.method static moodCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
  .registers 15
  .prologue
    const/high16 v10, 16928
    const/high16 v9, 16752
    const/high16 v3, 16736
    const/4 v8, 1
    const/4 v7, 0
  .line 104
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 105
    invoke-static { p0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 106
    const/high16 v0, 16768
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 107
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v0, v2, v0, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 108
    iget-object v0, p1, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, p2 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
  .line 109
    if-nez v0, :L1
  .line 110
    const-string v0, "How are you feeling?"
    const v2, -0xb0906
    invoke-static { p0, v0, v9, v2, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 111
    const/high16 v2, 16384
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16672
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v2, v7, v7, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 112
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 113
    new-instance v0, Lapp/personal/habits/MindPage$6;
    invoke-direct { v0, p0, p2 }, Lapp/personal/habits/MindPage$6;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-static { p0, v7, v0 }, Lapp/personal/habits/MindDialogs;->faces(Landroid/content/Context;ILapp/personal/habits/U$IntCb;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v0, v1
  :L0
  .line 151
    return-object v0
  :L1
  .line 125
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 126
    iget v3, v0, Lapp/personal/habits/Mind$Mood;->score:I
    invoke-static { v3 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v3
  .line 127
    sget-object v4, Lapp/personal/habits/Mind;->MOOD_ICONS:[Ljava/lang/String;
    iget v5, v0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v5, v5, -1
    aget-object v4, v4, v5
    const v5, -0xf9f5ec
    const/16 v6, 22
    invoke-static { p0, v4, v5, v6 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v4
  .line 128
    const/high16 v5, 16640
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
  .line 129
    invoke-virtual { v4, v5, v5, v5, v5 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 130
    invoke-static { v3 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 131
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Mood: "
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    sget-object v5, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget v6, v0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v6, v6, -1
    aget-object v5, v5, v6
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 132
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v2, v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 133
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 134
    const/high16 v4, 16704
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v3, v4, v7, v7, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 135
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Feeling "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v5, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget v6, v0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v6, v6, -1
    aget-object v5, v5, v6
    invoke-virtual { v5 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const v5, -0xb0906
    invoke-static { p0, v4, v9, v5, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 136
    iget-object v4, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v4 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v4
    if-eqz v4, :L6
    iget-object v4, v0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L5
    const-string v0, "Tap to add tags or a note"
  :L2
  .line 138
    const/high16 v4, 16712
    const v5, -0x342c18
    invoke-static { p0, v0, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 139
    if-nez p3, :L3
  .line 140
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 141
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  :L3
  .line 143
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 144
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 145
    iget-object v0, p1, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-static { v0, p2 }, Lapp/personal/habits/Mind;->moodStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;)I
    move-result v0
  .line 146
    if-le v0, v8, :L4
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "\ue001 "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/high16 v3, 16720
    const v4, -0x342c18
    invoke-static { p0, v0, v3, v4, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L4
  .line 147
    new-instance v0, Lapp/personal/habits/MindPage$7;
    invoke-direct { v0, p0, p2 }, Lapp/personal/habits/MindPage$7;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-static { v2, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 150
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v0, v1
  .line 151
    goto/16 :L0
  :L5
  .line 136
    iget-object v0, v0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    goto :L2
  :L6
  .line 137
    invoke-static { v0 }, Lapp/personal/habits/MindDialogs;->moodSummary(Lapp/personal/habits/Mind$Mood;)Ljava/lang/String;
    move-result-object v0
    const-string v4, "^[^\u00b7]*\u00b7 "
    const-string v5, ""
    invoke-virtual { v0, v4, v5 }, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method private onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
  .registers 15
  .prologue
    const/4 v0, 0
    const/4 v11, 1
    const/high16 v10, 16640
    const/4 v9, 0
  .line 195
    iget-object v1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 196
    invoke-virtual { p2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "otdHidden"
    const-string v4, ""
    invoke-interface { v1, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 235
    return-object v0
  :L1
  .line 197
    invoke-static { p1, p2 }, Lapp/personal/habits/Mind;->onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Lapp/personal/habits/Mind$Memory;
    move-result-object v3
  .line 198
    if-eqz v3, :L0
    iget-object v2, v3, Lapp/personal/habits/Mind$Memory;->lines:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L0
  .line 199
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 200
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 201
    const/high16 v0, 16768
    invoke-direct { p0, v0 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v0
    const/high16 v4, 16704
    invoke-direct { p0, v4 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v10 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v5
    const/high16 v6, 16736
    invoke-direct { p0, v6 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v6
    invoke-virtual { v2, v0, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 202
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 203
    iget-object v4, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v6, v3, Lapp/personal/habits/Mind$Memory;->when:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " \u00b7 "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, v3, Lapp/personal/habits/Mind$Memory;->title:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v5
    const/high16 v6, 16696
    iget v7, v3, Lapp/personal/habits/Mind$Memory;->color:I
    invoke-static { v7 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v7
    invoke-static { v4, v5, v6, v7, v11 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 204
    const v5, 1034147594
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 205
    iget-object v5, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const-string v6, "history"
    iget v7, v3, Lapp/personal/habits/Mind$Memory;->color:I
    invoke-static { v7 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v7
    const/16 v8, 16
    invoke-static { v5, v6, v7, v8 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v5
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 206
    invoke-direct { p0, v10 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v5
    invoke-virtual { v4, v5, v9, v9, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 207
    const/high16 v5, 16256
    invoke-static { v5 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 208
    iget-object v4, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const-string v5, "x"
    const v6, -0x342c18
    const/16 v7, 32
    invoke-static { v4, v5, v6, v7, v9 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v4
  .line 209
    const-string v5, "Hide for today"
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 210
    new-instance v5, Lapp/personal/habits/MindPage$8;
    invoke-direct { v5, p0, v1, p2, v2 }, Lapp/personal/habits/MindPage$8;-><init>(Lapp/personal/habits/MindPage;Landroid/content/SharedPreferences;Ljava/time/LocalDate;Landroid/widget/LinearLayout;)V
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 218
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 219
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 220
    iget-object v0, v3, Lapp/personal/habits/Mind$Memory;->lines:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 221
    iget-object v5, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, v3, Lapp/personal/habits/Mind$Memory;->lines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-le v1, v11, :L4
    const-string v1, "\u2022 "
  :L3
    invoke-virtual { v6, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/high16 v1, 16752
    const v6, -0xb0906
    invoke-static { v5, v0, v1, v6, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 222
    const/4 v1, 0
    const v5, 1066192077
    invoke-virtual { v0, v1, v5 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 223
    const/high16 v1, 16384
    invoke-direct { p0, v1 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v1
    const/high16 v5, 16512
    invoke-direct { p0, v5 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v5
    const/high16 v6, 16672
    invoke-direct { p0, v6 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v6
    invoke-virtual { v0, v1, v5, v6, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 224
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L2
  :L4
  .line 221
    const-string v1, ""
    goto :L3
  :L5
  .line 226
    new-instance v0, Lapp/personal/habits/MindPage$9;
    invoke-direct { v0, p0, v3 }, Lapp/personal/habits/MindPage$9;-><init>(Lapp/personal/habits/MindPage;Lapp/personal/habits/Mind$Memory;)V
    invoke-static { v2, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
    move-object v0, v2
  .line 235
    goto/16 :L0
.end method

.method static reviewCard(Lapp/personal/habits/MainActivity;Ljava/util/List;)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/MainActivity;",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Review$Line;",
      ">;)",
      "Landroid/view/View;"
    }
  .end annotation
  .registers 13
  .prologue
    const/high16 v3, 16768
    const/high16 v10, 16640
    const/high16 v9, 16704
    const/4 v8, 0
  .line 172
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 173
    invoke-static { p0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 174
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 175
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Review$Line;
  .line 176
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 177
    const/16 v4, 48
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 178
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v3, v8, v4, v8, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 179
    iget-object v4, v0, Lapp/personal/habits/Review$Line;->icon:Ljava/lang/String;
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v6, 18
    invoke-static { p0, v4, v5, v6 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v4
  .line 180
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 181
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 182
    invoke-static { p0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v4, v5, v8, v8, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 183
    iget-object v5, v0, Lapp/personal/habits/Review$Line;->label:Ljava/lang/String;
    const v6, -0x342c18
    const/4 v7, 1
    invoke-static { p0, v5, v9, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 184
    iget-object v0, v0, Lapp/personal/habits/Review$Line;->value:Ljava/lang/String;
    const/high16 v5, 16752
    const v6, -0xb0906
    invoke-static { p0, v0, v5, v6, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 185
    const/4 v5, 0
    const v6, 1066192077
    invoke-virtual { v0, v5, v6 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 186
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 187
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v3, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 188
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L0
  :L1
  .line 190
    return-object v1
.end method

.method private tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
  .registers 14
  .prologue
    const/4 v8, 1
    const/high16 v7, 16784
    const/high16 v6, 16704
    const/high16 v3, 16512
    const/4 v5, 0
  .line 86
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 87
    const/16 v0, 17
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 88
    invoke-direct { p0, v3 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v0
    invoke-direct { p0, v6 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v3 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v4
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 89
    if-eqz p4, :L3
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v2, v7 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 90
    iget-object v2, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    if-eqz p4, :L4
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L1
    const/16 v3, 22
    invoke-static { v2, p1, v0, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 91
    iget-object v2, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    if-eqz p4, :L5
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L2
    invoke-static { v2, p2, v6, v0, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 92
    const/16 v2, 17
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 93
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->tight(Landroid/widget/TextView;)V
  .line 94
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 95
    const/high16 v2, 16576
    invoke-direct { p0, v2 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v2
    invoke-virtual { v0, v5, v2, v5, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 96
    const/4 v2, -1
    const/4 v3, -2
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 97
    invoke-virtual { v1, p2 }, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 98
    invoke-static { v1, p3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 99
    return-object v1
  :L3
  .line 89
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v7 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L0
  :L4
  .line 90
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    goto :L1
  :L5
  .line 91
    const v0, -0xb0906
    goto :L2
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 14
  .prologue
    const/high16 v10, 16768
    const/high16 v9, 16512
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
  .line 24
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v6
  .line 25
    iget-object v3, p2, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v3, v6 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v7
  .line 27
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/Focus;->banner(Lapp/personal/habits/MainActivity;)Landroid/view/View;
    move-result-object v8
  .line 28
    if-eqz v8, :L0
    invoke-direct { p0, v9 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v9 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v5
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v8, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 29
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v4, 1
    invoke-static { v3, p2, v6, v4 }, Lapp/personal/habits/MindPage;->moodCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v8
    invoke-direct { p0, v9 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v8, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 30
    if-eqz v7, :L1
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, p2 }, Lapp/personal/habits/MindPage;->lowBanner(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)Landroid/view/View;
    move-result-object v8
    const/high16 v3, 16640
    invoke-direct { p0, v3 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v8, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 33
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 34
    const/high16 v3, 16672
    invoke-direct { p0, v3 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    invoke-virtual { v4, v2, v3, v2, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 35
    const-string v3, "wind"
    const-string v5, "Breathe"
    new-instance v8, Lapp/personal/habits/MindPage$1;
    invoke-direct { v8, p0 }, Lapp/personal/habits/MindPage$1;-><init>(Lapp/personal/habits/MindPage;)V
    invoke-direct { p0, v3, v5, v8, v2 }, Lapp/personal/habits/MindPage;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
    move-result-object v3
    const/high16 v5, 16256
  .line 37
    invoke-static { v5 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 35
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 38
    const-string v3, "hourglass"
    const-string v5, "Focus"
    new-instance v8, Lapp/personal/habits/MindPage$2;
    invoke-direct { v8, p0 }, Lapp/personal/habits/MindPage$2;-><init>(Lapp/personal/habits/MindPage;)V
    iget-object v9, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
  .line 40
    invoke-static { v9 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v9
    iget-boolean v9, v9, Lapp/personal/habits/FocusPlan;->running:Z
  .line 38
    invoke-direct { p0, v3, v5, v8, v9 }, Lapp/personal/habits/MindPage;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
    move-result-object v3
  .line 40
    invoke-direct { p0 }, Lapp/personal/habits/MindPage;->gapLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 38
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 41
    const-string v3, "sparkles"
    const-string v5, "Add a win"
    new-instance v8, Lapp/personal/habits/MindPage$3;
    invoke-direct { v8, p0 }, Lapp/personal/habits/MindPage$3;-><init>(Lapp/personal/habits/MindPage;)V
    invoke-direct { p0, v3, v5, v8, v2 }, Lapp/personal/habits/MindPage;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
    move-result-object v3
  .line 43
    invoke-direct { p0 }, Lapp/personal/habits/MindPage;->gapLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 41
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 44
    const-string v5, "trophy"
    iget-object v3, p2, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-eqz v3, :L6
    const-string v3, "Wins jar"
  :L2
    new-instance v8, Lapp/personal/habits/MindPage$4;
    invoke-direct { v8, p0 }, Lapp/personal/habits/MindPage$4;-><init>(Lapp/personal/habits/MindPage;)V
    invoke-direct { p0, v5, v3, v8, v2 }, Lapp/personal/habits/MindPage;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
    move-result-object v3
  .line 46
    invoke-direct { p0 }, Lapp/personal/habits/MindPage;->gapLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 44
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 47
    const-string v5, "battery-2"
    if-eqz v7, :L7
    const-string v3, "Low day on"
  :L3
    new-instance v8, Lapp/personal/habits/MindPage$5;
    invoke-direct { v8, p0, v7, v6 }, Lapp/personal/habits/MindPage$5;-><init>(Lapp/personal/habits/MindPage;ZLjava/time/LocalDate;)V
    invoke-direct { p0, v5, v3, v8, v7 }, Lapp/personal/habits/MindPage;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/view/View;
    move-result-object v3
  .line 53
    invoke-direct { p0 }, Lapp/personal/habits/MindPage;->gapLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
  .line 47
    invoke-virtual { v4, v3, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 54
    invoke-virtual { p1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 57
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "notebook"
    const-string v5, "Journal"
    const/4 v7, 0
    sget v8, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v7, v8 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 58
    iget-object v3, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v4, 1
    invoke-static { v3, p2, v6, v4 }, Lapp/personal/habits/JournalSheets;->todayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 59
    invoke-direct { p0, p2, v6 }, Lapp/personal/habits/MindPage;->onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
    move-result-object v7
  .line 60
    if-eqz v7, :L4
    const/high16 v3, 16640
    invoke-direct { p0, v3 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 63
    invoke-static { p2, v6 }, Lapp/personal/habits/Review;->week(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
  .line 64
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L5
  .line 65
    iget-object v1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "calendar-stats"
    const-string v3, "Your last 7 days"
    const/4 v4, 0
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 66
    iget-object v1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/MindPage;->reviewCard(Lapp/personal/habits/MainActivity;Ljava/util/List;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L5
  .line 70
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "chart-line"
    const-string v2, "Mood & patterns"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 71
    iget-object v0, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 72
    iget-object v1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 73
    invoke-direct { p0, v10 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v1
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v10 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v10 }, Lapp/personal/habits/MindPage;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 74
    iget-object v1, p0, Lapp/personal/habits/MindPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0, p2 }, Lapp/personal/habits/MindDialogs;->insightsInto(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .line 75
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 76
    return-void
  :L6
  .line 44
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Jar \u00b7 "
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v8, p2, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v8 }, Ljava/util/ArrayList;->size()I
    move-result v8
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    goto/16 :L2
  :L7
  .line 47
    const-string v3, "Low day"
    goto/16 :L3
.end method
