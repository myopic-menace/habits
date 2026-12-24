.class final Lapp/personal/habits/TodayPage;
.super Ljava/lang/Object;
.source "TodayPage.java"

.field private final a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    iput-object p1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
  .line 18
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/TodayPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 13
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method private backupWarning(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
  .registers 15
  .prologue
    const v11, -0x4f38
    const/high16 v10, 16672
    const/high16 v9, 16576
    const/4 v0, 0
    const/4 v8, 0
  .line 107
    iget-object v1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
  .line 108
    invoke-virtual { p2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v3, "backupNagHidden"
    const-string v4, ""
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 143
    return-object v0
  :L1
  .line 110
    iget-object v1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v1
    if-nez v1, :L3
  .line 111
    iget-object v1, p1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v1 }, Ljava/util/TreeMap;->size()I
    move-result v1
    iget-object v3, p1, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->size()I
    move-result v3
    add-int/2addr v1, v3
    const/4 v3, 5
    if-lt v1, v3, :L0
  .line 112
    const-string v0, "Nothing is backed up. Uninstalling or losing the phone would lose your journal and history."
  :L2
  .line 120
    iget-object v1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 121
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16784
    invoke-static { v3, v11, v4 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 122
    const/high16 v3, 16736
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v10 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    invoke-direct { p0, v10 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v6
    invoke-virtual { v1, v3, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 123
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "cloud-upload"
    const/16 v5, 20
    invoke-static { v3, v4, v11, v5 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 124
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, "  Tap to set it up."
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/high16 v4, 16720
    const v5, -0xb0906
    invoke-static { v3, v0, v4, v5, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 125
    const/high16 v3, 16704
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    invoke-virtual { v0, v3, v8, v4, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 126
    const/4 v3, 0
    const v4, 1066192077
    invoke-virtual { v0, v3, v4 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 127
    const/high16 v3, 16256
    invoke-static { v3 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 128
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "x"
    const v4, -0x342c18
    const/16 v5, 32
    invoke-static { v0, v3, v4, v5, v8 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v0
  .line 129
    const-string v3, "Hide for today"
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 130
    new-instance v3, Lapp/personal/habits/TodayPage$1;
    invoke-direct { v3, p0, v2, p2 }, Lapp/personal/habits/TodayPage$1;-><init>(Lapp/personal/habits/TodayPage;Landroid/content/SharedPreferences;Ljava/time/LocalDate;)V
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 136
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 137
    new-instance v0, Lapp/personal/habits/TodayPage$2;
    invoke-direct { v0, p0 }, Lapp/personal/habits/TodayPage$2;-><init>(Lapp/personal/habits/TodayPage;)V
    invoke-static { v1, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
    move-object v0, v1
  .line 143
    goto/16 :L0
  :L3
  .line 114
    iget-object v1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/AutoBackup;->lastBackup(Landroid/content/Context;)J
    move-result-wide v4
  .line 115
    const-wide/16 v6, 0
    cmp-long v1, v4, v6
    if-eqz v1, :L4
    invoke-static { v4, v5 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v1
    const-wide/16 v6, 3
    invoke-virtual { p2, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v1
    if-nez v1, :L0
  :L4
  .line 116
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
  .line 117
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-wide/16 v6, 0
    cmp-long v0, v4, v6
    if-nez v0, :L7
    const-string v0, "Auto-backup hasn't run yet."
  :L5
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 118
    if-eqz v1, :L8
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, " "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L6
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L2
  :L7
  .line 117
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Last backup was "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v4, v5 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v4
    invoke-static { v4, p2 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, "."
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L5
  :L8
  .line 118
    const-string v0, ""
    goto :L6
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 21
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private grid(Ljava/util/List;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Habit;",
      ">;",
      "Ljava/time/LocalDate;",
      "Lapp/personal/habits/Habit$Env;",
      ")",
      "Landroid/view/View;"
    }
  .end annotation
  .registers 15
  .prologue
    const/high16 v10, 16256
    const/high16 v9, 16640
    const/4 v2, 0
  .line 176
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 177
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 178
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v0
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v1
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    invoke-virtual { v8, v0, v1, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 179
    const/4 v0, 0
    move v7, v2
  :L0
  .line 180
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v7, v1, :L2
  .line 181
    rem-int/lit8 v1, v7, 4
    if-nez v1, :L5
  .line 182
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 183
    const/16 v0, 48
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 184
    const/4 v0, -1
    const/4 v1, -2
    invoke-direct { p0, v9 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v8, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move-object v1, v6
  :L1
  .line 186
    invoke-interface { p1, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    invoke-direct { p0, v0, p2, p3 }, Lapp/personal/habits/TodayPage;->ringCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
    move-result-object v0
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 180
    add-int/lit8 v3, v7, 1
    move v7, v3
    move-object v0, v1
    goto :L0
  :L2
  .line 188
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    rem-int/lit8 v1, v1, 4
    rsub-int/lit8 v1, v1, 4
    rem-int/lit8 v1, v1, 4
  :L3
  .line 189
    if-ge v2, v1, :L4
    new-instance v3, Landroid/view/View;
    iget-object v4, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v3, v4 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static { v10 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v0, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
  .line 190
    return-object v8
  :L5
    move-object v1, v0
    goto :L1
.end method

.method private reviewTeaser(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
  .registers 12
  .prologue
    const/4 v8, 1
    const/4 v1, 0
    const/high16 v6, 16704
    const/4 v7, 0
  .line 148
    invoke-static { p1, p2 }, Lapp/personal/habits/Review;->reviewTime(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L1
    move-object v0, v1
  :L0
  .line 171
    return-object v0
  :L1
  .line 149
    invoke-virtual { p2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "reviewSeen"
    const-string v4, ""
    invoke-interface { v2, v3, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    move-object v0, v1
    goto :L0
  :L2
  .line 150
    invoke-virtual { p2 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v0
    iget-object v2, p1, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    if-ne v0, v2, :L4
    const-wide/16 v2, 1
    invoke-virtual { p2, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
  :L3
    invoke-static { p1, v0 }, Lapp/personal/habits/Review;->week(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
  .line 151
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 2
    if-ge v2, v3, :L5
    move-object v0, v1
    goto :L0
  :L4
    move-object v0, p2
  .line 150
    goto :L3
  :L5
  .line 152
    iget-object v1, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 153
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16784
    invoke-static { v2, v3 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 154
    const/high16 v2, 16736
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v6 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v6 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 155
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "calendar-stats"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 20
    invoke-static { v2, v3, v4, v5 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 156
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 157
    invoke-direct { p0, v6 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    invoke-virtual { v2, v3, v7, v7, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 158
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "Your week in review"
    const/high16 v5, 16752
    const v6, -0xb0906
    invoke-static { v3, v4, v5, v6, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 159
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-interface { v0, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Review$Line;
    invoke-virtual { v0 }, Lapp/personal/habits/Review$Line;->toString()Ljava/lang/String;
    move-result-object v0
    const/high16 v4, 16712
    const v5, -0x342c18
    invoke-static { v3, v0, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 160
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 161
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 162
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 163
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 164
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "chevron-right"
    const v3, 0x66f4f6fa
    const/16 v4, 18
    invoke-static { v0, v2, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 165
    new-instance v0, Lapp/personal/habits/TodayPage$3;
    invoke-direct { v0, p0, p2 }, Lapp/personal/habits/TodayPage$3;-><init>(Lapp/personal/habits/TodayPage;Ljava/time/LocalDate;)V
    invoke-static { v1, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
    move-object v0, v1
  .line 171
    goto/16 :L0
.end method

.method private ringCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
  .registers 14
  .prologue
    const/4 v9, -2
    const/high16 v4, 16976
    const/high16 v8, 16384
    const/4 v7, 1
    const/4 v6, 0
  .line 194
    iget-object v0, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 195
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 196
    new-instance v1, Lapp/personal/habits/Ring$RingView;
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v2 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 197
    invoke-static { p1, p2, p3 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 198
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { p1, p2, p3 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lapp/personal/habits/Glyph;->plain(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ". Tap to check in."
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Ring$RingView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 199
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 200
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/high16 v4, 16704
    const v5, -0xb0906
    invoke-static { v2, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 201
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 202
    invoke-virtual { v2, v7 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 203
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 204
    invoke-direct { p0, v8 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    const/high16 v4, 16576
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v8 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 205
    const/4 v3, -1
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    iget-object v2, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { p1, p2, p3 }, Lapp/personal/habits/TodayPage;->small(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v3
    const/high16 v4, 16688
    const v5, -0x342c18
    invoke-static { v2, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 207
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 208
    invoke-static { v2 }, Lapp/personal/habits/Glyph;->fit(Landroid/widget/TextView;)V
  .line 209
    const/4 v3, -1
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 210
    new-instance v3, Lapp/personal/habits/TodayPage$4;
    invoke-direct { v3, p0, p1, v1, v2 }, Lapp/personal/habits/TodayPage$4;-><init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 220
    new-instance v3, Lapp/personal/habits/TodayPage$5;
    invoke-direct { v3, p0, p1 }, Lapp/personal/habits/TodayPage$5;-><init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Habit;)V
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 226
    new-instance v3, Lapp/personal/habits/TodayPage$6;
    invoke-direct { v3, p0, v1, p1 }, Lapp/personal/habits/TodayPage$6;-><init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Ring$RingView;Lapp/personal/habits/Habit;)V
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 229
    iget-wide v4, p1, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v3, v4, v6
    if-lez v3, :L0
  .line 230
    iget-object v3, p0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v4, Lapp/personal/habits/TodayPage$7;
    invoke-direct { v4, p0, p1, v1, v2 }, Lapp/personal/habits/TodayPage$7;-><init>(Lapp/personal/habits/TodayPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
    invoke-virtual { v3, v4 }, Lapp/personal/habits/MainActivity;->addTicker(Ljava/lang/Runnable;)V
  :L0
  .line 241
    return-object v0
.end method

.method static small(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
  .registers 7
  .prologue
  .line 246
    iget-wide v0, p0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "\ue006 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->timerStart:J
    invoke-static { v2, v3 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { v2, v3 }, Lapp/personal/habits/Habit;->minutes(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 257
    return-object v0
  :L1
  .line 247
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L4
  .line 248
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "slipped"
    goto :L0
  :L2
  .line 249
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
  .line 250
    if-lez v0, :L3
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\ue001 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
    const-string v0, "clean"
    goto :L0
  :L4
  .line 252
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 3
    if-ne v0, v1, :L5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L5
  .line 253
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L6
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " wk"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L6
  .line 254
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { v2, v3 }, Lapp/personal/habits/Habit;->num(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L7
  .line 255
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v0
    const-wide/high16 v2, 16368
    cmpl-double v0, v0, v2
    if-lez v0, :L8
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L8
  .line 256
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
  .line 257
    if-lez v0, :L9
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\ue001 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L9
    const-string v0, ""
    goto/16 :L0
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 19
  .prologue
  .line 25
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v10
  .line 26
    invoke-virtual/range { p2 .. p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v8
  .line 28
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v2, v3, v4 }, Lapp/personal/habits/QuickAddBar;->make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
    move-result-object v9
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16384
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v7
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 29
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/Focus;->banner(Lapp/personal/habits/MainActivity;)Landroid/view/View;
    move-result-object v9
  .line 30
    if-eqz v9, :L0
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v7
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 31
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v2, v10 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v11
  .line 32
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    invoke-direct { v0, v1, v10 }, Lapp/personal/habits/TodayPage;->backupWarning(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
    move-result-object v9
  .line 33
    if-eqz v9, :L1
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 35
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v2, v10 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v3, 0
    move-object/from16 v0, p2
    invoke-static { v2, v0, v10, v3 }, Lapp/personal/habits/MindPage;->moodCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v9
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 36
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v3, 0
    move-object/from16 v0, p2
    invoke-static { v2, v0, v10, v3 }, Lapp/personal/habits/JournalSheets;->todayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v9
  .line 37
    if-eqz v9, :L3
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 38
    if-eqz v11, :L4
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p2
    invoke-static { v2, v0 }, Lapp/personal/habits/MindPage;->lowBanner(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)Landroid/view/View;
    move-result-object v9
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 39
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    invoke-direct { v0, v1, v10 }, Lapp/personal/habits/TodayPage;->reviewTeaser(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
    move-result-object v9
  .line 40
    if-eqz v9, :L5
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L5
  .line 43
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct { v12 }, Ljava/util/ArrayList;-><init>()V
  .line 44
    const/4 v2, 4
    new-array v5, v2, [I
    fill-array-data v5, :L43
  .line 45
    const/4 v3, 0
  .line 46
    array-length v6, v5
    const/4 v2, 0
    move v4, v2
  :L6
    if-ge v4, v6, :L12
    aget v7, v5, v4
  .line 47
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L7
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L11
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
  .line 48
    invoke-virtual { v2, v10 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v13
    if-eqz v13, :L10
    iget v13, v2, Lapp/personal/habits/Habit;->tod:I
    if-ne v13, v7, :L10
  .line 49
    if-eqz v11, :L9
    iget-boolean v13, v2, Lapp/personal/habits/Habit;->essential:Z
    if-nez v13, :L9
    add-int/lit8 v3, v3, 1
    move v2, v3
  :L8
    move v3, v2
  .line 48
    goto :L7
  :L9
  .line 50
    invoke-interface { v12, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L10
    move v2, v3
    goto :L8
  :L11
  .line 46
    add-int/lit8 v2, v4, 1
    move v4, v2
    goto :L6
  :L12
  .line 52
    const/4 v4, 0
  .line 53
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L13
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L15
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Todo;
    iget-boolean v2, v2, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v2, :L42
    const/4 v2, 1
  :L14
    move v4, v2
    goto :L13
  :L15
  .line 54
    invoke-interface { v12 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L19
  .line 55
    const/4 v2, 0
  .line 56
    invoke-interface { v12 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v5, v2
  :L16
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L18
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
    invoke-virtual { v2, v10 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L41
    add-int/lit8 v2, v5, 1
  :L17
    move v5, v2
    goto :L16
  :L18
  .line 57
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v6, "flame"
    const-string v7, "Habits"
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct { v9 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v9, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "/"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-interface { v12 }, Ljava/util/List;->size()I
    move-result v9
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v2, v6, v7, v5, v9 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 58
    move-object/from16 v0, p0
    invoke-direct { v0, v12, v10, v8 }, Lapp/personal/habits/TodayPage;->grid(Ljava/util/List;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L19
  .line 62
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 63
    new-instance v13, Ljava/util/ArrayList;
    invoke-direct { v13 }, Ljava/util/ArrayList;-><init>()V
  .line 64
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v8, v3
  :L20
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L23
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Todo;
  .line 65
    move-object/from16 v0, p2
    invoke-virtual { v0, v2 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v3
    invoke-virtual { v3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v3
    if-nez v3, :L20
  .line 66
    if-eqz v11, :L21
    iget-boolean v3, v2, Lapp/personal/habits/Todo;->flagged:Z
    if-nez v3, :L21
  .line 67
    invoke-virtual { v2, v10 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L20
    add-int/lit8 v3, v8, 1
    move v8, v3
    goto :L20
  :L21
  .line 70
    invoke-virtual { v2, v10 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v3
    if-eqz v3, :L22
    invoke-interface { v5, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L20
  :L22
  .line 71
    iget-object v3, v2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v3, :L20
    iget-object v3, v2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    const-wide/16 v14, 3
    invoke-virtual { v10, v14, v15 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v7
    invoke-virtual { v3, v7 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L20
    invoke-interface { v13, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L20
  :L23
  .line 73
    sget-object v2, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    invoke-static { v5, v2 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 74
    sget-object v2, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    invoke-static { v13, v2 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 75
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 1
    if-le v2, v3, :L29
    const/4 v2, 1
    move v9, v2
  :L24
  .line 76
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v6, "checklist"
    const-string v7, "Tasks"
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L30
    const/4 v2, 0
  :L25
    sget v14, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v6, v7, v2, v14 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 77
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L27
  .line 78
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-eqz v2, :L31
    const-string v2, "No tasks yet. Type one above."
  :L26
  .line 80
    const/high16 v4, 16752
    const v6, -0x342c18
    const/4 v7, 0
  .line 78
    invoke-static { v3, v2, v4, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 82
    const/high16 v3, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v3 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    const/high16 v4, 16384
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    const/4 v6, 0
    const/high16 v7, 16576
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v7
    invoke-virtual { v2, v3, v4, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 83
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L27
  .line 85
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v14
  :L28
    invoke-interface { v14 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L34
    invoke-interface { v14 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Todo;
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p2
    invoke-static { v3, v2, v0, v10, v9 }, Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v15
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/high16 v7, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v7
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v15, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L28
  :L29
  .line 75
    const/4 v2, 0
    move v9, v2
    goto/16 :L24
  :L30
  .line 76
    invoke-interface { v5 }, Ljava/util/List;->size()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    goto/16 :L25
  :L31
  .line 79
    if-eqz v11, :L32
    const-string v2, "Nothing essential due. Rest counts too."
    goto :L26
  :L32
  .line 80
    if-nez v4, :L33
    const-string v2, "Nothing due. Enjoy the day."
    goto :L26
  :L33
    const-string v2, "Nothing due. Up for a side quest? Tap the dice or check Anytime in To-do."
    goto :L26
  :L34
  .line 86
    invoke-interface { v13 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L36
  .line 87
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "calendar"
    const-string v4, "Coming up"
    const/4 v5, 0
    const v6, -0x342c18
    invoke-static { v2, v3, v4, v5, v6 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 88
    invoke-interface { v13 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v13
  :L35
    invoke-interface { v13 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L36
    invoke-interface { v13 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Todo;
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p2
    invoke-static { v3, v2, v0, v10, v9 }, Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v14
    const/4 v2, -1
    const/4 v3, -2
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/high16 v7, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v7
    invoke-static/range { v2 .. v7 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v14, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L35
  :L36
  .line 90
    if-eqz v11, :L38
    if-lez v8, :L38
  .line 91
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const/4 v2, 1
    if-ne v8, v2, :L40
    const-string v2, " thing is"
  :L37
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, " paused for today. That's okay."
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/high16 v4, 16720
    const v5, -0x342c18
    const/4 v6, 0
    invoke-static { v3, v2, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 93
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 94
    const/high16 v3, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v3 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    const/high16 v4, 16736
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 95
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L38
  .line 97
    invoke-interface { v12 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L39
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-eqz v2, :L39
  .line 98
    move-object/from16 v0, p0
    iget-object v2, v0, Lapp/personal/habits/TodayPage;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "Add habits from the Habits tab. They'll show up here as rings you can tap."
    const/high16 v4, 16720
    const v5, -0x342c18
    const/4 v6, 0
    invoke-static { v2, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 99
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 100
    const/high16 v3, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v3 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v3
    const/high16 v4, 16784
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v4
    const/high16 v5, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodayPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 101
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L39
  .line 103
    return-void
  :L40
  .line 91
    const-string v2, " things are"
    goto/16 :L37
  :L41
    move v2, v5
    goto/16 :L17
  :L42
    move v2, v4
    goto/16 :L14
  .line 44
  :L43
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method
