.class final Lapp/personal/habits/MindDialogs;
.super Ljava/lang/Object;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/MindDialogs$Chart;
  }
.end annotation

.field private final static RND:Ljava/util/Random;

.field private final static WRAP:Landroid/view/ViewGroup$LayoutParams;

.method static constructor <clinit>()V
  .registers 2
  .prologue
    const/4 v1, -2
  .line 32
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v0, v1, v1 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    sput-object v0, Lapp/personal/habits/MindDialogs;->WRAP:Landroid/view/ViewGroup$LayoutParams;
  .line 226
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    sput-object v0, Lapp/personal/habits/MindDialogs;->RND:Ljava/util/Random;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()Landroid/view/ViewGroup$LayoutParams;
  .registers 1
  .prologue
  .line 29
    sget-object v0, Lapp/personal/habits/MindDialogs;->WRAP:Landroid/view/ViewGroup$LayoutParams;
    return-object v0
.end method

.method static synthetic access$100()Ljava/util/Random;
  .registers 1
  .prologue
  .line 29
    sget-object v0, Lapp/personal/habits/MindDialogs;->RND:Ljava/util/Random;
    return-object v0
.end method

.method static addWin(Lapp/personal/habits/MainActivity;)V
  .registers 8
  .prologue
    const/4 v6, 0
    const/high16 v4, 16816
    const/4 v5, 0
  .line 196
    new-instance v0, Landroid/widget/EditText;
    invoke-direct { v0, p0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 197
    const-string v1, "e.g. Finished the forms, cat slept on me"
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 198
    const v1, 147457
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 199
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 200
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16512
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 201
    const-string v2, "Small wins count. So do kind things people said."
    const/high16 v3, 16720
    const v4, -0x342c18
    invoke-static { p0, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 202
    const/high16 v3, 16576
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v2, v5, v5, v5, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 203
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 204
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 205
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    const-string v3, "Add a win"
    invoke-virtual { v2, v3 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Into the jar"
  .line 206
    invoke-virtual { v1, v2, v6 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Cancel"
  .line 207
    invoke-virtual { v1, v2, v6 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v1
  .line 208
    invoke-virtual { v1 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v1 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    const/4 v3, 4
    invoke-virtual { v2, v3 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L0
  .line 209
    invoke-virtual { v1 }, Landroid/app/AlertDialog;->show()V
  .line 210
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v2
    new-instance v3, Lapp/personal/habits/MindDialogs$6;
    invoke-direct { v3, v0, p0, v1 }, Lapp/personal/habits/MindDialogs$6;-><init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;Landroid/app/AlertDialog;)V
    invoke-virtual { v2, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 224
    return-void
.end method

.method static faces(Landroid/content/Context;ILapp/personal/habits/U$IntCb;)Landroid/widget/LinearLayout;
  .registers 15
  .prologue
    const/high16 v11, 16952
    const/4 v1, 1
    const/4 v2, 0
  .line 36
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
    move v5, v1
  :L0
  .line 37
    const/4 v0, 5
    if-gt v5, v0, :L9
  .line 39
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 40
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 41
    invoke-static { v5 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v4
  .line 42
    if-ne p1, v5, :L5
    move v0, v1
  :L1
  .line 43
    sget-object v3, Lapp/personal/habits/Mind;->MOOD_ICONS:[Ljava/lang/String;
    add-int/lit8 v8, v5, -1
    aget-object v8, v3, v8
    if-eqz v0, :L6
    const v3, -0xf9f5ec
  :L2
    const/16 v9, 26
    invoke-static { p0, v8, v3, v9 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v8
  .line 44
    const/high16 v3, 16656
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
  .line 45
    invoke-virtual { v8, v3, v3, v3, v3 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 46
    if-eqz v0, :L7
    invoke-static { v4 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
  :L3
    invoke-virtual { v8, v3 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 47
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v7, v8, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 48
    sget-object v3, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    add-int/lit8 v8, v5, -1
    aget-object v3, v3, v8
    const/high16 v8, 16688
    if-eqz v0, :L8
  :L4
    invoke-static { p0, v3, v8, v4, v0 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 49
    const/high16 v3, 16512
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v2, v3, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 50
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 51
    new-instance v0, Lapp/personal/habits/MindDialogs$1;
    invoke-direct { v0, p2, v5 }, Lapp/personal/habits/MindDialogs$1;-><init>(Lapp/personal/habits/U$IntCb;I)V
    invoke-static { v7, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 54
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 37
    add-int/lit8 v0, v5, 1
    move v5, v0
    goto :L0
  :L5
    move v0, v2
  .line 42
    goto :L1
  :L6
    move v3, v4
  .line 43
    goto :L2
  :L7
  .line 46
    const/16 v3, 28
    invoke-static { v4, v3 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v3
    const/16 v9, 85
    invoke-static { v4, v9 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v9
    const/high16 v10, 16880
    invoke-static { p0, v3, v9, v10 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    goto :L3
  :L8
  .line 48
    const v4, -0x342c18
    goto :L4
  :L9
  .line 56
    return-object v6
.end method

.method static insights(Lapp/personal/habits/MainActivity;)V
  .registers 7
  .prologue
    const/high16 v4, 16784
  .line 314
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 315
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 316
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16512
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16640
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 317
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 318
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/MindDialogs;->insightsInto(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .line 319
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Mood insights"
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Close"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  .line 320
    return-void
.end method

.method static insightsInto(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 13
  .prologue
  .line 324
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
  .line 325
    iget-object v1, p2, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
  .line 326
    invoke-virtual { v1 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
  .line 327
    const-string v0, "Check in with a mood each day \u2014 one tap is enough. After a couple of weeks this shows how your mood moves and what tends to go with better days."
    const/high16 v1, 16736
    const v2, -0x342c18
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 329
    const/4 v1, 0
    const v2, 1066611507
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 330
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 373
    return-void
  :L1
  .line 332
    const-wide/16 v2, 6
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v2
  .line 333
    const-wide/16 v4, 13
    invoke-virtual { v0, v4, v5 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v4
    const-wide/16 v6, 7
    invoke-virtual { v0, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v5
    invoke-static { v1, v4, v5 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v4
  .line 334
    const-wide/16 v6, 29
    invoke-virtual { v0, v6, v7 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v6
    invoke-static { v1, v6, v0 }, Lapp/personal/habits/Mind;->average(Ljava/util/TreeMap;Ljava/time/LocalDate;Ljava/time/LocalDate;)D
    move-result-wide v6
  .line 335
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 336
    const-string v9, "This week"
    invoke-static { p0, v9, v2, v3 }, Lapp/personal/habits/MindDialogs;->tile(Landroid/content/Context;Ljava/lang/String;D)Landroid/view/View;
    move-result-object v2
    const/4 v3, 1
    invoke-static { p0, v3 }, Lapp/personal/habits/MindDialogs;->tileLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v8, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 337
    const-string v2, "Last week"
    invoke-static { p0, v2, v4, v5 }, Lapp/personal/habits/MindDialogs;->tile(Landroid/content/Context;Ljava/lang/String;D)Landroid/view/View;
    move-result-object v2
    const/4 v3, 0
    invoke-static { p0, v3 }, Lapp/personal/habits/MindDialogs;->tileLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v8, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 338
    const-string v2, "30 days"
    invoke-static { p0, v2, v6, v7 }, Lapp/personal/habits/MindDialogs;->tile(Landroid/content/Context;Ljava/lang/String;D)Landroid/view/View;
    move-result-object v2
    const/4 v3, 0
    invoke-static { p0, v3 }, Lapp/personal/habits/MindDialogs;->tileLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v8, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 339
    invoke-virtual { p1, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 340
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Check-in streak: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { v1, v0 }, Lapp/personal/habits/Mind;->moodStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;)I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " days \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v1 }, Ljava/util/TreeMap;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " check-ins total"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 16704
    const v4, -0x342c18
    const/4 v5, 0
    invoke-static { p0, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 342
    const/4 v3, 0
    const/high16 v4, 16640
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    const/4 v6, 0
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 343
    invoke-virtual { p1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 344
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Last 30 days"
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { p1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 345
    new-instance v2, Lapp/personal/habits/MindDialogs$Chart;
    invoke-direct { v2, p0, v1, v0 }, Lapp/personal/habits/MindDialogs$Chart;-><init>(Landroid/content/Context;Ljava/util/TreeMap;Ljava/time/LocalDate;)V
  .line 346
    const/4 v3, -1
    const/high16 v4, 17136
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 347
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Patterns"
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { p1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 348
    invoke-static { p2, v0 }, Lapp/personal/habits/Mind;->insights(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
  .line 349
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L4
  .line 350
    invoke-virtual { v1 }, Ljava/util/TreeMap;->size()I
    move-result v0
    const/16 v1, 8
    if-ge v0, v1, :L3
  .line 351
    const-string v0, "Keep checking in. Patterns show up after about 8 days of check-ins, once there are a few days with and without each habit or tag."
  :L2
  .line 353
    const/high16 v1, 16736
    const v2, -0x342c18
    const/4 v3, 0
  .line 350
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 354
    const/4 v1, 0
    const v2, 1066611507
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 355
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L0
  :L3
  .line 353
    const-string v0, "Nothing stands out yet. Tags help \u2014 note sleep, exercise, drill, gaming and so on."
    goto :L2
  :L4
  .line 357
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L5
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L10
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Insight;
  .line 358
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 359
    const/high16 v1, 16736
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16704
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16736
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16704
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v7, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 360
    const/high16 v1, 16768
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 361
    iget-wide v2, v0, Lapp/personal/habits/Mind$Insight;->diff:D
    const-wide/16 v4, 0
    cmpl-double v1, v2, v4
    if-lez v1, :L8
    const/4 v1, 5
    invoke-static { v1 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v1
  :L6
  .line 362
    iget-wide v2, v0, Lapp/personal/habits/Mind$Insight;->diff:D
    const-wide/16 v4, 0
    cmpl-double v2, v2, v4
    if-lez v2, :L9
    const-string v2, "trending-up"
  :L7
    const/16 v3, 20
    invoke-static { p0, v2, v1, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 363
    iget-object v0, v0, Lapp/personal/habits/Mind$Insight;->text:Ljava/lang/String;
    const/high16 v1, 16744
    const v2, -0xb0906
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 364
    const/high16 v1, 16704
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 365
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v7, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 366
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16640
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L5
  :L8
  .line 361
    const/4 v1, 1
    invoke-static { v1 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v1
    goto :L6
  :L9
  .line 362
    const-string v2, "trending-down"
    goto :L7
  :L10
  .line 368
    const-string v0, "Patterns, not proof \u2014 they're from your own check-ins, on a 1\u20135 scale."
    const/high16 v1, 16704
    const v2, -0x342c18
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 369
    const/4 v1, 0
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 370
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L0
.end method

.method static jar(Lapp/personal/habits/MainActivity;)V
  .registers 15
  .prologue
    const/4 v13, 0
    const v12, -0x3c2b01
    const/high16 v11, 16576
    const/high16 v10, 16784
    const/4 v9, 0
  .line 229
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 230
    new-instance v1, Ljava/util/ArrayList;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-direct { v1, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 231
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v4
  .line 232
    new-instance v6, Landroid/widget/ScrollView;
    invoke-direct { v6, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 233
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 234
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v5, 16640
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v7, v0, v2, v3, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 235
    invoke-virtual { v6, v7 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 236
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  .line 237
    const-string v0, "The jar is empty. Add small wins as they happen \u2014 finished something, someone said something kind, a good moment. On a rough day, come back and pull one out."
    const/high16 v1, 16736
    const v2, -0x342c18
    invoke-static { p0, v0, v1, v2, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 239
    const v1, 1066611507
    invoke-virtual { v0, v13, v1 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 240
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 304
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Wins jar"
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Close"
    const/4 v2, 0
  .line 305
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "+ Add a win"
    new-instance v2, Lapp/personal/habits/MindDialogs$10;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MindDialogs$10;-><init>(Lapp/personal/habits/MainActivity;)V
  .line 306
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 308
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  .line 309
    return-void
  :L1
  .line 242
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v8
  .line 243
    const/high16 v0, 16800
    invoke-static { p0, v12, v0 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v8, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 244
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v2, 16768
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v5, 16768
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v8, v0, v2, v3, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 245
    const-string v0, ""
    const/high16 v2, 16696
    const/4 v3, 1
    invoke-static { p0, v0, v2, v12, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 246
    const v0, 1034147594
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 247
    const-string v0, ""
    const/high16 v2, 16800
    const v5, -0xb0906
    invoke-static { p0, v0, v2, v5, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v5
  .line 248
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 249
    const v0, 1066192077
    invoke-virtual { v5, v13, v0 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 250
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v5, v9, v0, v9, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 251
    invoke-virtual { v8, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 252
    invoke-virtual { v8, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 253
    invoke-virtual { v7, v8 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 254
    const/4 v0, 1
    new-array v2, v0, [I
    const/4 v0, -1
    aput v0, v2, v9
  .line 255
    new-instance v0, Lapp/personal/habits/MindDialogs$7;
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/MindDialogs$7;-><init>(Ljava/util/List;[ILandroid/widget/TextView;Ljava/time/LocalDate;Landroid/widget/TextView;)V
  .line 265
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 266
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Pull another"
    invoke-static { p0, v2, v3, v9, v12 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v2
  .line 267
    new-instance v3, Lapp/personal/habits/MindDialogs$8;
    invoke-direct { v3, v0, v8 }, Lapp/personal/habits/MindDialogs$8;-><init>(Ljava/lang/Runnable;Landroid/widget/LinearLayout;)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 276
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 277
    const/high16 v3, 16672
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v9, v3, v9, v9 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 278
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 279
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 280
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "All wins \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { p0, v0, v2 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 281
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 282
    invoke-static { v0 }, Ljava/util/Collections;->reverse(Ljava/util/List;)V
  .line 283
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
  .line 284
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 285
    const/16 v3, 48
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 286
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v2, v9, v3, v9, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 287
    iget-object v3, v0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    const-string v4, "MMM d"
    invoke-static { v4 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v3
    const/high16 v4, 16704
    const v5, -0x342c18
    invoke-static { p0, v3, v4, v5, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 288
    const/high16 v4, 16984
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, -2
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 289
    iget-object v3, v0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    const/high16 v4, 16752
    const v5, -0xb0906
    invoke-static { p0, v3, v4, v5, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 290
    new-instance v3, Lapp/personal/habits/MindDialogs$9;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/MindDialogs$9;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Mind$Win;)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 301
    invoke-virtual { v7, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L2
.end method

.method static mood(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
  .registers 16
  .prologue
    const/4 v12, 0
    const/high16 v11, 16784
    const/high16 v10, 16640
    const/4 v8, 0
  .line 62
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 63
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    move-object v7, v0
    check-cast v7, Lapp/personal/habits/Mind$Mood;
  .line 64
    if-eqz v7, :L3
    invoke-virtual { v7 }, Lapp/personal/habits/Mind$Mood;->copy()Lapp/personal/habits/Mind$Mood;
    move-result-object v3
  :L0
  .line 65
    if-lez p2, :L4
    iput p2, v3, Lapp/personal/habits/Mind$Mood;->score:I
  :L1
  .line 67
    new-instance v6, Ljava/util/LinkedHashSet;
    invoke-direct { v6 }, Ljava/util/LinkedHashSet;-><init>()V
  .line 68
    sget-object v2, Lapp/personal/habits/Mind;->DEFAULT_TAGS:[Ljava/lang/String;
    array-length v4, v2
    move v0, v8
  :L2
    if-ge v0, v4, :L5
    aget-object v5, v2, v0
    invoke-virtual { v6, v5 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 64
    new-instance v3, Lapp/personal/habits/Mind$Mood;
    invoke-direct { v3 }, Lapp/personal/habits/Mind$Mood;-><init>()V
    goto :L0
  :L4
  .line 66
    if-nez v7, :L1
    iput v8, v3, Lapp/personal/habits/Mind$Mood;->score:I
    goto :L1
  :L5
  .line 69
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v6, v0 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
  .line 70
    iget-object v0, v3, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v6, v0 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
  .line 72
    new-instance v9, Landroid/widget/ScrollView;
    invoke-direct { v9, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 73
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 74
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v0, v1, v2, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 75
    invoke-virtual { v9, v0 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 76
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 77
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 78
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v4, "What's going on?"
    invoke-static { p0, v2, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 79
    new-instance v5, Lapp/personal/habits/Flow;
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-direct { v5, p0, v2 }, Lapp/personal/habits/Flow;-><init>(Landroid/content/Context;I)V
  .line 80
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 81
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v4, "Note"
    invoke-static { p0, v2, v4 }, Lapp/personal/habits/U;->label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 82
    new-instance v10, Landroid/widget/EditText;
    invoke-direct { v10, p0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 83
    const-string v2, "Optional"
    invoke-virtual { v10, v2 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 84
    const v2, 147457
    invoke-virtual { v10, v2 }, Landroid/widget/EditText;->setInputType(I)V
  .line 85
    iget-object v2, v3, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    invoke-virtual { v10, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 86
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 88
    const/4 v0, 1
    new-array v4, v0, [Ljava/lang/Runnable;
  .line 89
    new-instance v0, Lapp/personal/habits/MindDialogs$2;
    move-object v2, p0
    invoke-direct/range { v0 .. v6 }, Lapp/personal/habits/MindDialogs$2;-><init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Mind$Mood;[Ljava/lang/Runnable;Lapp/personal/habits/Flow;Ljava/util/LinkedHashSet;)V
    aput-object v0, v4, v8
  .line 140
    aget-object v0, v4, v8
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 142
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 143
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
    const-string v0, "How are you feeling?"
  :L6
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 144
    invoke-virtual { v0, v9 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Save"
  .line 145
    invoke-virtual { v0, v1, v12 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Cancel"
  .line 146
    invoke-virtual { v0, v1, v12 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 147
    if-eqz v7, :L7
  .line 148
    const-string v1, "Clear"
    new-instance v2, Lapp/personal/habits/MindDialogs$3;
    invoke-direct { v2, p0, p1 }, Lapp/personal/habits/MindDialogs$3;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  :L7
  .line 156
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v6
  .line 157
    invoke-virtual { v6 }, Landroid/app/AlertDialog;->show()V
  .line 158
    const/4 v0, -1
    invoke-virtual { v6, v0 }, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v0
    new-instance v2, Lapp/personal/habits/MindDialogs$4;
    move-object v4, p0
    move-object v5, v10
    move-object v7, p1
    invoke-direct/range { v2 .. v7 }, Lapp/personal/habits/MindDialogs$4;-><init>(Lapp/personal/habits/Mind$Mood;Lapp/personal/habits/MainActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;Ljava/time/LocalDate;)V
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 172
    return-void
  :L8
  .line 143
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Mood \u00b7 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "EEE, MMM d"
    invoke-static { v2 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L6
.end method

.method static moodSummary(Lapp/personal/habits/Mind$Mood;)Ljava/lang/String;
  .registers 7
  .prologue
    const/4 v5, 3
  .line 433
    new-instance v3, Ljava/lang/StringBuilder;
    sget-object v0, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget v1, p0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v1, v1, -1
    aget-object v0, v0, v1
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 434
    const/4 v0, 0
  .line 435
    iget-object v1, p0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v1, v0
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 436
    if-nez v1, :L4
    const-string v2, " \u00b7 "
  :L1
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 437
    add-int/lit8 v0, v1, 1
    if-ne v0, v5, :L5
  :L2
  .line 439
    iget-object v0, p0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->size()I
    move-result v0
    if-le v0, v5, :L3
    const-string v0, " +"
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->size()I
    move-result v1
    add-int/lit8 v1, v1, -3
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L3
  .line 440
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L4
  .line 436
    const-string v2, ", "
    goto :L1
  :L5
    move v1, v0
  .line 438
    goto :L0
.end method

.method static offerLowDay(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
  .registers 7
  .prologue
  .line 176
    const/4 v0, 2
    if-gt p2, v0, :L0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 191
    return-void
  :L1
  .line 177
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 178
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 179
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 180
    invoke-virtual { p1 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "lowOffered"
    const-string v3, ""
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
  .line 181
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lowOffered"
    invoke-virtual { p1 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 182
    const-string v0, "Rough one. Make today a low day?"
    const-string v1, "Only essential habits and flagged tasks stay on Today. Everything else pauses, and no streaks break. You can turn it off any time."
    const-string v2, "Make it a low day"
    new-instance v3, Lapp/personal/habits/MindDialogs$5;
    invoke-direct { v3, p0, p1 }, Lapp/personal/habits/MindDialogs$5;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-virtual { p0, v0, v1, v2, v3 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
.end method

.method private static tile(Landroid/content/Context;Ljava/lang/String;D)Landroid/view/View;
  .registers 12
  .prologue
    const v1, -0x342c18
    const/high16 v4, 16704
    const/high16 v5, 16672
    const/4 v7, 0
  .line 382
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 383
    const/high16 v0, 16768
    invoke-static { p0, v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 384
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v3, v0, v2, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 385
    invoke-static { p2, p3 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v0
    if-eqz v0, :L2
    move v0, v1
  :L0
  .line 386
    invoke-static { p2, p3 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v2
    if-eqz v2, :L3
    const-string v2, "\u2014"
  :L1
    const/high16 v4, 16816
    invoke-static { p0, v2, v4, v0, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 387
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 388
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 389
    const/high16 v0, 16696
    invoke-static { p0, p1, v0, v1, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 390
    return-object v3
  :L2
  .line 385
    invoke-static { p2, p3 }, Ljava/lang/Math;->round(D)J
    move-result-wide v4
    long-to-int v0, v4
    invoke-static { v0 }, Lapp/personal/habits/Mind;->moodColor(I)I
    move-result v0
    goto :L0
  :L3
  .line 386
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;
    const-string v4, "%.1f"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Object;
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v6
    aput-object v6, v5, v7
    invoke-static { v2, v4, v5 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    goto :L1
.end method

.method private static tileLp(Landroid/content/Context;Z)Landroid/widget/LinearLayout$LayoutParams;
  .registers 4
  .prologue
  .line 376
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
  .line 377
    if-nez p1, :L0
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  :L0
  .line 378
    return-object v0
.end method
