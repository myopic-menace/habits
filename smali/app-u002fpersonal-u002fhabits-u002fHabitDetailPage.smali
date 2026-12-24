.class final Lapp/personal/habits/HabitDetailPage;
.super Ljava/lang/Object;
.source "HabitDetailPage.java"

.field private final a:Lapp/personal/habits/MainActivity;

.field private month:Ljava/time/YearMonth;

.field private shownFor:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 3
  .prologue
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    invoke-static { }, Lapp/personal/habits/Clock;->month()Ljava/time/YearMonth;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
  .line 21
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
  .line 22
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/HabitDetailPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method static synthetic access$100(Lapp/personal/habits/HabitDetailPage;)Ljava/time/YearMonth;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    return-object v0
.end method

.method static synthetic access$102(Lapp/personal/habits/HabitDetailPage;Ljava/time/YearMonth;)Ljava/time/YearMonth;
  .registers 2
  .prologue
  .line 15
    iput-object p1, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    return-object p1
.end method

.method static synthetic access$200(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;)Landroid/view/View;
  .registers 5
  .prologue
  .line 15
    invoke-direct { p0, p1, p2, p3 }, Lapp/personal/habits/HabitDetailPage;->entryCard(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$300(Lapp/personal/habits/HabitDetailPage;F)I
  .registers 3
  .prologue
  .line 15
    invoke-direct { p0, p1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v0
    return v0
.end method

.method private dayCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
  .registers 14
  .prologue
  .line 266
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 267
    invoke-virtual { p2 }, Ljava/time/LocalDate;->getMonthValue()I
    move-result v1
    iget-object v2, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    invoke-virtual { v2 }, Ljava/time/YearMonth;->getMonthValue()I
    move-result v2
    if-eq v1, v2, :L1
  :L0
  .line 322
    return-object v0
  :L1
  .line 268
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { p2 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 16720
    const v4, -0xb0906
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 269
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 270
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v2 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 271
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 272
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 273
    invoke-virtual { p2, p3 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
  .line 274
    invoke-virtual { p2, p4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v4
  .line 275
    if-nez v3, :L2
    if-eqz v4, :L5
  :L2
  .line 276
    const v4, 0x55f4f6fa
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 291
    invoke-virtual { p2, p3 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L4
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v4
    if-nez v4, :L4
    const/high16 v4, 16384
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    iget v5, p1, Lapp/personal/habits/Habit;->color:I
    invoke-virtual { v2, v4, v5 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
  :L4
  .line 292
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 293
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v4, 16912
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/high16 v5, 16912
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    const/16 v6, 17
    invoke-direct { v2, v4, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 294
    if-nez v3, :L0
  .line 295
    new-instance v1, Lapp/personal/habits/HabitDetailPage$13;
    invoke-direct { v1, p0, p1, p2 }, Lapp/personal/habits/HabitDetailPage$13;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 315
    new-instance v1, Lapp/personal/habits/HabitDetailPage$14;
    invoke-direct { v1, p0, p1, p2 }, Lapp/personal/habits/HabitDetailPage$14;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
    goto :L0
  :L5
  .line 277
    iget-boolean v4, p1, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v4, :L6
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L6
  .line 278
    const v4, -0x4f38
    const/16 v5, 85
    invoke-static { v4, v5 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v4
    invoke-virtual { v2, v4 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 279
    const/high16 v4, 16320
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const v5, -0x4f38
    invoke-virtual { v2, v4, v5 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    goto :L3
  :L6
  .line 280
    invoke-virtual { p1, p2, p5 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v4
    if-eqz v4, :L7
  .line 281
    const/high16 v4, 16320
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const v5, -0x342c18
    const/high16 v6, 16448
    invoke-direct { p0, v6 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v6
    int-to-float v6, v6
    const/high16 v7, 16448
    invoke-direct { p0, v7 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v7
    int-to-float v7, v7
    invoke-virtual { v2, v4, v5, v6, v7 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V
  .line 282
    const v4, -0x342c18
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setTextColor(I)V
    goto/16 :L3
  :L7
  .line 283
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L8
  .line 284
    iget v4, p1, Lapp/personal/habits/Habit;->color:I
    invoke-virtual { v2, v4 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 285
    const v4, -0xf9f5ec
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setTextColor(I)V
    goto/16 :L3
  :L8
  .line 286
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
    const-wide/16 v6, 0
    cmpl-double v4, v4, v6
    if-lez v4, :L9
  .line 287
    iget v4, p1, Lapp/personal/habits/Habit;->color:I
    const/16 v5, 85
    invoke-static { v4, v5 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v4
    invoke-virtual { v2, v4 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    goto/16 :L3
  :L9
  .line 288
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v4
    if-nez v4, :L3
  .line 289
    const v4, 0x55f4f6fa
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setTextColor(I)V
    goto/16 :L3
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 25
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private entries(Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
  .registers 12
  .prologue
    const/4 v7, 0
  .line 188
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "notebook"
    const-string v3, "Entries"
    iget-object v0, p2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 0
  :L0
    iget v4, p2, Lapp/personal/habits/Habit;->color:I
    invoke-static { v4 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v4
    invoke-static { v1, v2, v3, v0, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 189
    iget-object v0, p2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
  .line 190
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "Nothing written yet. Entries you write show up here to look back on."
    const/high16 v2, 16736
    const v3, -0x342c18
    invoke-static { v0, v1, v2, v3, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 191
    const/high16 v1, 16512
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    const/high16 v2, 16640
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    invoke-virtual { v0, v1, v7, v7, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 192
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L1
  .line 214
    return-void
  :L2
  .line 188
    iget-object v0, p2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->size()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 195
    new-instance v2, Ljava/util/ArrayList;
    iget-object v0, p2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 196
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 197
    invoke-virtual { p1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 198
    const/4 v0, 1
    new-array v3, v0, [I
    aput v7, v3, v7
  .line 199
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v5, "Show more"
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v5, v7, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v7
  .line 200
    new-instance v0, Lapp/personal/habits/HabitDetailPage$11;
    move-object v1, p0
    move-object v5, p2
    move-object v6, p3
    invoke-direct/range { v0 .. v7 }, Lapp/personal/habits/HabitDetailPage$11;-><init>(Lapp/personal/habits/HabitDetailPage;Ljava/util/List;[ILandroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Landroid/widget/TextView;)V
  .line 208
    invoke-static { v7, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 209
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 210
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 211
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 212
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 213
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L1
.end method

.method private entryCard(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;)Landroid/view/View;
  .registers 13
  .prologue
    const/high16 v4, 16736
    const/high16 v6, 16704
    const/4 v8, 1
    const/4 v3, 0
  .line 217
    iget-object v0, p1, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0, p2 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Entry;
  .line 218
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 219
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16784
    invoke-static { v1, v2 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 220
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    invoke-direct { p0, v6 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v6 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v6
    invoke-virtual { v5, v1, v2, v4, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 221
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { p2, p3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    const/high16 v4, 16688
    iget v6, p1, Lapp/personal/habits/Habit;->color:I
    invoke-static { v6 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v6
    invoke-static { v1, v2, v4, v6, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 222
    const v2, 1034147594
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 223
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 224
    iget-object v1, v0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p1, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v1
    iget-object v1, v1, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
    array-length v1, v1
    if-le v1, v8, :L0
  .line 225
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    const/high16 v4, 16712
    const v6, -0x342c18
    invoke-static { v1, v2, v4, v6, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 226
    const/high16 v2, 16384
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    invoke-virtual { v1, v3, v2, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 227
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 229
    iget-object v1, p1, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    invoke-static { v1 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move v2, v3
  :L1
  .line 230
    iget-object v1, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v2, v1, :L6
  .line 231
    iget-object v1, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 232
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L3
  :L2
  .line 230
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L1
  :L3
  .line 233
    iget-object v4, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-le v4, v8, :L5
    const-string v4, "\u2022 "
  :L4
  .line 234
    iget-object v6, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v4, 16752
    const v7, -0xb0906
    invoke-static { v6, v1, v4, v7, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 235
    const/4 v4, 0
    const v6, 1066192077
    invoke-virtual { v1, v4, v6 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 236
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    invoke-virtual { v1, v3, v4, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 237
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L2
  :L5
  .line 233
    const-string v4, ""
    goto :L4
  :L6
  .line 239
    new-instance v0, Lapp/personal/habits/HabitDetailPage$12;
    invoke-direct { v0, p0, p1, p2 }, Lapp/personal/habits/HabitDetailPage$12;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-static { v5, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 242
    return-object v5
.end method

.method private tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
  .registers 10
  .prologue
    const/high16 v3, 16736
    const/high16 v4, 16704
  .line 253
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 254
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 255
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16784
    invoke-static { v1, v2 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 256
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16832
    invoke-static { p3 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v3
    const/4 v4, 0
    invoke-static { v1, p2, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 257
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 258
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 259
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { p1 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 16680
    const v4, -0x342c18
    const/4 v5, 1
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 260
    const v2, 1034147594
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 261
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 262
    return-object v0
.end method

.method private tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
  .registers 4
  .prologue
    const/high16 v1, 16544
  .line 246
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
  .line 247
    if-eqz p1, :L1
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  :L0
  .line 249
    return-object v0
  :L1
  .line 248
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    goto :L0
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
  .registers 16
  .prologue
  .line 29
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 30
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v8
  .line 31
    iget-object v0, p3, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->shownFor:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 32
    iget-object v0, p3, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iput-object v0, p0, Lapp/personal/habits/HabitDetailPage;->shownFor:Ljava/lang/String;
  .line 33
    invoke-static { }, Lapp/personal/habits/Clock;->month()Ljava/time/YearMonth;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
  :L0
  .line 37
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 38
    const/high16 v0, 16768
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v0
    const/high16 v1, 16768
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    const/high16 v2, 16768
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/high16 v3, 16768
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v3
    invoke-virtual { v6, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 39
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 40
    new-instance v9, Lapp/personal/habits/Ring$RingView;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v9, v0 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 41
    invoke-static { p3, v7, v8 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v0
    invoke-virtual { v9, v0 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 42
    const/high16 v0, 17032
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v0
    const/high16 v1, 17032
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 43
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 44
    const/high16 v0, 16768
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v0
    const/4 v1, 0
    const/4 v2, 0
    const/4 v4, 0
    invoke-virtual { v3, v0, v1, v2, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 45
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { p3, v7, v8 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v1
    const/high16 v2, 16736
    const v4, -0xb0906
    const/4 v5, 0
    invoke-static { v0, v1, v2, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v10
  .line 46
    invoke-virtual { v3, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 47
    iget v0, p3, Lapp/personal/habits/Habit;->tod:I
    invoke-static { v0 }, Lapp/personal/habits/Habit;->todName(I)Ljava/lang/String;
    move-result-object v2
  .line 48
    iget-object v0, p3, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L43
  .line 49
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
  .line 50
    const/4 v0, 0
    move v1, v0
  :L1
    iget-object v0, p3, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 51
    if-lez v1, :L2
    const-string v0, ", "
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 52
    iget-object v5, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p3, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-static { v5, v0 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 50
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L3
  .line 54
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "  \u00b7  \ue002 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v0, p3, Lapp/personal/habits/Habit;->nag:I
    if-lez v0, :L12
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, " (repeats every "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p3, Lapp/personal/habits/Habit;->nag:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "m)"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L5
  .line 56
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16704
    const v4, -0x342c18
    const/4 v5, 0
    invoke-static { v1, v0, v2, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 57
    const/4 v1, 0
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v0, v1, v2, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 58
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 59
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 60
    new-instance v0, Lapp/personal/habits/HabitDetailPage$1;
    invoke-direct { v0, p0, p3, v9, v10 }, Lapp/personal/habits/HabitDetailPage$1;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
    invoke-static { v9, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 63
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/high16 v3, 16512
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v3
    const/4 v4, 0
    const/high16 v5, 16672
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 64
    iget-wide v0, p3, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L6
  .line 65
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Lapp/personal/habits/HabitDetailPage$2;
    invoke-direct { v1, p0, p3, v9, v10 }, Lapp/personal/habits/HabitDetailPage$2;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->addTicker(Ljava/lang/Runnable;)V
  :L6
  .line 78
    invoke-virtual { p3, v7, v8 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v0
    invoke-virtual { p3, v7, v8 }, Lapp/personal/habits/Habit;->best(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v1
    invoke-virtual { p3, v7, v8 }, Lapp/personal/habits/Habit;->rate(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v2
  .line 79
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 80
    const-string v3, "Current streak"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { p3, v0 }, Lapp/personal/habits/Habit;->unit(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iget v4, p3, Lapp/personal/habits/Habit;->color:I
    invoke-direct { p0, v3, v0, v4 }, Lapp/personal/habits/HabitDetailPage;->tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    const/4 v3, 1
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v6, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 81
    const-string v0, "Best streak"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { p3, v1 }, Lapp/personal/habits/Habit;->unit(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget v3, p3, Lapp/personal/habits/Habit;->color:I
    invoke-direct { p0, v0, v1, v3 }, Lapp/personal/habits/HabitDetailPage;->tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 82
    invoke-virtual { p3 }, Lapp/personal/habits/Habit;->weekly()Z
    move-result v0
    if-eqz v0, :L13
    const-string v0, "Last 12 weeks"
    move-object v1, v0
  :L7
    if-gez v2, :L14
    const-string v0, "\u2013"
  :L8
    iget v2, p3, Lapp/personal/habits/Habit;->color:I
    invoke-direct { p0, v1, v0, v2 }, Lapp/personal/habits/HabitDetailPage;->tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 1
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v9, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 83
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L15
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L15
    const-string v0, "Total"
    invoke-virtual { p3 }, Lapp/personal/habits/Habit;->total()D
    move-result-wide v2
    invoke-virtual { p3, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    iget v2, p3, Lapp/personal/habits/Habit;->color:I
    invoke-direct { p0, v0, v1, v2 }, Lapp/personal/habits/HabitDetailPage;->tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v9, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L9
  .line 85
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16672
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 86
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16704
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 89
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 90
    const/high16 v0, 16704
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v0
    const/high16 v1, 16704
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v1
    const/high16 v2, 16704
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/high16 v3, 16736
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v3
    invoke-virtual { v9, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 91
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 92
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 93
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "chevron-left"
    const v2, -0xb0906
    const/16 v3, 36
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v1
  .line 94
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    invoke-static { }, Lapp/personal/habits/Clock;->month()Ljava/time/YearMonth;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/time/YearMonth;->isBefore(Ljava/time/YearMonth;)Z
    move-result v2
  .line 95
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "chevron-right"
    if-eqz v2, :L18
    const v0, -0xb0906
  :L10
    const/16 v5, 36
    const/4 v10, 0
    invoke-static { v3, v4, v0, v5, v10 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v0
  .line 96
    iget-object v3, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    const-string v5, "MMMM yyyy"
    invoke-static { v5 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/time/YearMonth;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16704
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v11, 1
    invoke-static { v3, v4, v5, v10, v11 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 97
    const v4, 1034147594
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 98
    const/16 v4, 17
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 99
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 100
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v6, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 101
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 102
    new-instance v3, Lapp/personal/habits/HabitDetailPage$3;
    invoke-direct { v3, p0 }, Lapp/personal/habits/HabitDetailPage$3;-><init>(Lapp/personal/habits/HabitDetailPage;)V
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 105
    new-instance v1, Lapp/personal/habits/HabitDetailPage$4;
    invoke-direct { v1, p0, v2 }, Lapp/personal/habits/HabitDetailPage$4;-><init>(Lapp/personal/habits/HabitDetailPage;Z)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 110
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16640
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v9, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 112
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 113
    const/4 v0, 0
  :L11
    const/4 v1, 7
    if-ge v0, v1, :L19
  .line 114
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, p2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    int-to-long v4, v0
    invoke-virtual { v2, v4, v5 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/Habit;->dayName(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/U;->short1(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 16704
    const v4, -0x342c18
    const/4 v5, 1
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 115
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 116
    const/high16 v2, 16256
    invoke-static { v2 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v6, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    add-int/lit8 v0, v0, 1
    goto :L11
  :L12
  .line 54
    const-string v0, ""
    goto/16 :L4
  :L13
  .line 82
    const-string v0, "Last 30 days"
    move-object v1, v0
    goto/16 :L7
  :L14
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "%"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L8
  :L15
  .line 84
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L17
    const-string v0, "Days clean"
  :L16
    invoke-virtual { p3, v7 }, Lapp/personal/habits/Habit;->daysDone(Ljava/time/LocalDate;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    iget v2, p3, Lapp/personal/habits/Habit;->color:I
    invoke-direct { p0, v0, v1, v2 }, Lapp/personal/habits/HabitDetailPage;->tile(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitDetailPage;->tileLp(Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v9, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L9
  :L17
    const-string v0, "Days done"
    goto :L16
  :L18
  .line 95
    const v0, 0x66f4f6fa
    goto/16 :L10
  :L19
  .line 118
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16512
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v9, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 120
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;
    move-result-object v0
    invoke-static { v0, v8 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v2
  .line 121
    invoke-virtual { p3, v7 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v4
  :L20
  .line 122
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->month:Ljava/time/YearMonth;
    invoke-virtual { v0 }, Ljava/time/YearMonth;->atEndOfMonth()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v0
    if-nez v0, :L23
  .line 123
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v10
  .line 124
    const/4 v0, 0
    move v6, v0
  :L21
    const/4 v0, 7
    if-ge v6, v0, :L22
    move-object v0, p0
    move-object v1, p3
    move-object v3, v7
    move-object v5, v8
  .line 125
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/HabitDetailPage;->dayCell(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Landroid/view/View;
    move-result-object v0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0
    const/high16 v5, 16944
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    const/high16 v11, 16256
    invoke-direct { v1, v3, v5, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v10, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 126
    const-wide/16 v0, 1
    invoke-virtual { v2, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v2
  .line 124
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L21
  :L22
  .line 128
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L20
  :L23
  .line 130
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L34
    const-string v0, "Tap a day to read or write that entry \u00b7 long-press to skip"
  :L24
  .line 134
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16704
    const v3, -0x342c18
    const/4 v4, 0
    invoke-static { v1, v0, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 135
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 136
    const/4 v1, 0
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 137
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 138
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16768
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 141
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 142
    const/16 v0, 17
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 143
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L26
  .line 144
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v0, p3, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0, v7 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L39
    const-string v0, "Edit today"
  :L25
    const/4 v3, 1
    iget v4, p3, Lapp/personal/habits/Habit;->color:I
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 145
    new-instance v0, Lapp/personal/habits/HabitDetailPage$5;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$5;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 148
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L26
  .line 150
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v0, :L27
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 2
    if-ne v0, v1, :L27
    iget-wide v0, p3, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L27
  .line 151
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v2, "Breathe now"
    const/4 v3, 1
    iget v4, p3, Lapp/personal/habits/Habit;->color:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 152
    new-instance v0, Lapp/personal/habits/HabitDetailPage$6;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$6;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 155
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L27
  .line 157
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 2
    if-ne v0, v1, :L29
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L29
  .line 158
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-wide v4, p3, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v8, 0
    cmp-long v0, v4, v8
    if-lez v0, :L40
    const-string v0, "Stop timer"
  :L28
    const/4 v3, 1
    iget v4, p3, Lapp/personal/habits/Habit;->color:I
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 159
    new-instance v0, Lapp/personal/habits/HabitDetailPage$7;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$7;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 162
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L29
  .line 164
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L31
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L31
  .line 165
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    const/4 v3, 2
    if-ne v0, v3, :L41
    const-string v0, "Add time"
  :L30
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 166
    new-instance v0, Lapp/personal/habits/HabitDetailPage$8;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$8;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 169
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L31
  .line 171
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v0, p3, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, v7 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L42
    const-string v0, "Unskip today"
  :L32
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 172
    new-instance v0, Lapp/personal/habits/HabitDetailPage$9;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$9;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 175
    iget-object v0, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitDetailPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v2, "Delete"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v9
  .line 176
    const v0, -0x4f38
    invoke-virtual { v9, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 177
    new-instance v0, Lapp/personal/habits/HabitDetailPage$10;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/HabitDetailPage$10;-><init>(Lapp/personal/habits/HabitDetailPage;Lapp/personal/habits/Habit;)V
    invoke-static { v9, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 180
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 181
    const/4 v0, -2
    const/4 v1, -2
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitDetailPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 182
    invoke-virtual { p1, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 183
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L33
    invoke-direct { p0, p1, p3, v7 }, Lapp/personal/habits/HabitDetailPage;->entries(Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
  :L33
  .line 184
    return-void
  :L34
  .line 131
    iget-boolean v0, p3, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L35
    const-string v0, "Tap a day to log or clear a slip \u00b7 long-press to skip"
    goto/16 :L24
  :L35
  .line 132
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    if-nez v0, :L36
    const-string v0, "Tap a day to change it \u00b7 long-press to skip it"
    goto/16 :L24
  :L36
  .line 133
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Tap a day to enter "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v0, p3, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 2
    if-ne v0, v2, :L38
    const-string v0, "time"
  :L37
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " \u00b7 long-press to skip"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L24
  :L38
    const-string v0, "an amount"
    goto :L37
  :L39
  .line 144
    const-string v0, "Write today"
    goto/16 :L25
  :L40
  .line 158
    const-string v0, "Start timer"
    goto/16 :L28
  :L41
  .line 165
    const-string v0, "Log"
    goto/16 :L30
  :L42
  .line 171
    const-string v0, "Skip today"
    goto/16 :L32
  :L43
    move-object v0, v2
    goto/16 :L5
.end method
