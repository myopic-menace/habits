.class final Lapp/personal/habits/HabitsPage;
.super Ljava/lang/Object;
.source "HabitsPage.java"

.field final static TOD_ICONS:[Ljava/lang/String;

.field private final a:Lapp/personal/habits/MainActivity;

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 28
    const/4 v0, 4
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "clock"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "sunrise"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "sun"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "moon"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/HabitsPage;->TOD_ICONS:[Ljava/lang/String;
    return-void
.end method

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    iput-object p1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
  .line 22
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 17
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method static bindDots(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .registers 15
  .prologue
  .line 263
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 264
    invoke-virtual { p2, p3 }, Lapp/personal/habits/Habit;->floor(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v1
  .line 265
    const/4 v0, 6
  :L0
    if-ltz v0, :L8
  .line 266
    int-to-long v2, v0
    invoke-virtual { p3, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v2
  .line 267
    new-instance v3, Landroid/view/View;
    invoke-direct { v3, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 268
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v4 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 269
    const/4 v5, 1
    invoke-virtual { v4, v5 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 270
    invoke-virtual { v2, v1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v5
    if-eqz v5, :L2
  .line 271
    const/4 v2, 0
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 272
    const/high16 v2, 16256
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const v5, 0x1affffff
    invoke-virtual { v4, v2, v5 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
  :L1
  .line 283
    invoke-virtual { v3, v4 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 284
    const/high16 v2, 16656
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v4, 16656
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { v2, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
  .line 285
    const/high16 v4, 16544
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 286
    invoke-virtual { p1, v3, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 265
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 273
    iget-boolean v5, p2, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v5, :L3
    invoke-virtual { p2, v2 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L3
    const v2, -0x4f38
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    goto :L1
  :L3
  .line 274
    invoke-virtual { p2, v2, p4 }, Lapp/personal/habits/Habit;->excused(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v5
    if-eqz v5, :L4
  .line 275
    const/4 v2, 0
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 276
    const/high16 v2, 16256
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const v5, -0x342c18
    invoke-virtual { v4, v2, v5 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    goto :L1
  :L4
  .line 277
    invoke-virtual { p2, v2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v5
    if-eqz v5, :L5
    iget v2, p2, Lapp/personal/habits/Habit;->color:I
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    goto :L1
  :L5
  .line 278
    invoke-virtual { p2, v2 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v6
    const-wide/16 v8, 0
    cmpl-double v5, v6, v8
    if-lez v5, :L6
    iget v2, p2, Lapp/personal/habits/Habit;->color:I
    const/16 v5, 102
    invoke-static { v2, v5 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v2
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    goto :L1
  :L6
  .line 279
    invoke-virtual { p2, v2 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v2
    if-nez v2, :L7
  .line 280
    const/4 v2, 0
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 281
    const/high16 v2, 16256
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const v5, 0x1affffff
    invoke-virtual { v4, v2, v5 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    goto/16 :L1
  :L7
  .line 282
    const v2, 0x1affffff
    invoke-virtual { v4, v2 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    goto/16 :L1
  :L8
  .line 288
    return-void
.end method

.method private card(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Z)Landroid/view/View;
  .registers 17
  .prologue
  .line 204
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 205
    const/high16 v0, 16736
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v0
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v1
    const/high16 v2, 16736
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16736
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    invoke-virtual { v6, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 206
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 207
    if-eqz p4, :L0
    const v0, 1057803469
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  :L0
  .line 209
    new-instance v3, Lapp/personal/habits/Ring$RingView;
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v3, v0 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 210
    invoke-static { p1, p2, p3 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v0
    invoke-virtual { v3, v0 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 211
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Check in "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Lapp/personal/habits/Ring$RingView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 212
    const/high16 v0, 16984
    invoke-direct { p0, v0 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v0
    const/high16 v1, 16984
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v1
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 214
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 215
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v1
    const/4 v2, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v0, v1, v2, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 216
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/high16 v4, 16776
    const v5, -0xb0906
    const/4 v7, 1
    invoke-static { v1, v2, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 217
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 218
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 219
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 220
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { p1, p2, p3 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v2
    const/high16 v4, 16720
    const v5, -0x342c18
    const/4 v7, 0
    invoke-static { v1, v2, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 221
    const/4 v1, 0
    const/high16 v2, 16384
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/4 v5, 0
    const/4 v7, 0
    invoke-virtual { v4, v1, v2, v5, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 222
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 223
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 224
    const/4 v1, 0
    const/high16 v2, 16640
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v5, v1, v2, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 225
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v5, p1, p2, p3 }, Lapp/personal/habits/HabitsPage;->bindDots(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  .line 226
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 227
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 228
    iget v0, p1, Lapp/personal/habits/Habit;->kind:I
    const/4 v1, 2
    if-ne v0, v1, :L2
    iget-boolean v0, p1, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v0, :L2
  .line 229
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    iget-wide v8, p1, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v10, 0
    cmp-long v0, v8, v10
    if-lez v0, :L4
    const-string v0, "player-stop"
  :L1
    iget v2, p1, Lapp/personal/habits/Habit;->color:I
    const/16 v7, 22
    invoke-static { v1, v0, v2, v7 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
  .line 230
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L2
  .line 233
    new-instance v0, Lapp/personal/habits/HabitsPage$4;
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/HabitsPage$4;-><init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    invoke-static { v3, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 236
    new-instance v0, Lapp/personal/habits/HabitsPage$5;
    invoke-direct { v0, p0, p1 }, Lapp/personal/habits/HabitsPage$5;-><init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;)V
    invoke-static { v6, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 242
    new-instance v0, Lapp/personal/habits/HabitsPage$6;
    invoke-direct { v0, p0, v6, p1 }, Lapp/personal/habits/HabitsPage$6;-><init>(Lapp/personal/habits/HabitsPage;Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;)V
    invoke-static { v6, v0 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 245
    iget-wide v0, p1, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v8, 0
    cmp-long v0, v0, v8
    if-lez v0, :L3
  .line 246
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Lapp/personal/habits/HabitsPage$7;
    invoke-direct { v1, p0, p1, v3, v4 }, Lapp/personal/habits/HabitsPage$7;-><init>(Lapp/personal/habits/HabitsPage;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;)V
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->addTicker(Ljava/lang/Runnable;)V
  :L3
  .line 258
    return-object v6
  :L4
  .line 229
    const-string v0, "player-play"
    goto :L1
.end method

.method private cardLp()Landroid/widget/LinearLayout$LayoutParams;
  .registers 7
  .prologue
    const/4 v2, 0
  .line 126
    const/4 v0, -1
    const/4 v1, -2
    const/high16 v3, 16672
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    return-object v0
.end method

.method static confirmDelete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
  .registers 4
  .prologue
  .line 342
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Deleted \u00b7 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/HabitsPage$9;
    invoke-direct { v1, p0, p1 }, Lapp/personal/habits/HabitsPage$9;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 354
    return-void
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 25
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method static menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Habit;)V
  .registers 15
  .prologue
  .line 291
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
  .line 292
    new-instance v2, Landroid/widget/PopupMenu;
    invoke-direct { v2, p0, p1 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 293
    invoke-virtual { v2 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v3
  .line 294
    iget-boolean v0, p2, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L4
  .line 295
    const/4 v4, 0
    const/16 v5, 9
    const/4 v6, 0
    iget-object v0, p2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0, v1 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "Edit today's entry"
  :L0
    invoke-interface { v3, v4, v5, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L1
  .line 310
    const/4 v4, 0
    const/4 v5, 3
    const/4 v6, 2
    iget-object v0, p2, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, v1 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L14
    const-string v0, "Unskip today"
  :L2
    invoke-interface { v3, v4, v5, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 311
    const/4 v0, 0
    const/4 v4, 4
    const/4 v5, 3
    const-string v6, "Stats & history"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 312
    const/4 v0, 0
    const/4 v4, 5
    const/4 v5, 4
    const-string v6, "Edit"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 313
    const/4 v0, 0
    const/4 v4, 6
    const/4 v5, 5
    const-string v6, "Delete"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 314
    new-instance v0, Lapp/personal/habits/HabitsPage$8;
    invoke-direct { v0, p0, p2, v1 }, Lapp/personal/habits/HabitsPage$8;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-virtual { v2, v0 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 338
    invoke-virtual { v2 }, Landroid/widget/PopupMenu;->show()V
  .line 339
    return-void
  :L3
  .line 295
    const-string v0, "Write today's entry"
    goto :L0
  :L4
  .line 296
    iget-boolean v0, p2, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L5
  .line 297
    const/4 v0, 0
    const/4 v4, 1
    const/4 v5, 0
    const-string v6, "Log a slip"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 298
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 0
    const/4 v4, 2
    const/4 v5, 1
    const-string v6, "Remove a slip"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    goto :L1
  :L5
  .line 299
    iget v0, p2, Lapp/personal/habits/Habit;->kind:I
    const/4 v4, 2
    if-ne v0, v4, :L9
  .line 300
    iget-boolean v0, p2, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v0, :L6
    iget-wide v4, p2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v6, 0
    cmp-long v0, v4, v6
    if-nez v0, :L6
    const/4 v0, 0
    const/16 v4, 10
    const/4 v5, 0
    const-string v6, "Breathe now"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L6
  .line 301
    const/4 v4, 0
    const/4 v5, 7
    const/4 v6, 0
    iget-wide v8, p2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v10, 0
    cmp-long v0, v8, v10
    if-lez v0, :L8
    const-string v0, "Stop timer"
  :L7
    invoke-interface { v3, v4, v5, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 302
    const/4 v0, 0
    const/16 v4, 8
    const/4 v5, 1
    const-string v6, "Add time\u2026"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    goto/16 :L1
  :L8
  .line 301
    const-string v0, "Start timer"
    goto :L7
  :L9
  .line 303
    iget v0, p2, Lapp/personal/habits/Habit;->kind:I
    const/4 v4, 1
    if-ne v0, v4, :L10
  .line 304
    const/4 v0, 0
    const/16 v4, 8
    const/4 v5, 0
    const-string v6, "Log amount\u2026"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 305
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
    const-wide/16 v6, 0
    cmpl-double v0, v4, v6
    if-lez v0, :L1
    const/4 v0, 0
    const/4 v4, 2
    const/4 v5, 1
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "\u2212"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    iget-wide v8, p2, Lapp/personal/habits/Habit;->step:D
    invoke-virtual { p2, v8, v9 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " today"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    goto/16 :L1
  :L10
  .line 307
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v4
    const-wide/high16 v6, 16368
    cmpl-double v0, v4, v6
    if-lez v0, :L11
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v0
    int-to-double v4, v0
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v6
    cmpg-double v0, v4, v6
    if-gez v0, :L11
    const/4 v0, 0
    const/4 v4, 1
    const/4 v5, 0
    const-string v6, "+1 today"
    invoke-interface { v3, v0, v4, v5, v6 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L11
  .line 308
    invoke-virtual { p2, v1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v0
    if-lez v0, :L1
    const/4 v4, 0
    const/4 v5, 2
    const/4 v6, 1
    invoke-virtual { p2 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v8
    const-wide/high16 v10, 16368
    cmpl-double v0, v8, v10
    if-lez v0, :L13
    const-string v0, "\u22121 today"
  :L12
    invoke-interface { v3, v4, v5, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    goto/16 :L1
  :L13
    const-string v0, "Uncheck today"
    goto :L12
  :L14
  .line 310
    const-string v0, "Skip today (keeps streak)"
    goto/16 :L2
.end method

.method private reorderRow(Lapp/personal/habits/Habit;Lapp/personal/habits/Store$Data;)[Landroid/view/View;
  .registers 14
  .prologue
    const/high16 v10, 16944
    const/high16 v5, 16912
    const/high16 v9, 16704
    const/high16 v8, 16672
    const/4 v7, 0
  .line 358
    iget-object v0, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 359
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v1
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16576
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 360
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 361
    new-instance v1, Lapp/personal/habits/Ring$RingView;
    iget-object v2, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v2 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 362
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v3
    invoke-static { p1, v2, v3 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v2
  .line 363
    iput-boolean v7, v2, Lapp/personal/habits/Ring$Look;->done:Z
  .line 364
    iput-boolean v7, v2, Lapp/personal/habits/Ring$Look;->slipped:Z
  .line 365
    iput-boolean v7, v2, Lapp/personal/habits/Ring$Look;->running:Z
  .line 366
    const/4 v3, 0
    iput v3, v2, Lapp/personal/habits/Ring$Look;->progress:F
  .line 367
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 368
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 369
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 370
    invoke-direct { p0, v9 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v7, v7, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 371
    iget-object v2, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    const/high16 v4, 16768
    const v5, -0xb0906
    const/4 v6, 1
    invoke-static { v2, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 372
    iget-object v2, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    iget v4, p1, Lapp/personal/habits/Habit;->tod:I
    invoke-static { v4 }, Lapp/personal/habits/Habit;->todName(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " \u00b7 "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { p1, v4 }, Lapp/personal/habits/Habit;->scheduleText(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const v4, -0x342c18
    invoke-static { v2, v3, v9, v4, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 373
    const/high16 v2, 16256
    invoke-static { v2 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 374
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "grip-vertical"
    const v3, -0x342c18
    const/16 v4, 24
    invoke-static { v1, v2, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
  .line 375
    invoke-direct { p0, v10 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v10 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 376
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    invoke-direct { p0, v8 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 377
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 378
    const/4 v2, 2
    new-array v2, v2, [Landroid/view/View;
    aput-object v0, v2, v7
    const/4 v0, 1
    aput-object v1, v2, v0
    return-object v2
.end method

.method static status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
  .registers 9
  .prologue
  .line 131
    invoke-interface { p2, p1 }, Lapp/personal/habits/Habit$Env;->vacation(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "On vacation"
  :L0
  .line 149
    iget-wide v2, p0, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v4, 0
    cmp-long v1, v2, v4
    if-lez v1, :L1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\ue006 Timing \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 150
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Habit;->streak(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)I
    move-result v1
  .line 151
    if-lez v1, :L2
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "  \u00b7  \ue001 "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->unit(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 152
    return-object v0
  :L3
  .line 132
    iget-object v0, p0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const-string v0, "Skipped today"
    goto :L0
  :L4
  .line 133
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->essential:Z
    if-nez v0, :L5
    invoke-interface { p2, p1 }, Lapp/personal/habits/Habit$Env;->lowDay(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L5
    const-string v0, "Paused \u00b7 low day"
    goto :L0
  :L5
  .line 134
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v0, :L9
  .line 135
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v0
  .line 136
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L7
    iget v1, p0, Lapp/personal/habits/Habit;->limit:I
    if-nez v1, :L6
    const-string v0, "Slipped today"
    goto :L0
  :L6
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " today \u00b7 over your "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->limit:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L7
  .line 137
    iget v1, p0, Lapp/personal/habits/Habit;->limit:I
    if-lez v1, :L8
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->limit:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " allowed today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L8
  .line 138
    const-string v0, "Clean today"
    goto/16 :L0
  :L9
  .line 139
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 2
    if-ne v0, v1, :L10
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->doneInWeek(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->perWeek:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " days this week"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L10
  .line 140
    iget v0, p0, Lapp/personal/habits/Habit;->sched:I
    const/4 v1, 3
    if-ne v0, v1, :L11
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p1, p2 }, Lapp/personal/habits/Habit;->weekOf(Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Habit;->weekSum(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Hero;->lead(Lapp/personal/habits/Habit;D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " this week"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L11
  .line 141
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v0
    if-nez v0, :L12
    const-string v0, "Not scheduled today"
    goto/16 :L0
  :L12
  .line 142
    iget-boolean v0, p0, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v0, :L15
  .line 143
    iget-object v0, p0, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Entry;
  .line 144
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L13
    const-string v0, "Written today"
    goto/16 :L0
  :L13
    if-eqz v0, :L14
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v1
    if-nez v1, :L14
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lapp/personal/habits/Habit;->lines:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " lines today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L14
    const-string v0, "Not written yet"
    goto/16 :L0
  :L15
  .line 146
    iget v0, p0, Lapp/personal/habits/Habit;->kind:I
    if-eqz v0, :L16
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v2
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Hero;->lead(Lapp/personal/habits/Habit;D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { p0, v2, v3 }, Lapp/personal/habits/Habit;->fmt(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L16
  .line 147
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v0
    const-wide/high16 v2, 16368
    cmpl-double v0, v0, v2
    if-lez v0, :L17
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " of "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lapp/personal/habits/Habit;->dayTarget()D
    move-result-wide v2
    double-to-int v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " today"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L17
  .line 148
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L18
    const-string v0, "Done today"
    goto/16 :L0
  :L18
    const-string v0, "Not done yet"
    goto/16 :L0
.end method

.method static tap(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Lapp/personal/habits/Ring$RingView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)Z
  .registers 15
  .prologue
    const-wide/16 v8, 0
    const/16 v7, 16
    const/4 v6, 2
    const/4 v1, 1
    const/4 v0, 0
  .line 158
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
  .line 159
    iget-boolean v3, p1, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v3, :L1
  .line 160
    iget-object v1, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v1, v2 }, Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
  :L0
  .line 200
    return v0
  :L1
  .line 163
    iget-boolean v3, p1, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v3, :L2
    iget v3, p1, Lapp/personal/habits/Habit;->kind:I
    if-ne v3, v6, :L2
    iget-wide v4, p1, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v3, v4, v8
    if-nez v3, :L2
  .line 164
    iget-object v1, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v1 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto :L0
  :L2
  .line 167
    iget-boolean v3, p1, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v3, :L8
  .line 168
    iget v3, p1, Lapp/personal/habits/Habit;->limit:I
    if-lez v3, :L3
    invoke-virtual { p1, v2 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v3
    iget v4, p1, Lapp/personal/habits/Habit;->limit:I
    if-le v3, v4, :L3
  .line 169
    const-string v1, "Already over today's allowance. Long-press to adjust."
    invoke-virtual { p0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L3
  .line 172
    iget v0, p1, Lapp/personal/habits/Habit;->limit:I
    if-nez v0, :L7
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, v2 }, Lapp/personal/habits/Habit;->slipped(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L6
    const-string v0, "Slip removed \u00b7 "
  :L4
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L5
  .line 174
    new-instance v3, Lapp/personal/habits/HabitsPage$3;
    invoke-direct { v3, p0, p1, v2 }, Lapp/personal/habits/HabitsPage$3;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)V
    invoke-virtual { p0, v0, v3 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    move v0, v1
  .line 177
    goto :L0
  :L6
  .line 172
    const-string v0, "Slip logged \u00b7 "
    goto :L4
  :L7
  .line 173
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Logged "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p1, v2 }, Lapp/personal/habits/Habit;->count(Ljava/time/LocalDate;)I
    move-result v3
    add-int/lit8 v3, v3, 1
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " today \u00b7 "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v3, p1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L5
  :L8
  .line 179
    iget v3, p1, Lapp/personal/habits/Habit;->kind:I
    if-ne v3, v6, :L10
  .line 180
    iget-wide v4, p1, Lapp/personal/habits/Habit;->timerStart:J
    cmp-long v0, v4, v8
    if-nez v0, :L9
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  :L9
  .line 181
    iget-object v0, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v0, v2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
  .line 182
    invoke-virtual { p2, v7 }, Lapp/personal/habits/Ring$RingView;->performHapticFeedback(I)Z
  .line 183
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->changed()V
    move v0, v1
  .line 184
    goto/16 :L0
  :L10
  .line 186
    iget-object v3, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { p0, v3, v2 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    move-result v3
    if-nez v3, :L11
  .line 187
    const-string v1, "Goal reached for today. Long-press to adjust."
    invoke-virtual { p0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto/16 :L0
  :L11
  .line 190
    invoke-virtual { p2, v7 }, Lapp/personal/habits/Ring$RingView;->performHapticFeedback(I)Z
  .line 191
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 192
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 193
    iget-object v3, p1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v3
  .line 194
    if-nez v3, :L12
    move v0, v1
    goto/16 :L0
  :L12
  .line 195
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v0
  .line 196
    invoke-static { v3, v2, v0 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v4
    invoke-virtual { p2, v4 }, Lapp/personal/habits/Ring$RingView;->animateTo(Lapp/personal/habits/Ring$Look;)V
  .line 197
    if-eqz p3, :L13
    invoke-static { v3, v2, v0 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L13
  .line 198
    if-eqz p4, :L14
    invoke-static { p0, p4, v3, v2, v0 }, Lapp/personal/habits/HabitsPage;->bindDots(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)V
  :L14
  .line 199
    invoke-static { p0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
    move v0, v1
  .line 200
    goto/16 :L0
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 18
  .prologue
  .line 31
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 32
    invoke-virtual/range { p2 .. p2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v8
  .line 34
    invoke-virtual/range { p2 .. p2 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v1
    if-eqz v1, :L0
  .line 35
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 36
    const/high16 v1, 16768
    invoke-direct { p0, v1 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v1
    const/high16 v2, 16704
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16640
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    const/high16 v4, 16704
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    invoke-virtual { v9, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 37
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const/high16 v3, 16800
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v9, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 38
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "beach"
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v4, 20
    invoke-static { v1, v2, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v9, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 39
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "Vacation mode is on. Streaks are paused."
    const/high16 v3, 16736
    const v4, -0xb0906
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 40
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 41
    const/high16 v2, 16256
    invoke-static { v2 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v9, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 42
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "END"
    const/high16 v3, 16720
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v5, 1
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 43
    const v2, 1034147594
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 44
    const/high16 v2, 16704
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16576
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    const/high16 v4, 16704
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    const/high16 v5, 16576
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 45
    new-instance v2, Lapp/personal/habits/HabitsPage$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/HabitsPage$1;-><init>(Lapp/personal/habits/HabitsPage;)V
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 53
    invoke-virtual { v9, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 54
    const/4 v1, -1
    const/4 v2, -2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    const/high16 v6, 16576
    invoke-direct { p0, v6 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v6
    invoke-static/range { v1 .. v6 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 57
    move-object/from16 v0, p2
    iget-object v1, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-eqz v1, :L2
  .line 58
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "No habits yet.\n\nTap + to add one: something to do every day or a few times a week, an amount (water, push-ups), time spent (reading), or something to avoid, which counts up on its own."
    const/high16 v3, 16752
    const v4, -0x342c18
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 61
    const/4 v2, 0
    const v3, 1066611507
    invoke-virtual { v1, v2, v3 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 62
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16832
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v4
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 63
    move-object/from16 v0, p1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L1
  .line 123
    return-void
  :L2
  .line 67
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    iget-boolean v1, v1, Lapp/personal/habits/MainActivity;->reorder:Z
    if-eqz v1, :L5
  .line 68
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "Drag the handles to reorder. Widgets and Today follow this order."
    const/high16 v3, 16720
    const v4, -0x342c18
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 69
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v2
    const/high16 v3, 16512
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    const/4 v4, 0
    const/high16 v5, 16672
    invoke-direct { p0, v5 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v5
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 70
    move-object/from16 v0, p1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 71
    new-instance v2, Lapp/personal/habits/DragList;
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v2, v1 }, Lapp/personal/habits/DragList;-><init>(Landroid/content/Context;)V
  .line 72
    move-object/from16 v0, p2
    iget-object v1, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
  .line 73
    move-object/from16 v0, p2
    invoke-direct { p0, v1, v0 }, Lapp/personal/habits/HabitsPage;->reorderRow(Lapp/personal/habits/Habit;Lapp/personal/habits/Store$Data;)[Landroid/view/View;
    move-result-object v4
  .line 74
    const/4 v5, 0
    aget-object v5, v4, v5
    const/4 v6, 1
    aget-object v4, v4, v6
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-direct { p0 }, Lapp/personal/habits/HabitsPage;->cardLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    invoke-virtual { v2, v5, v4, v1, v6 }, Lapp/personal/habits/DragList;->add(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/widget/LinearLayout$LayoutParams;)V
    goto :L3
  :L4
  .line 76
    new-instance v1, Lapp/personal/habits/HabitsPage$2;
    invoke-direct { v1, p0 }, Lapp/personal/habits/HabitsPage$2;-><init>(Lapp/personal/habits/HabitsPage;)V
    invoke-virtual { v2, v1 }, Lapp/personal/habits/DragList;->setOnReorder(Lapp/personal/habits/DragList$OnReorder;)V
  .line 91
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L1
  :L5
  .line 95
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v2, p1
    move-object/from16 v3, p2
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/Hero;->progress(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 96
    const/4 v1, 0
  :L6
    const/4 v2, 4
    if-ge v1, v2, :L7
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    invoke-interface { v6, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L6
  :L7
  .line 97
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9 }, Ljava/util/ArrayList;-><init>()V
  .line 98
    const/4 v1, 0
  .line 99
    move-object/from16 v0, p2
    iget-object v2, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v3, v1
  :L8
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L12
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
  .line 100
    invoke-virtual { v1, v7 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v2
    if-nez v2, :L11
    invoke-interface { v9, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L9
  .line 102
    iget v1, v1, Lapp/personal/habits/Habit;->tod:I
    if-eqz v1, :L25
    const/4 v1, 1
  :L10
    move v3, v1
  .line 103
    goto :L8
  :L11
  .line 101
    const/4 v2, 0
    const/4 v5, 3
    iget v10, v1, Lapp/personal/habits/Habit;->tod:I
    invoke-static { v5, v10 }, Ljava/lang/Math;->min(II)I
    move-result v5
    invoke-static { v2, v5 }, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-interface { v6, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L9
  :L12
  .line 104
    const/4 v1, 4
    new-array v10, v1, [I
    fill-array-data v10, :L26
  .line 105
    array-length v11, v10
    const/4 v1, 0
    move v5, v1
  :L13
    if-ge v5, v11, :L21
    aget v12, v10, v5
  .line 106
    invoke-interface { v6, v12 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
  .line 107
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L15
  :L14
  .line 105
    add-int/lit8 v1, v5, 1
    move v5, v1
    goto :L13
  :L15
  .line 108
    if-eqz v3, :L19
  .line 109
    const/4 v2, 0
  .line 110
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v13
    move v4, v2
  :L16
    invoke-interface { v13 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L18
    invoke-interface { v13 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
    invoke-virtual { v2, v7 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L24
    add-int/lit8 v2, v4, 1
  :L17
    move v4, v2
    goto :L16
  :L18
  .line 111
    iget-object v2, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    sget-object v13, Lapp/personal/habits/HabitsPage;->TOD_ICONS:[Ljava/lang/String;
    aget-object v13, v13, v12
    invoke-static { v12 }, Lapp/personal/habits/Habit;->todName(I)Ljava/lang/String;
    move-result-object v12
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct { v14 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v14, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v14, "/"
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v14
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    sget v14, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v2, v13, v12, v4, v14 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L19
  .line 113
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L20
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L14
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
    const/4 v4, 0
    invoke-direct { p0, v1, v7, v8, v4 }, Lapp/personal/habits/HabitsPage;->card(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Z)Landroid/view/View;
    move-result-object v1
    invoke-direct { p0 }, Lapp/personal/habits/HabitsPage;->cardLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, p1
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L20
  :L21
  .line 115
    invoke-interface { v9 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L23
  .line 116
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "calendar"
    const-string v3, "Not today"
    const/4 v4, 0
    const v5, -0x342c18
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v1
    move-object/from16 v0, p1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 117
    invoke-interface { v9 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L22
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L23
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
    const/4 v3, 1
    invoke-direct { p0, v1, v7, v8, v3 }, Lapp/personal/habits/HabitsPage;->card(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;Z)Landroid/view/View;
    move-result-object v1
    invoke-direct { p0 }, Lapp/personal/habits/HabitsPage;->cardLp()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    move-object/from16 v0, p1
    invoke-virtual { v0, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L22
  :L23
  .line 119
    iget-object v1, p0, Lapp/personal/habits/HabitsPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "Tap a ring to check in \u00b7 tap a habit for stats \u00b7 long-press for more"
    const/high16 v3, 16704
    const v4, -0x342c18
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 120
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 121
    const/4 v2, 0
    const/high16 v3, 16704
    invoke-direct { p0, v3 }, Lapp/personal/habits/HabitsPage;->dp(F)I
    move-result v3
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 122
    move-object/from16 v0, p1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L1
  :L24
    move v2, v4
    goto/16 :L17
  :L25
    move v1, v3
    goto/16 :L10
  .line 104
  :L26
  .array-data 4
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method
