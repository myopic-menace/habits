.class Lapp/personal/habits/HabitEditor$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$avoid:[Z

.field final synthetic val$brChip:Landroid/widget/TextView;

.field final synthetic val$breath:[Z

.field final synthetic val$breathBox:Landroid/widget/LinearLayout;

.field final synthetic val$build:Landroid/widget/TextView;

.field final synthetic val$dayChips:[Landroid/widget/TextView;

.field final synthetic val$dayRow:Landroid/widget/LinearLayout;

.field final synthetic val$dice:[I

.field final synthetic val$diceChip:Landroid/widget/TextView;

.field final synthetic val$diceHint:Landroid/widget/TextView;

.field final synthetic val$diceLabel:Landroid/widget/TextView;

.field final synthetic val$diceRow:Landroid/widget/LinearLayout;

.field final synthetic val$drill:[Z

.field final synthetic val$drillChip:Landroid/widget/TextView;

.field final synthetic val$essChip:Landroid/widget/TextView;

.field final synthetic val$essential:[Z

.field final synthetic val$gentle:[Z

.field final synthetic val$gentleChip:Landroid/widget/TextView;

.field final synthetic val$goal:Landroid/widget/EditText;

.field final synthetic val$goalBox:Landroid/widget/LinearLayout;

.field final synthetic val$journal:[Z

.field final synthetic val$journalBox:Landroid/widget/LinearLayout;

.field final synthetic val$kAmount:Landroid/widget/TextView;

.field final synthetic val$kCheck:Landroid/widget/TextView;

.field final synthetic val$kJournal:Landroid/widget/TextView;

.field final synthetic val$kTimer:Landroid/widget/TextView;

.field final synthetic val$kind:[I

.field final synthetic val$kindHint:Landroid/widget/TextView;

.field final synthetic val$kindsScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$limitRow:Landroid/widget/LinearLayout;

.field final synthetic val$mask:[I

.field final synthetic val$measureLabel:Landroid/widget/TextView;

.field final synthetic val$minLabel:Landroid/widget/TextView;

.field final synthetic val$nag:[I

.field final synthetic val$nagChips:[Landroid/widget/TextView;

.field final synthetic val$nagLabel:Landroid/widget/TextView;

.field final synthetic val$nagScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$pDay:Landroid/widget/TextView;

.field final synthetic val$pWeek:Landroid/widget/TextView;

.field final synthetic val$pack:[Ljava/lang/String;

.field final synthetic val$packChips:[Landroid/widget/TextView;

.field final synthetic val$packHint:Landroid/widget/TextView;

.field final synthetic val$patChips:[Landroid/widget/TextView;

.field final synthetic val$patHint:Landroid/widget/TextView;

.field final synthetic val$patScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$pattern:[I

.field final synthetic val$perDayRow:Landroid/widget/LinearLayout;

.field final synthetic val$quit:Landroid/widget/TextView;

.field final synthetic val$remLabel:Landroid/widget/TextView;

.field final synthetic val$remList:Landroid/widget/LinearLayout;

.field final synthetic val$reminders:Ljava/util/ArrayList;

.field final synthetic val$sDays:Landroid/widget/TextView;

.field final synthetic val$sEvery:Landroid/widget/TextView;

.field final synthetic val$sWeek:Landroid/widget/TextView;

.field final synthetic val$sched:[I

.field final synthetic val$schedLabel:Landroid/widget/TextView;

.field final synthetic val$schedScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$stepRow:Landroid/widget/LinearLayout;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.field final synthetic val$tod:[I

.field final synthetic val$todChips:[Landroid/widget/TextView;

.field final synthetic val$typeHint:Landroid/widget/TextView;

.field final synthetic val$unit:Landroid/widget/EditText;

.field final synthetic val$weekRow:Landroid/widget/LinearLayout;

.field final synthetic val$weekStart:Ljava/time/DayOfWeek;

.field final synthetic val$weeklyTotal:[Z

.method constructor <init>([Z[ILapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;[Landroid/widget/TextView;[Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[ZLandroid/widget/HorizontalScrollView;Landroid/widget/TextView;[I[Landroid/widget/TextView;Landroid/widget/TextView;[ZLandroid/widget/TextView;[ZLandroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;[ILjava/time/DayOfWeek;[Landroid/widget/TextView;[Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[Landroid/widget/TextView;[I[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 69
  .prologue
  .line 360
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$9;->val$avoid:[Z
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$9;->val$kind:[I
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$9;->val$build:Landroid/widget/TextView;
    iput-object p6, p0, Lapp/personal/habits/HabitEditor$9;->val$quit:Landroid/widget/TextView;
    iput-object p7, p0, Lapp/personal/habits/HabitEditor$9;->val$typeHint:Landroid/widget/TextView;
    iput-object p8, p0, Lapp/personal/habits/HabitEditor$9;->val$limitRow:Landroid/widget/LinearLayout;
    iput-object p9, p0, Lapp/personal/habits/HabitEditor$9;->val$measureLabel:Landroid/widget/TextView;
    iput-object p10, p0, Lapp/personal/habits/HabitEditor$9;->val$kindsScroll:Landroid/widget/HorizontalScrollView;
    iput-object p11, p0, Lapp/personal/habits/HabitEditor$9;->val$journal:[Z
    iput-object p12, p0, Lapp/personal/habits/HabitEditor$9;->val$kCheck:Landroid/widget/TextView;
    iput-object p13, p0, Lapp/personal/habits/HabitEditor$9;->val$kJournal:Landroid/widget/TextView;
    iput-object p14, p0, Lapp/personal/habits/HabitEditor$9;->val$journalBox:Landroid/widget/LinearLayout;
    move-object/from16 v0, p15
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$packChips:[Landroid/widget/TextView;
    move-object/from16 v0, p16
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$pack:[Ljava/lang/String;
    move-object/from16 v0, p17
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$packHint:Landroid/widget/TextView;
    move-object/from16 v0, p18
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$breathBox:Landroid/widget/LinearLayout;
    move-object/from16 v0, p19
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$brChip:Landroid/widget/TextView;
    move-object/from16 v0, p20
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$breath:[Z
    move-object/from16 v0, p21
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$patScroll:Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p22
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$patHint:Landroid/widget/TextView;
    move-object/from16 v0, p23
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$pattern:[I
    move-object/from16 v0, p24
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$patChips:[Landroid/widget/TextView;
    move-object/from16 v0, p25
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$gentleChip:Landroid/widget/TextView;
    move-object/from16 v0, p26
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$gentle:[Z
    move-object/from16 v0, p27
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$essChip:Landroid/widget/TextView;
    move-object/from16 v0, p28
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$essential:[Z
    move-object/from16 v0, p29
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$drillChip:Landroid/widget/TextView;
    move-object/from16 v0, p30
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$drill:[Z
    move-object/from16 v0, p31
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$kindHint:Landroid/widget/TextView;
    move-object/from16 v0, p32
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$kAmount:Landroid/widget/TextView;
    move-object/from16 v0, p33
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$kTimer:Landroid/widget/TextView;
    move-object/from16 v0, p34
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$goalBox:Landroid/widget/LinearLayout;
    move-object/from16 v0, p35
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$unit:Landroid/widget/EditText;
    move-object/from16 v0, p36
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$minLabel:Landroid/widget/TextView;
    move-object/from16 v0, p37
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$stepRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p38
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$goal:Landroid/widget/EditText;
    move-object/from16 v0, p39
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$pDay:Landroid/widget/TextView;
    move-object/from16 v0, p40
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$weeklyTotal:[Z
    move-object/from16 v0, p41
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$pWeek:Landroid/widget/TextView;
    move-object/from16 v0, p42
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$schedLabel:Landroid/widget/TextView;
    move-object/from16 v0, p43
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$schedScroll:Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p44
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$sWeek:Landroid/widget/TextView;
    move-object/from16 v0, p45
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    move-object/from16 v0, p46
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$sEvery:Landroid/widget/TextView;
    move-object/from16 v0, p47
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$sDays:Landroid/widget/TextView;
    move-object/from16 v0, p48
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$dayRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p49
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$weekRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p50
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$perDayRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p51
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$mask:[I
    move-object/from16 v0, p52
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$weekStart:Ljava/time/DayOfWeek;
    move-object/from16 v0, p53
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$dayChips:[Landroid/widget/TextView;
    move-object/from16 v0, p54
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$todChips:[Landroid/widget/TextView;
    move-object/from16 v0, p55
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$tod:[I
    move-object/from16 v0, p56
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$remLabel:Landroid/widget/TextView;
    move-object/from16 v0, p57
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$remList:Landroid/widget/LinearLayout;
    move-object/from16 v0, p58
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$reminders:Ljava/util/ArrayList;
    move-object/from16 v0, p59
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$nagLabel:Landroid/widget/TextView;
    move-object/from16 v0, p60
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$nagScroll:Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p61
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$nagChips:[Landroid/widget/TextView;
    move-object/from16 v0, p62
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$nag:[I
    move-object/from16 v0, p63
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$dice:[I
    move-object/from16 v0, p64
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$diceChip:Landroid/widget/TextView;
    move-object/from16 v0, p65
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$diceHint:Landroid/widget/TextView;
    move-object/from16 v0, p66
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$diceLabel:Landroid/widget/TextView;
    move-object/from16 v0, p67
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$diceRow:Landroid/widget/LinearLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 15
  .prologue
    const/high16 v13, 16792
    const/4 v12, 2
    const/4 v1, 1
    const/16 v3, 8
    const/4 v2, 0
  .line 362
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$avoid:[Z
    aget-boolean v7, v0, v2
  .line 363
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$kind:[I
    aget v4, v0, v2
  .line 364
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$build:Landroid/widget/TextView;
    if-nez v7, :L10
    move v0, v1
  :L0
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v6, v8, v0, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 365
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$9;->val$quit:Landroid/widget/TextView;
    sget v8, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v5, v6, v7, v8 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 366
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$typeHint:Landroid/widget/TextView;
    if-eqz v7, :L11
    const-string v0, "Counts up on its own every day. Tap it only when you slip."
  :L1
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 368
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$limitRow:Landroid/widget/LinearLayout;
    if-eqz v7, :L12
    move v0, v2
  :L2
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 369
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$measureLabel:Landroid/widget/TextView;
    if-eqz v7, :L13
    move v0, v3
  :L3
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 370
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$kindsScroll:Landroid/widget/HorizontalScrollView;
    if-eqz v7, :L14
    move v0, v3
  :L4
    invoke-virtual { v5, v0 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
  .line 371
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$journal:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L15
    if-nez v7, :L15
    move v6, v1
  :L5
  .line 372
    if-eqz v6, :L128
    move v0, v2
  :L6
  .line 373
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$kCheck:Landroid/widget/TextView;
    if-nez v0, :L16
    if-nez v6, :L16
    move v4, v1
  :L7
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v4, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 374
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$kJournal:Landroid/widget/TextView;
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v8, v6, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 375
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$journalBox:Landroid/widget/LinearLayout;
    if-eqz v6, :L17
    move v4, v2
  :L8
    invoke-virtual { v5, v4 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    move v4, v2
  :L9
  .line 376
    sget-object v5, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    array-length v5, v5
    if-ge v4, v5, :L18
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$packChips:[Landroid/widget/TextView;
    aget-object v9, v9, v4
    sget-object v10, Lapp/personal/habits/Mind;->HABIT_PACKS:[Lapp/personal/habits/Mind$Pack;
    aget-object v10, v10, v4
    iget-object v10, v10, Lapp/personal/habits/Mind$Pack;->key:Ljava/lang/String;
    iget-object v11, p0, Lapp/personal/habits/HabitEditor$9;->val$pack:[Ljava/lang/String;
    aget-object v11, v11, v2
    invoke-virtual { v10, v11 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v10, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v4, v4, 1
    goto :L9
  :L10
    move v0, v2
  .line 364
    goto/16 :L0
  :L11
  .line 367
    const-string v0, "Check it off, log an amount, or time it."
    goto :L1
  :L12
    move v0, v3
  .line 368
    goto :L2
  :L13
    move v0, v2
  .line 369
    goto :L3
  :L14
    move v0, v2
  .line 370
    goto :L4
  :L15
    move v6, v2
  .line 371
    goto :L5
  :L16
    move v4, v2
  .line 373
    goto :L7
  :L17
    move v4, v3
  .line 375
    goto :L8
  :L18
  .line 377
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$pack:[Ljava/lang/String;
    aget-object v4, v4, v2
    invoke-static { v4 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v4
  .line 378
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$packHint:Landroid/widget/TextView;
    sget-object v8, Lapp/personal/habits/Mind;->REFLECT:Lapp/personal/habits/Mind$Pack;
    if-ne v4, v8, :L28
    const-string v4, "One open question a day, to think something through."
  :L19
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 380
    if-ne v0, v12, :L29
    if-nez v7, :L29
    if-nez v6, :L29
    move v4, v1
  :L20
  .line 381
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$breathBox:Landroid/widget/LinearLayout;
    if-eqz v4, :L30
    move v5, v2
  :L21
    invoke-virtual { v8, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 382
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$brChip:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$breath:[Z
    aget-boolean v5, v5, v2
    if-eqz v5, :L31
    const-string v5, "\ue00b  Guided breathing"
  :L22
    invoke-virtual { v8, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 383
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$brChip:Landroid/widget/TextView;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$breath:[Z
    aget-boolean v10, v10, v2
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v10, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 384
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$patScroll:Landroid/widget/HorizontalScrollView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$breath:[Z
    aget-boolean v5, v5, v2
    if-eqz v5, :L32
    move v5, v2
  :L23
    invoke-virtual { v8, v5 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
  .line 385
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$patHint:Landroid/widget/TextView;
    if-eqz v4, :L33
    move v4, v2
  :L24
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 386
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$patHint:Landroid/widget/TextView;
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$breath:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L34
  .line 387
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v8, Lapp/personal/habits/Breathe;->NOTES:[Ljava/lang/String;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$pattern:[I
    aget v9, v9, v2
    sget-object v10, Lapp/personal/habits/Breathe;->NAMES:[Ljava/lang/String;
    array-length v10, v10
    add-int/lit8 v10, v10, -1
  .line 386
    invoke-static { v9, v10 }, Ljava/lang/Math;->min(II)I
    move-result v9
    aget-object v8, v8, v9
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v8, " Tapping the ring opens the breathing screen and logs the minutes."
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L25
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    move v4, v2
  :L26
  .line 389
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$patChips:[Landroid/widget/TextView;
    array-length v5, v5
    if-ge v4, v5, :L36
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$patChips:[Landroid/widget/TextView;
    aget-object v10, v5, v4
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$pattern:[I
    aget v5, v5, v2
    if-ne v5, v4, :L35
    move v5, v1
  :L27
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v10, v5, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v4, v4, 1
    goto :L26
  :L28
  .line 379
    const-string v4, "Just blank lines, no prompts."
    goto/16 :L19
  :L29
    move v4, v2
  .line 380
    goto/16 :L20
  :L30
    move v5, v3
  .line 381
    goto/16 :L21
  :L31
  .line 382
    const-string v5, "Guided breathing"
    goto :L22
  :L32
    move v5, v3
  .line 384
    goto :L23
  :L33
    move v4, v3
  .line 385
    goto :L24
  :L34
  .line 388
    const-string v4, "Turn on to do this habit with an animated breathing guide."
    goto :L25
  :L35
    move v5, v2
  .line 389
    goto :L27
  :L36
  .line 390
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$gentleChip:Landroid/widget/TextView;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$gentle:[Z
    aget-boolean v9, v9, v2
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v8, v9, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 391
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$essChip:Landroid/widget/TextView;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$essential:[Z
    aget-boolean v9, v9, v2
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v8, v9, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 392
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$drillChip:Landroid/widget/TextView;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$drill:[Z
    aget-boolean v9, v9, v2
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v8, v9, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 393
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$gentleChip:Landroid/widget/TextView;
    if-eqz v7, :L69
    move v4, v3
  :L37
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 394
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$kindHint:Landroid/widget/TextView;
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$gentle:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L70
    if-nez v7, :L70
    const-string v4, "Gentle: a missed day pauses the streak; it only resets after 3 misses in a row. "
  :L38
    invoke-virtual { v8, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
  .line 395
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$essential:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L71
    const-string v4, "Essential: stays on Today when you mark a low day. "
  :L39
    invoke-virtual { v8, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
  .line 396
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$drill:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L72
    const-string v4, "Paused on drill days (set them in Settings)."
  :L40
    invoke-virtual { v8, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  .line 394
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 397
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$kCheck:Landroid/widget/TextView;
    if-nez v0, :L73
    if-nez v6, :L73
    move v4, v1
  :L41
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v4, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 398
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$kAmount:Landroid/widget/TextView;
    if-ne v0, v1, :L74
    move v4, v1
  :L42
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v4, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 399
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$kTimer:Landroid/widget/TextView;
    if-ne v0, v12, :L75
    move v4, v1
  :L43
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v4, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 400
    if-nez v7, :L76
    if-eqz v0, :L76
    if-nez v6, :L76
    move v4, v1
  :L44
  .line 401
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$goalBox:Landroid/widget/LinearLayout;
    if-eqz v4, :L77
    move v5, v2
  :L45
    invoke-virtual { v8, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 402
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$unit:Landroid/widget/EditText;
    if-ne v0, v1, :L78
    move v5, v2
  :L46
    invoke-virtual { v8, v5 }, Landroid/widget/EditText;->setVisibility(I)V
  .line 403
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$minLabel:Landroid/widget/TextView;
    if-ne v0, v12, :L79
    move v5, v2
  :L47
    invoke-virtual { v8, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 404
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$stepRow:Landroid/widget/LinearLayout;
    if-ne v0, v1, :L80
    move v5, v2
  :L48
    invoke-virtual { v8, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 405
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$goal:Landroid/widget/EditText;
    if-ne v0, v12, :L81
    const-string v5, "30"
  :L49
    invoke-virtual { v8, v5 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 406
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$pDay:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$weeklyTotal:[Z
    aget-boolean v5, v5, v2
    if-nez v5, :L82
    move v5, v1
  :L50
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v10, v5, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 407
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$pWeek:Landroid/widget/TextView;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$weeklyTotal:[Z
    aget-boolean v10, v10, v2
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v8, v9, v10, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 409
    if-nez v7, :L83
    if-eqz v4, :L51
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$weeklyTotal:[Z
    aget-boolean v4, v4, v2
    if-nez v4, :L83
  :L51
    move v4, v1
  :L52
  .line 410
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$schedLabel:Landroid/widget/TextView;
    if-eqz v4, :L84
    move v5, v2
  :L53
    invoke-virtual { v8, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 411
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$schedScroll:Landroid/widget/HorizontalScrollView;
    if-eqz v4, :L85
    move v5, v2
  :L54
    invoke-virtual { v8, v5 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
  .line 412
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$sWeek:Landroid/widget/TextView;
    if-eqz v0, :L55
    if-eqz v6, :L86
  :L55
    move v5, v2
  :L56
    invoke-virtual { v8, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 413
    if-eqz v0, :L57
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    if-ne v5, v12, :L57
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aput v2, v5, v2
  :L57
  .line 414
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$sEvery:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    if-eqz v5, :L58
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    const/4 v11, 3
    if-ne v5, v11, :L87
  :L58
    move v5, v1
  :L59
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v10, v5, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 415
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$sDays:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    if-ne v5, v1, :L88
    move v5, v1
  :L60
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v10, v5, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 416
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v9, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v10, p0, Lapp/personal/habits/HabitEditor$9;->val$sWeek:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    if-ne v5, v12, :L89
    move v5, v1
  :L61
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v10, v5, v11 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 417
    iget-object v8, p0, Lapp/personal/habits/HabitEditor$9;->val$dayRow:Landroid/widget/LinearLayout;
    if-eqz v4, :L90
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v5, v5, v2
    if-ne v5, v1, :L90
    move v5, v2
  :L62
    invoke-virtual { v8, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 418
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$weekRow:Landroid/widget/LinearLayout;
    if-eqz v4, :L91
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v4, v4, v2
    if-ne v4, v12, :L91
    move v4, v2
  :L63
    invoke-virtual { v5, v4 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 419
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$perDayRow:Landroid/widget/LinearLayout;
    if-nez v7, :L92
    if-nez v6, :L92
    if-nez v0, :L92
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$sched:[I
    aget v0, v0, v2
    if-eq v0, v12, :L92
    move v0, v2
  :L64
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    move v5, v2
  :L65
  .line 420
    const/4 v0, 7
    if-ge v5, v0, :L96
  .line 421
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$mask:[I
    aget v0, v0, v2
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$weekStart:Ljava/time/DayOfWeek;
    int-to-long v8, v5
    invoke-virtual { v4, v8, v9 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v4
    invoke-static { v4 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v4
    and-int/2addr v0, v4
    if-eqz v0, :L93
    move v0, v1
  :L66
  .line 422
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$dayChips:[Landroid/widget/TextView;
    aget-object v6, v4, v5
    if-eqz v0, :L94
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
  :L67
    invoke-virtual { v6, v4 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 423
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$dayChips:[Landroid/widget/TextView;
    aget-object v4, v4, v5
    if-eqz v0, :L95
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v6, v13 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L68
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 420
    add-int/lit8 v0, v5, 1
    move v5, v0
    goto :L65
  :L69
    move v4, v2
  .line 393
    goto/16 :L37
  :L70
  .line 394
    const-string v4, ""
    goto/16 :L38
  :L71
  .line 395
    const-string v4, "On a low day this pauses without breaking anything. "
    goto/16 :L39
  :L72
  .line 396
    const-string v4, ""
    goto/16 :L40
  :L73
    move v4, v2
  .line 397
    goto/16 :L41
  :L74
    move v4, v2
  .line 398
    goto/16 :L42
  :L75
    move v4, v2
  .line 399
    goto/16 :L43
  :L76
    move v4, v2
  .line 400
    goto/16 :L44
  :L77
    move v5, v3
  .line 401
    goto/16 :L45
  :L78
    move v5, v3
  .line 402
    goto/16 :L46
  :L79
    move v5, v3
  .line 403
    goto/16 :L47
  :L80
    move v5, v3
  .line 404
    goto/16 :L48
  :L81
  .line 405
    const-string v5, "8"
    goto/16 :L49
  :L82
    move v5, v2
  .line 406
    goto/16 :L50
  :L83
    move v4, v2
  .line 409
    goto/16 :L52
  :L84
    move v5, v3
  .line 410
    goto/16 :L53
  :L85
    move v5, v3
  .line 411
    goto/16 :L54
  :L86
    move v5, v3
  .line 412
    goto/16 :L56
  :L87
    move v5, v2
  .line 414
    goto/16 :L59
  :L88
    move v5, v2
  .line 415
    goto/16 :L60
  :L89
    move v5, v2
  .line 416
    goto/16 :L61
  :L90
    move v5, v3
  .line 417
    goto/16 :L62
  :L91
    move v4, v3
  .line 418
    goto/16 :L63
  :L92
    move v0, v3
  .line 419
    goto/16 :L64
  :L93
    move v0, v2
  .line 421
    goto :L66
  :L94
  .line 422
    const v4, -0xb0906
    goto :L67
  :L95
  .line 423
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    const v6, 0x14ffffff
    const v8, 0x21ffffff
    invoke-static { v0, v6, v8, v13 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L68
  :L96
    move v4, v2
  :L97
  .line 425
    const/4 v0, 4
    if-ge v4, v0, :L100
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$todChips:[Landroid/widget/TextView;
    aget-object v8, v0, v4
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$tod:[I
    aget v0, v0, v2
    if-ne v0, v4, :L99
    move v0, v1
  :L98
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v6, v8, v0, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v0, v4, 1
    move v4, v0
    goto :L97
  :L99
    move v0, v2
    goto :L98
  :L100
  .line 426
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$remLabel:Landroid/widget/TextView;
    if-eqz v7, :L108
    move v0, v3
  :L101
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 427
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$remList:Landroid/widget/LinearLayout;
    if-eqz v7, :L109
    move v0, v3
  :L102
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 428
    if-nez v7, :L110
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L110
    move v0, v1
  :L103
  .line 429
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$nagLabel:Landroid/widget/TextView;
    if-eqz v0, :L111
    move v4, v2
  :L104
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 430
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$nagScroll:Landroid/widget/HorizontalScrollView;
    if-eqz v0, :L112
    move v0, v2
  :L105
    invoke-virtual { v4, v0 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
    move v0, v2
  :L106
  .line 431
    invoke-static { }, Lapp/personal/habits/HabitEditor;->access$000()[I
    move-result-object v4
    array-length v4, v4
    if-ge v0, v4, :L114
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v6, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$nagChips:[Landroid/widget/TextView;
    aget-object v8, v4, v0
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$nag:[I
    aget v4, v4, v2
    invoke-static { }, Lapp/personal/habits/HabitEditor;->access$000()[I
    move-result-object v9
    aget v9, v9, v0
    if-ne v4, v9, :L113
    move v4, v1
  :L107
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v5, v6, v8, v4, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v0, v0, 1
    goto :L106
  :L108
    move v0, v2
  .line 426
    goto :L101
  :L109
    move v0, v2
  .line 427
    goto :L102
  :L110
    move v0, v2
  .line 428
    goto :L103
  :L111
    move v4, v3
  .line 429
    goto :L104
  :L112
    move v0, v3
  .line 430
    goto :L105
  :L113
    move v4, v2
  .line 431
    goto :L107
  :L114
  .line 432
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$dice:[I
    aget v0, v0, v2
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$reminders:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L121
  :L115
    invoke-static { v0, v1 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v1
  .line 433
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$diceChip:Landroid/widget/TextView;
    if-eqz v1, :L122
    const-string v0, "\ue00b  In \u201cPick one for me\u201d"
  :L116
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 434
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/HabitEditor$9;->val$diceChip:Landroid/widget/TextView;
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v4, v5, v1, v6 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 435
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$9;->val$diceHint:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$dice:[I
    aget v0, v0, v2
    if-nez v0, :L123
    if-nez v1, :L123
    const-string v0, "Left out because it has set reminder times. Tap to include it anyway."
  :L117
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 438
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$9;->val$diceLabel:Landroid/widget/TextView;
    if-eqz v7, :L125
    move v0, v3
  :L118
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 439
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$9;->val$diceRow:Landroid/widget/LinearLayout;
    if-eqz v7, :L126
    move v0, v3
  :L119
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 440
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$9;->val$diceHint:Landroid/widget/TextView;
    if-eqz v7, :L127
  :L120
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 441
    return-void
  :L121
    move v1, v2
  .line 432
    goto :L115
  :L122
  .line 433
    const-string v0, "In \u201cPick one for me\u201d"
    goto :L116
  :L123
  .line 436
    if-eqz v1, :L124
    const-string v0, "The dice can pick this when you can't decide what to do next."
    goto :L117
  :L124
  .line 437
    const-string v0, "The dice will never pick this."
    goto :L117
  :L125
    move v0, v2
  .line 438
    goto :L118
  :L126
    move v0, v2
  .line 439
    goto :L119
  :L127
    move v3, v2
  .line 440
    goto :L120
  :L128
    move v0, v4
    goto/16 :L6
.end method
