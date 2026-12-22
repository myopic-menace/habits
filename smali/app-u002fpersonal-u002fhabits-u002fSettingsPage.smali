.class final Lapp/personal/habits/SettingsPage;
.super Ljava/lang/Object;
.source "SettingsPage.java"

.field private final a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
  .line 19
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 14
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method static synthetic access$100(Lapp/personal/habits/SettingsPage;Ljava/time/DayOfWeek;)V
  .registers 2
  .prologue
  .line 14
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->setWeek(Ljava/time/DayOfWeek;)V
    return-void
.end method

.method static synthetic access$200(Lapp/personal/habits/SettingsPage;Ljava/util/List;Ljava/time/LocalDate;)V
  .registers 3
  .prologue
  .line 14
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/SettingsPage;->pickDrill(Ljava/util/List;Ljava/time/LocalDate;)V
    return-void
.end method

.method private button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
  .registers 7
  .prologue
  .line 345
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, p1, p2, v2 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v0
  .line 346
    invoke-static { v0, p3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 347
    return-object v0
.end method

.method private varargs buttons([Landroid/widget/TextView;)Landroid/view/View;
  .registers 13
  .prologue
    const/4 v0, -2
    const/4 v2, 0
  .line 351
    new-instance v7, Landroid/widget/HorizontalScrollView;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v7, v1 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 352
    invoke-virtual { v7, v2 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 353
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 354
    const/high16 v1, 16704
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v1
    invoke-virtual { v8, v2, v1, v2, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 355
    array-length v9, p1
    move v6, v2
  :L0
    if-ge v6, v9, :L1
    aget-object v10, p1, v6
    const/high16 v1, 16640
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    move v1, v0
    move v3, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v8, v10, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v1, v6, 1
    move v6, v1
    goto :L0
  :L1
  .line 356
    invoke-virtual { v7, v8 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 357
    return-object v7
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 22
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private drills(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)V
  .registers 15
  .prologue
  .line 246
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 247
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    const/4 v2, 2
    new-array v2, v2, [Ljava/time/LocalDate;
    const/4 v3, 0
    const/4 v4, 0
    aget-object v4, v0, v4
    aput-object v4, v2, v3
    const/4 v3, 1
    const/4 v4, 1
    aget-object v0, v0, v4
    aput-object v0, v2, v3
    invoke-interface { v5, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 248
    new-instance v0, Lapp/personal/habits/SettingsPage$18;
    invoke-direct { v0, p0 }, Lapp/personal/habits/SettingsPage$18;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-static { v5, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 251
    const-string v0, "Add your drill dates once. On those days, habits you've marked \"Pause on drill days\" are paused without breaking streaks, and your mood check-in is tagged \"Drill\"."
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->note(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 253
    const/4 v0, 0
  .line 254
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v1, v0
  :L2
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
  .line 255
    const/4 v2, 1
    aget-object v2, v0, v2
    const-wide/16 v8, 14
    invoke-virtual { p3, v8, v9 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v2
    if-nez v2, :L2
  .line 256
    add-int/lit8 v1, v1, 1
  .line 257
    iget-object v2, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 258
    const/4 v2, 0
    const/high16 v3, 16672
    invoke-direct { p0, v3 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v3
    const/4 v4, 0
    const/4 v8, 0
    invoke-virtual { v7, v2, v3, v4, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 259
    const/4 v2, 0
    aget-object v2, v0, v2
    const/4 v3, 1
    aget-object v3, v0, v3
    invoke-virtual { v2, v3 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L7
    const/4 v2, 0
    aget-object v2, v0, v2
    invoke-static { v2, p3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v2
  :L3
  .line 260
    const/4 v3, 0
    aget-object v3, v0, v3
    invoke-virtual { p3, v3 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L8
    const/4 v3, 1
    aget-object v3, v0, v3
    invoke-virtual { p3, v3 }, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v3
    if-nez v3, :L8
    const/4 v3, 1
  :L4
  .line 261
    iget-object v8, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    if-eqz v3, :L9
    const-string v4, "  \u00b7  now"
  :L5
    invoke-virtual { v9, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    const/high16 v10, 16752
    if-eqz v3, :L10
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
  :L6
    invoke-static { v8, v9, v10, v4, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v7, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 262
    iget-object v3, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "x"
    const v8, -0x342c18
    const/16 v9, 34
    const/4 v10, 0
    invoke-static { v3, v4, v8, v9, v10 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v3
  .line 263
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Remove "
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 264
    new-instance v2, Lapp/personal/habits/SettingsPage$19;
    invoke-direct { v2, p0, v5, v0 }, Lapp/personal/habits/SettingsPage$19;-><init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;[Ljava/time/LocalDate;)V
    invoke-static { v3, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 271
    invoke-virtual { v7, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 272
    invoke-virtual { p1, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L2
  :L7
  .line 259
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v3, 0
    aget-object v3, v0, v3
    invoke-static { v3, p3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " \u2013 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v3, 1
    aget-object v3, v0, v3
    invoke-static { v3, p3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto/16 :L3
  :L8
  .line 260
    const/4 v3, 0
    goto/16 :L4
  :L9
  .line 261
    const-string v4, ""
    goto :L5
  :L10
    const v4, -0xb0906
    goto :L6
  :L11
  .line 274
    if-nez v1, :L12
  .line 275
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "None coming up."
    const/high16 v2, 16736
    const v3, -0x342c18
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 276
    const/4 v1, 0
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 277
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L12
  .line 279
    const/4 v0, 1
    new-array v0, v0, [Landroid/widget/TextView;
    const/4 v1, 0
    const-string v2, "Add a drill weekend"
    const/4 v3, 1
    new-instance v4, Lapp/personal/habits/SettingsPage$20;
    invoke-direct { v4, p0, v5, p3 }, Lapp/personal/habits/SettingsPage$20;-><init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;Ljava/time/LocalDate;)V
    invoke-direct { p0, v2, v3, v4 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v2
    aput-object v2, v0, v1
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 282
    return-void
.end method

.method private line(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
  .registers 11
  .prologue
    const/4 v6, 0
  .line 329
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 330
    const/16 v1, 48
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 331
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v3, 22
    invoke-static { v1, p1, v2, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
  .line 332
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 333
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 334
    const/high16 v2, 16704
    invoke-direct { p0, v2 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v6, v6, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 335
    iget-object v2, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16752
    const v4, -0xb0906
    const/4 v5, 1
    invoke-static { v2, p2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 336
    iget-object v2, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16712
    const v4, -0x342c18
    invoke-static { v2, p3, v3, v4, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 337
    const/4 v3, 0
    const v4, 1066611507
    invoke-virtual { v2, v3, v4 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 338
    const/high16 v3, 16448
    invoke-direct { p0, v3 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v3
    invoke-virtual { v2, v6, v3, v6, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 339
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 340
    const/high16 v2, 16256
    invoke-static { v2 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 341
    return-object v0
.end method

.method private note(Ljava/lang/String;)Landroid/widget/TextView;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 322
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16704
    const v2, -0x342c18
    invoke-static { v0, p1, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 323
    const/4 v1, 0
    const v2, 1066611507
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 324
    const/high16 v1, 16672
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v1
    invoke-virtual { v0, v3, v1, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 325
    return-object v0
.end method

.method private pickDrill(Ljava/util/List;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<[",
      "Ljava/time/LocalDate;",
      ">;",
      "Ljava/time/LocalDate;",
      ")V"
    }
  .end annotation
  .registers 9
  .prologue
  .line 286
    sget-object v0, Ljava/time/DayOfWeek;->SATURDAY:Ljava/time/DayOfWeek;
    invoke-static { v0 }, Ljava/time/temporal/TemporalAdjusters;->nextOrSame(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/time/LocalDate;->with(Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDate;
    move-result-object v5
  .line 287
    new-instance v0, Landroid/app/DatePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/SettingsPage$21;
    invoke-direct { v2, p0, p1 }, Lapp/personal/habits/SettingsPage$21;-><init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;)V
  .line 302
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getYear()I
    move-result v3
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getMonthValue()I
    move-result v4
    add-int/lit8 v4, v4, -1
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V
    invoke-virtual { v0 }, Landroid/app/DatePickerDialog;->show()V
  .line 303
    return-void
.end method

.method private section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
  .registers 9
  .prologue
    const/high16 v3, 16768
    const/high16 v4, 16736
    const/4 v2, 0
  .line 314
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 315
    invoke-direct { p0, v3 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v0
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v1
    invoke-direct { p0, v3 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    invoke-virtual { v6, v0, v1, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 316
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 317
    const/4 v0, -1
    const/4 v1, -2
    const/high16 v3, 16576
    invoke-direct { p0, v3 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 318
    return-object v6
.end method

.method private setWeek(Ljava/time/DayOfWeek;)V
  .registers 4
  .prologue
  .line 306
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 307
    iget-object v1, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    if-ne v1, p1, :L1
  :L0
  .line 311
    return-void
  :L1
  .line 308
    iput-object p1, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
  .line 309
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 310
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 16
  .prologue
  .line 27
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "palette"
    const-string v2, "Accent"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 28
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 29
    new-instance v8, Landroid/widget/HorizontalScrollView;
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v8, v0 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 30
    const/4 v0, 0
    invoke-virtual { v8, v0 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 31
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 32
    const/4 v0, 0
    move v6, v0
  :L0
    sget-object v0, Lapp/personal/habits/Glass;->ACCENTS:[Ljava/lang/String;
    array-length v0, v0
    if-ge v6, v0, :L5
  .line 33
    sget-object v0, Lapp/personal/habits/Glass;->ACCENTS:[Ljava/lang/String;
    aget-object v1, v0, v6
  .line 34
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v1 }, Lapp/personal/habits/Glass;->accentColor(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
  .line 35
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
  .line 36
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v10
  .line 37
    const/high16 v0, 16704
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v0
    const/high16 v4, 16640
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    const/high16 v5, 16736
    invoke-direct { p0, v5 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v5
    const/high16 v11, 16640
    invoke-direct { p0, v11 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v11
    invoke-virtual { v10, v0, v4, v5, v11 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 38
    if-eqz v3, :L3
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16800
    invoke-static { v0, v2, v4 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
    invoke-virtual { v10, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 39
    new-instance v0, Landroid/view/View;
    iget-object v4, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v0, v4 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 40
    invoke-static { v2 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual { v0, v4 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 41
    const/high16 v4, 16736
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    const/high16 v5, 16736
    invoke-direct { p0, v5 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v5
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v10, v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 42
    iget-object v4, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    sget-object v0, Lapp/personal/habits/Glass;->ACCENT_NAMES:[Ljava/lang/String;
    aget-object v5, v0, v6
    const/high16 v11, 16736
    if-eqz v3, :L4
    invoke-static { v2 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L2
    const/4 v2, 1
    invoke-static { v4, v5, v11, v0, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 43
    const/high16 v2, 16640
    invoke-direct { p0, v2 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v0, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 44
    invoke-virtual { v10, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 45
    new-instance v0, Lapp/personal/habits/SettingsPage$1;
    invoke-direct { v0, p0, v1 }, Lapp/personal/habits/SettingsPage$1;-><init>(Lapp/personal/habits/SettingsPage;Ljava/lang/String;)V
    invoke-static { v10, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 57
    const/4 v0, -2
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/high16 v4, 16640
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v9, v10, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 32
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto/16 :L0
  :L3
  .line 38
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const v4, 0x14ffffff
    const v5, 0x21ffffff
    const/high16 v11, 16800
    invoke-static { v0, v4, v5, v11 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
  :L4
  .line 42
    const v0, -0xb0906
    goto :L2
  :L5
  .line 59
    invoke-virtual { v8, v9 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 60
    invoke-virtual { v7, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 61
    const-string v0, "Colors the app, dialogs and widgets. Habit and list colors stay as you set them."
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->note(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 64
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "cloud-upload"
    const-string v2, "Auto-backup"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 65
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 66
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->folderName(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
  .line 67
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 68
    if-nez v1, :L11
  .line 69
    const-string v0, "folder-off"
    const-string v1, "Off"
    const-string v3, "Back up every night to a folder you choose, keeping the last 14 days. Pick a folder that survives reinstalling, like Documents."
    invoke-direct { p0, v0, v1, v3 }, Lapp/personal/habits/SettingsPage;->line(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 71
    const/4 v0, 1
    new-array v0, v0, [Landroid/widget/TextView;
    const/4 v1, 0
    const-string v3, "Choose folder"
    const/4 v4, 1
    new-instance v5, Lapp/personal/habits/SettingsPage$2;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$2;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v1
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L6
  .line 106
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "markdown"
    const-string v2, "Journal file for Obsidian"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 107
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 108
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->folderName(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
  .line 109
    if-nez v2, :L18
  .line 110
    const-string v0, "file-text"
    const-string v2, "Off"
    const-string v3, "Keeps one Markdown file, \"Habits Journal.md\", in a folder you pick (like your Obsidian vault). Each day adds a section: mood, gratitude, the wind-down, habits and what you checked off. It keeps growing until you start it over, so you can hand the whole thing to an AI for advice."
    invoke-direct { p0, v0, v2, v3 }, Lapp/personal/habits/SettingsPage;->line(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 113
    const/4 v0, 1
    new-array v0, v0, [Landroid/widget/TextView;
    const/4 v2, 0
    const-string v3, "Choose folder"
    const/4 v4, 1
    new-instance v5, Lapp/personal/habits/SettingsPage$6;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$6;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L7
  .line 169
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "moon"
    const-string v2, "When a new day starts"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 170
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 171
    const-string v0, "Checking something off before this time still counts for the day before, so a late-night wind-down or habit lands on the right day."
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->note(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 173
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 174
    const/4 v0, 0
    const/high16 v1, 16672
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
    invoke-virtual { v9, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 175
    const/4 v0, 5
    new-array v10, v0, [I
    fill-array-data v10, :L36
  .line 176
    array-length v11, v10
    const/4 v0, 0
    move v6, v0
  :L8
    if-ge v6, v11, :L27
    aget v2, v10, v6
  .line 177
    iget-object v3, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    if-nez v2, :L25
    const-string v0, "Midnight"
  :L9
    iget v1, p2, Lapp/personal/habits/Store$Data;->dayStart:I
    if-ne v1, v2, :L26
    const/4 v1, 1
  :L10
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v0, v1, v5 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v12
  .line 178
    new-instance v0, Lapp/personal/habits/SettingsPage$12;
    invoke-direct { v0, p0, v2 }, Lapp/personal/habits/SettingsPage$12;-><init>(Lapp/personal/habits/SettingsPage;I)V
    invoke-static { v12, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 184
    const/4 v0, -2
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/high16 v4, 16640
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v9, v12, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 176
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L8
  :L11
  .line 75
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/AutoBackup;->lastBackup(Landroid/content/Context;)J
    move-result-wide v4
  .line 76
    const-wide/16 v8, 0
    cmp-long v0, v4, v8
    if-nez v0, :L14
    const-string v0, "not yet"
  :L12
  .line 79
    iget-object v3, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/AutoBackup;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v3
  .line 80
    const-string v4, "folder"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Daily to "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v3, :L17
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "\ue00a "
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "\n"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L13
    invoke-virtual { v6, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "Last backup: "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " \u00b7 keeps "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 14
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v4, v5, v0 }, Lapp/personal/habits/SettingsPage;->line(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 82
    const/4 v0, 3
    new-array v0, v0, [Landroid/widget/TextView;
    const/4 v1, 0
    const-string v3, "Back up now"
    const/4 v4, 1
    new-instance v5, Lapp/personal/habits/SettingsPage$3;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$3;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 83
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v1
    const/4 v1, 1
    const-string v3, "Change folder"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$4;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$4;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 94
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v1
    const/4 v1, 2
    const-string v3, "Turn off"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$5;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$5;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 97
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v1
  .line 82
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L6
  :L14
  .line 77
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 76
    invoke-static { v4, v5 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v3
    invoke-static { v3, v7 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " at "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 77
    invoke-static { v4, v5 }, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;
    move-result-object v0
    invoke-static { }, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/ZonedDateTime;->toLocalTime()Ljava/time/LocalTime;
    move-result-object v4
  .line 78
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L16
    const-string v0, "H:mm"
  :L15
    invoke-static { v0 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/time/LocalTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L12
  :L16
    const-string v0, "h:mm a"
    goto :L15
  :L17
  .line 80
    const-string v1, ""
    goto/16 :L13
  :L18
  .line 117
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->lastExport(Landroid/content/Context;)J
    move-result-wide v4
  .line 118
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->lastError(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  .line 119
    iget-object v3, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/Obsidian;->since(Landroid/content/Context;)Ljava/time/LocalDate;
    move-result-object v3
  .line 120
    const-string v6, "file-text"
    const-string v8, "Habits Journal.md"
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct { v9 }, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v0, :L22
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, "\ue00a "
    invoke-virtual { v10, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    invoke-virtual { v10, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v10, "\n"
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L19
    invoke-virtual { v9, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v9, "In "
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " \u00b7 updated "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 121
    const-wide/16 v10, 0
    cmp-long v0, v4, v10
    if-nez v0, :L23
    const-string v0, "not yet"
  :L20
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 122
    if-eqz v3, :L24
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, " \u00b7 since "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v3, v7 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L21
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "\nUpdates when you finish the wind-down, when you close the app, and overnight."
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 120
    invoke-direct { p0, v6, v8, v0 }, Lapp/personal/habits/SettingsPage;->line(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 124
    const/4 v0, 5
    new-array v0, v0, [Landroid/widget/TextView;
    const/4 v2, 0
    const-string v3, "Update now"
    const/4 v4, 1
    new-instance v5, Lapp/personal/habits/SettingsPage$7;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$7;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 125
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
    const/4 v2, 1
    const-string v3, "Start over"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$8;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$8;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 135
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
    const/4 v2, 2
    const-string v3, "Rebuild with all history"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$9;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$9;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 147
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
    const/4 v2, 3
    const-string v3, "Change folder"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$10;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$10;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 157
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
    const/4 v2, 4
    const-string v3, "Turn off"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$11;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$11;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 160
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v0, v2
  .line 124
    invoke-direct { p0, v0 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L7
  :L22
  .line 120
    const-string v0, ""
    goto/16 :L19
  :L23
  .line 121
    invoke-static { v4, v5 }, Lapp/personal/habits/Clock;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    goto/16 :L20
  :L24
  .line 122
    const-string v0, " \u00b7 all history"
    goto :L21
  :L25
  .line 177
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L9
  :L26
    const/4 v1, 0
    goto/16 :L10
  :L27
  .line 186
    new-instance v0, Landroid/widget/HorizontalScrollView;
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v0, v1 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 187
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 188
    invoke-virtual { v0, v9 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 189
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 192
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "military-rank"
    const-string v2, "Drill days"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 193
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 194
    invoke-direct { p0, v0, p2, v7 }, Lapp/personal/habits/SettingsPage;->drills(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)V
  .line 197
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "calendar"
    const-string v2, "Habits"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 198
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 199
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 200
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "Weeks start on"
    const/high16 v2, 16752
    const v3, -0xb0906
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v7, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 201
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Sunday"
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    sget-object v4, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    if-ne v0, v4, :L32
    const/4 v0, 1
  :L28
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v3, v0, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 202
    iget-object v1, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Monday"
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    sget-object v4, Ljava/time/DayOfWeek;->MONDAY:Ljava/time/DayOfWeek;
    if-ne v0, v4, :L33
    const/4 v0, 1
  :L29
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v2, v3, v0, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v9
  .line 203
    new-instance v0, Lapp/personal/habits/SettingsPage$13;
    invoke-direct { v0, p0 }, Lapp/personal/habits/SettingsPage$13;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-static { v8, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 204
    new-instance v0, Lapp/personal/habits/SettingsPage$14;
    invoke-direct { v0, p0 }, Lapp/personal/habits/SettingsPage$14;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-static { v9, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 205
    const/4 v0, -2
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/high16 v4, 16640
    invoke-direct { p0, v4 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v7, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    invoke-virtual { v7, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 207
    invoke-virtual { v6, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 208
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 209
    const/4 v0, 0
    const/high16 v2, 16736
    invoke-direct { p0, v2 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 210
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 211
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "Vacation mode"
    const/high16 v4, 16752
    const v5, -0xb0906
    const/4 v7, 0
    invoke-static { v0, v3, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 212
    iget-object v3, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v0
    if-eqz v0, :L34
    const-string v0, "On: streaks are paused"
  :L30
    const/high16 v4, 16704
    const v5, -0x342c18
    const/4 v7, 0
    invoke-static { v3, v0, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 213
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 214
    iget-object v2, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v0
    if-eqz v0, :L35
    const-string v0, "End"
  :L31
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v4
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v2, v3, v0, v4, v5 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v0
  .line 215
    new-instance v2, Lapp/personal/habits/SettingsPage$15;
    invoke-direct { v2, p0 }, Lapp/personal/habits/SettingsPage$15;-><init>(Lapp/personal/habits/SettingsPage;)V
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 223
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 224
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 227
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "database"
    const-string v2, "Your data"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 228
    invoke-direct { p0, p1 }, Lapp/personal/habits/SettingsPage;->section(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 229
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p2, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " habits \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " tasks \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p2, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " lists"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->note(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 230
    const/4 v1, 2
    new-array v1, v1, [Landroid/widget/TextView;
    const/4 v2, 0
    const-string v3, "Save a backup\u2026"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$16;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$16;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 231
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 1
    const-string v3, "Restore\u2026"
    const/4 v4, 0
    new-instance v5, Lapp/personal/habits/SettingsPage$17;
    invoke-direct { v5, p0 }, Lapp/personal/habits/SettingsPage$17;-><init>(Lapp/personal/habits/SettingsPage;)V
  .line 234
    invoke-direct { p0, v3, v4, v5 }, Lapp/personal/habits/SettingsPage;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v3
    aput-object v3, v1, v2
  .line 230
    invoke-direct { p0, v1 }, Lapp/personal/habits/SettingsPage;->buttons([Landroid/widget/TextView;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 238
    iget-object v0, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Habits "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/SettingsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v2 }, Lapp/personal/habits/MainActivity;->versionName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " \u00b7 icons by Tabler Icons (MIT)"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v2, 16704
    const v3, -0x342c18
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 239
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 240
    const/4 v1, 0
    const/high16 v2, 16784
    invoke-direct { p0, v2 }, Lapp/personal/habits/SettingsPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 241
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 242
    return-void
  :L32
  .line 201
    const/4 v0, 0
    goto/16 :L28
  :L33
  .line 202
    const/4 v0, 0
    goto/16 :L29
  :L34
  .line 212
    const-string v0, "Pause every streak while you're away"
    goto/16 :L30
  :L35
  .line 214
    const-string v0, "Start"
    goto/16 :L31
  .line 175
  :L36
  .array-data 4
    0t 0t 0t 0t
    120t 0t 0t 0t
    -76t 0t 0t 0t
    -16t 0t 0t 0t
    44t 1t 0t 0t
  .end array-data
.end method
