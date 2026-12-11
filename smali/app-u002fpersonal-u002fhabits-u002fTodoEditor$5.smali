.class Lapp/personal/habits/TodoEditor$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$after:Landroid/widget/TextView;

.field final synthetic val$clearDate:Landroid/widget/TextView;

.field final synthetic val$clearTime:Landroid/widget/TextView;

.field final synthetic val$d0:Lapp/personal/habits/Store$Data;

.field final synthetic val$date:[Ljava/time/LocalDate;

.field final synthetic val$dateBtn:Landroid/widget/TextView;

.field final synthetic val$dateLabel:Landroid/widget/TextView;

.field final synthetic val$dayChips:[Landroid/widget/TextView;

.field final synthetic val$dayRow:Landroid/widget/LinearLayout;

.field final synthetic val$dice:[I

.field final synthetic val$diceBox:Landroid/widget/LinearLayout;

.field final synthetic val$diceChip:Landroid/widget/TextView;

.field final synthetic val$diceHint:Landroid/widget/TextView;

.field final synthetic val$drawRef:[Ljava/lang/Runnable;

.field final synthetic val$every:[I

.field final synthetic val$everyRow:Landroid/widget/LinearLayout;

.field final synthetic val$fixed:Landroid/widget/TextView;

.field final synthetic val$fromDone:[Z

.field final synthetic val$fromHint:Landroid/widget/TextView;

.field final synthetic val$fromScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$list:[Ljava/lang/String;

.field final synthetic val$lists:Landroid/widget/LinearLayout;

.field final synthetic val$mChips:[Landroid/widget/TextView;

.field final synthetic val$mask:[I

.field final synthetic val$mdays:[J

.field final synthetic val$monthGrid:Landroid/widget/LinearLayout;

.field final synthetic val$nag:[I

.field final synthetic val$nagChips:[Landroid/widget/TextView;

.field final synthetic val$nagLabel:Landroid/widget/TextView;

.field final synthetic val$nagScroll:Landroid/widget/HorizontalScrollView;

.field final synthetic val$quest:[Z

.field final synthetic val$questChip:Landroid/widget/TextView;

.field final synthetic val$questHint:Landroid/widget/TextView;

.field final synthetic val$rep:[Lapp/personal/habits/Repeat;

.field final synthetic val$repChips:[Landroid/widget/TextView;

.field final synthetic val$roll:[Z

.field final synthetic val$rollChip:Landroid/widget/TextView;

.field final synthetic val$rollHint:Landroid/widget/TextView;

.field final synthetic val$sched:Landroid/widget/LinearLayout;

.field final synthetic val$th:Lapp/personal/habits/U$Theme;

.field final synthetic val$time:[I

.field final synthetic val$timeBtn:Landroid/widget/TextView;

.field final synthetic val$today:Ljava/time/LocalDate;

.field final synthetic val$unitText:Landroid/widget/TextView;

.field final synthetic val$weekStart:Ljava/time/DayOfWeek;

.method constructor <init>(Lapp/personal/habits/Store$Data;[Ljava/lang/String;Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;Landroid/widget/LinearLayout;[Lapp/personal/habits/Repeat;[Landroid/widget/TextView;Landroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;Landroid/widget/TextView;[ILandroid/widget/TextView;[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Landroid/widget/TextView;[ILjava/time/DayOfWeek;[Landroid/widget/TextView;[JLandroid/widget/TextView;Landroid/widget/TextView;[Ljava/time/LocalDate;Ljava/time/LocalDate;Landroid/widget/TextView;Landroid/widget/TextView;[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;[Landroid/widget/TextView;[I[ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 48
  .prologue
  .line 340
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$5;->val$d0:Lapp/personal/habits/Store$Data;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$5;->val$list:[Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$5;->val$questChip:Landroid/widget/TextView;
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    iput-object p5, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p6, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iput-object p7, p0, Lapp/personal/habits/TodoEditor$5;->val$questHint:Landroid/widget/TextView;
    iput-object p8, p0, Lapp/personal/habits/TodoEditor$5;->val$lists:Landroid/widget/LinearLayout;
    iput-object p9, p0, Lapp/personal/habits/TodoEditor$5;->val$drawRef:[Ljava/lang/Runnable;
    iput-object p10, p0, Lapp/personal/habits/TodoEditor$5;->val$sched:Landroid/widget/LinearLayout;
    iput-object p11, p0, Lapp/personal/habits/TodoEditor$5;->val$rep:[Lapp/personal/habits/Repeat;
    iput-object p12, p0, Lapp/personal/habits/TodoEditor$5;->val$repChips:[Landroid/widget/TextView;
    iput-object p13, p0, Lapp/personal/habits/TodoEditor$5;->val$rollChip:Landroid/widget/TextView;
    iput-object p14, p0, Lapp/personal/habits/TodoEditor$5;->val$roll:[Z
    move-object/from16 v0, p15
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$rollHint:Landroid/widget/TextView;
    move-object/from16 v0, p16
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$everyRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p17
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fromScroll:Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p18
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fromHint:Landroid/widget/TextView;
    move-object/from16 v0, p19
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$unitText:Landroid/widget/TextView;
    move-object/from16 v0, p20
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$every:[I
    move-object/from16 v0, p21
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fixed:Landroid/widget/TextView;
    move-object/from16 v0, p22
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fromDone:[Z
    move-object/from16 v0, p23
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$after:Landroid/widget/TextView;
    move-object/from16 v0, p24
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dayRow:Landroid/widget/LinearLayout;
    move-object/from16 v0, p25
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$monthGrid:Landroid/widget/LinearLayout;
    move-object/from16 v0, p26
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dayChips:[Landroid/widget/TextView;
    move-object/from16 v0, p27
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mask:[I
    move-object/from16 v0, p28
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$weekStart:Ljava/time/DayOfWeek;
    move-object/from16 v0, p29
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mChips:[Landroid/widget/TextView;
    move-object/from16 v0, p30
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mdays:[J
    move-object/from16 v0, p31
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dateLabel:Landroid/widget/TextView;
    move-object/from16 v0, p32
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dateBtn:Landroid/widget/TextView;
    move-object/from16 v0, p33
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    move-object/from16 v0, p34
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$today:Ljava/time/LocalDate;
    move-object/from16 v0, p35
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$clearDate:Landroid/widget/TextView;
    move-object/from16 v0, p36
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$timeBtn:Landroid/widget/TextView;
    move-object/from16 v0, p37
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    move-object/from16 v0, p38
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$clearTime:Landroid/widget/TextView;
    move-object/from16 v0, p39
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$nagLabel:Landroid/widget/TextView;
    move-object/from16 v0, p40
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$nagScroll:Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p41
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$nagChips:[Landroid/widget/TextView;
    move-object/from16 v0, p42
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$nag:[I
    move-object/from16 v0, p43
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dice:[I
    move-object/from16 v0, p44
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$diceChip:Landroid/widget/TextView;
    move-object/from16 v0, p45
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$diceHint:Landroid/widget/TextView;
    move-object/from16 v0, p46
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$diceBox:Landroid/widget/LinearLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 15
  .prologue
    const/4 v0, -2
    const/4 v7, 1
    const/16 v8, 8
    const/4 v2, 0
  .line 342
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$d0:Lapp/personal/habits/Store$Data;
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$list:[Ljava/lang/String;
    aget-object v3, v3, v2
    invoke-virtual { v1, v3 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v1
  .line 343
    if-eqz v1, :L5
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-eqz v1, :L5
    move v6, v7
  :L0
  .line 344
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$questChip:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    aget-boolean v1, v1, v2
    if-eqz v1, :L6
    const-string v1, "\ue005  Side quest"
  :L1
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 345
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$questChip:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    aget-boolean v5, v5, v2
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v3, v4, v5, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 346
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$questChip:Landroid/widget/TextView;
    if-eqz v6, :L7
    move v1, v8
  :L2
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 347
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$questHint:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    aget-boolean v1, v1, v2
    if-eqz v1, :L8
    if-nez v6, :L8
    move v1, v2
  :L3
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 348
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$lists:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 349
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$d0:Lapp/personal/habits/Store$Data;
    iget-object v1, v1, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L4
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L9
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/TodoList;
  .line 350
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, v1, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    iget-object v10, v1, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v11, p0, Lapp/personal/habits/TodoEditor$5;->val$list:[Ljava/lang/String;
    aget-object v11, v11, v2
    invoke-virtual { v10, v11 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    iget v11, v1, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v3, v4, v5, v10, v11 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v10
  .line 351
    new-instance v3, Lapp/personal/habits/TodoEditor$5$1;
    invoke-direct { v3, p0, v1 }, Lapp/personal/habits/TodoEditor$5$1;-><init>(Lapp/personal/habits/TodoEditor$5;Lapp/personal/habits/TodoList;)V
    invoke-static { v10, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 354
    iget-object v11, p0, Lapp/personal/habits/TodoEditor$5;->val$lists:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16640
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    move v1, v0
    move v3, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v11, v10, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L4
  :L5
    move v6, v2
  .line 343
    goto :L0
  :L6
  .line 344
    const-string v1, "\ue005  Make it a side quest"
    goto :L1
  :L7
    move v1, v2
  .line 346
    goto :L2
  :L8
    move v1, v8
  .line 347
    goto :L3
  :L9
  .line 356
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$sched:Landroid/widget/LinearLayout;
    if-nez v6, :L10
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L14
  :L10
    move v0, v8
  :L11
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 357
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$rep:[Lapp/personal/habits/Repeat;
    aget-object v3, v0, v2
    move v0, v2
  :L12
  .line 358
    invoke-static { }, Lapp/personal/habits/TodoEditor;->access$100()[Lapp/personal/habits/Repeat;
    move-result-object v1
    array-length v1, v1
    if-ge v0, v1, :L16
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$repChips:[Landroid/widget/TextView;
    aget-object v9, v1, v0
    invoke-static { }, Lapp/personal/habits/TodoEditor;->access$100()[Lapp/personal/habits/Repeat;
    move-result-object v1
    aget-object v1, v1, v0
    if-ne v1, v3, :L15
    move v1, v7
  :L13
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v4, v5, v9, v1, v10 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v0, v0, 1
    goto :L12
  :L14
    move v0, v2
  .line 356
    goto :L11
  :L15
    move v1, v2
  .line 358
    goto :L13
  :L16
  .line 359
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$rollChip:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$roll:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L30
    const-string v0, "\ue00b  Don't pile up"
  :L17
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 360
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$rollChip:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$5;->val$roll:[Z
    aget-boolean v5, v5, v2
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v4, v5, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 361
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$rollChip:Landroid/widget/TextView;
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v3, v0, :L31
    move v0, v8
  :L18
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 362
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$rollHint:Landroid/widget/TextView;
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v3, v0, :L32
    move v0, v8
  :L19
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 363
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$rollHint:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$roll:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L33
    const-string v0, "If you miss it, it quietly moves to today instead of showing as overdue."
  :L20
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 365
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$everyRow:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v0
    if-eqz v0, :L34
    move v0, v2
  :L21
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 366
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$fromScroll:Landroid/widget/HorizontalScrollView;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v0
    if-eqz v0, :L35
    move v0, v2
  :L22
    invoke-virtual { v1, v0 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
  .line 367
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$fromHint:Landroid/widget/TextView;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v0
    if-eqz v0, :L36
    move v0, v2
  :L23
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 368
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$unitText:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$every:[I
    aget v1, v1, v2
    invoke-static { v3, v1 }, Lapp/personal/habits/TodoEditor;->access$000(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 369
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$5;->val$fixed:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fromDone:[Z
    aget-boolean v0, v0, v2
    if-nez v0, :L37
    move v0, v7
  :L24
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1, v4, v5, v0, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 370
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$after:Landroid/widget/TextView;
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$5;->val$fromDone:[Z
    aget-boolean v5, v5, v2
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v4, v5, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 371
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$fromHint:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$fromDone:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L38
  .line 372
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Comes back "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$every:[I
    aget v4, v4, v2
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$every:[I
    aget v4, v4, v2
    invoke-static { v3, v4 }, Lapp/personal/habits/TodoEditor;->access$000(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " after you check it off."
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L25
  .line 371
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 374
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$dayRow:Landroid/widget/LinearLayout;
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v0, :L39
    move v0, v2
  :L26
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 375
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$monthGrid:Landroid/widget/LinearLayout;
    sget-object v0, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v0, :L40
    move v0, v2
  :L27
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    move v1, v2
  :L28
  .line 376
    const/4 v0, 7
    if-ge v1, v0, :L42
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dayChips:[Landroid/widget/TextView;
    aget-object v5, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mask:[I
    aget v0, v0, v2
    iget-object v9, p0, Lapp/personal/habits/TodoEditor$5;->val$weekStart:Ljava/time/DayOfWeek;
    int-to-long v10, v1
    invoke-virtual { v9, v10, v11 }, Ljava/time/DayOfWeek;->plus(J)Ljava/time/DayOfWeek;
    move-result-object v9
    invoke-static { v9 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v9
    and-int/2addr v0, v9
    if-eqz v0, :L41
    move v0, v7
  :L29
    const/high16 v9, 16792
    invoke-static { v4, v5, v0, v9 }, Lapp/personal/habits/TodoEditor;->access$200(Lapp/personal/habits/MainActivity;Landroid/widget/TextView;ZF)V
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L28
  :L30
  .line 359
    const-string v0, "Don't pile up"
    goto/16 :L17
  :L31
    move v0, v2
  .line 361
    goto/16 :L18
  :L32
    move v0, v2
  .line 362
    goto/16 :L19
  :L33
  .line 364
    const-string v0, "If you miss it, it stays overdue until you do it."
    goto/16 :L20
  :L34
    move v0, v8
  .line 365
    goto/16 :L21
  :L35
    move v0, v8
  .line 366
    goto/16 :L22
  :L36
    move v0, v8
  .line 367
    goto/16 :L23
  :L37
    move v0, v2
  .line 369
    goto/16 :L24
  :L38
  .line 373
    const-string v0, "Stays on schedule even if you finish it late or early."
    goto :L25
  :L39
    move v0, v8
  .line 374
    goto :L26
  :L40
    move v0, v8
  .line 375
    goto :L27
  :L41
    move v0, v2
  .line 376
    goto :L29
  :L42
    move v1, v2
  :L43
  .line 377
    const/16 v0, 32
    if-ge v1, v0, :L46
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mChips:[Landroid/widget/TextView;
    aget-object v5, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$mdays:[J
    aget-wide v10, v0, v2
    shr-long/2addr v10, v1
    const-wide/16 v12, 1
    and-long/2addr v10, v12
    const-wide/16 v12, 0
    cmp-long v0, v10, v12
    if-eqz v0, :L45
    move v0, v7
  :L44
    const/high16 v9, 16776
    invoke-static { v4, v5, v0, v9 }, Lapp/personal/habits/TodoEditor;->access$200(Lapp/personal/habits/MainActivity;Landroid/widget/TextView;ZF)V
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L43
  :L45
    move v0, v2
    goto :L44
  :L46
  .line 378
    sget-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v3, v0, :L58
  .line 379
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dateLabel:Landroid/widget/TextView;
    const-string v1, "DUE"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 380
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$dateBtn:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
    if-nez v0, :L56
    const-string v0, "No date"
  :L47
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 381
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$clearDate:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
    if-nez v0, :L57
    move v0, v8
  :L48
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L49
  .line 393
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$timeBtn:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v0, v0, v2
    if-gez v0, :L63
    const-string v0, "No reminder"
  :L50
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 394
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$clearTime:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v0, v0, v2
    if-gez v0, :L64
    move v0, v8
  :L51
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 395
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$nagLabel:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v0, v0, v2
    if-gez v0, :L65
    move v0, v8
  :L52
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 396
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$nagScroll:Landroid/widget/HorizontalScrollView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v0, v0, v2
    if-gez v0, :L66
    move v0, v8
  :L53
    invoke-virtual { v1, v0 }, Landroid/widget/HorizontalScrollView;->setVisibility(I)V
    move v0, v2
  :L54
  .line 397
    invoke-static { }, Lapp/personal/habits/TodoEditor;->access$300()[I
    move-result-object v1
    array-length v1, v1
    if-ge v0, v1, :L68
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$nagChips:[Landroid/widget/TextView;
    aget-object v5, v1, v0
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$nag:[I
    aget v1, v1, v2
    invoke-static { }, Lapp/personal/habits/TodoEditor;->access$300()[I
    move-result-object v9
    aget v9, v9, v0
    if-ne v1, v9, :L67
    move v1, v7
  :L55
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v1, v9 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
    add-int/lit8 v0, v0, 1
    goto :L54
  :L56
  .line 380
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    goto :L47
  :L57
    move v0, v2
  .line 381
    goto :L48
  :L58
  .line 383
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
    if-nez v0, :L59
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$today:Ljava/time/LocalDate;
    aput-object v1, v0, v2
  :L59
  .line 384
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$dateLabel:Landroid/widget/TextView;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v0
    if-eqz v0, :L62
    const-string v0, "NEXT DUE"
  :L60
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 385
    new-instance v0, Lapp/personal/habits/Todo;
    invoke-direct { v0 }, Lapp/personal/habits/Todo;-><init>()V
  .line 386
    iput-object v3, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 387
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$mask:[I
    aget v1, v1, v2
    iput v1, v0, Lapp/personal/habits/Todo;->dayMask:I
  .line 388
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$mdays:[J
    aget-wide v4, v1, v2
    iput-wide v4, v0, Lapp/personal/habits/Todo;->monthDays:J
  .line 389
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v1, v1, v2
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Todo;->firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
  .line 390
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$5;->val$dateBtn:Landroid/widget/TextView;
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v3
    if-eqz v3, :L61
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
  :L61
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 391
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$clearDate:Landroid/widget/TextView;
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L49
  :L62
  .line 384
    const-string v0, "STARTING"
    goto :L60
  :L63
  .line 393
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "\ue002 "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v4, v4, v2
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L50
  :L64
    move v0, v2
  .line 394
    goto/16 :L51
  :L65
    move v0, v2
  .line 395
    goto/16 :L52
  :L66
    move v0, v2
  .line 396
    goto/16 :L53
  :L67
    move v1, v2
  .line 397
    goto/16 :L55
  :L68
  .line 398
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$time:[I
    aget v0, v0, v2
    if-ltz v0, :L73
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$quest:[Z
    aget-boolean v0, v0, v2
    if-nez v0, :L73
  :L69
  .line 399
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dice:[I
    aget v0, v0, v2
    invoke-static { v0, v7 }, Lapp/personal/habits/Habit;->inDice(IZ)Z
    move-result v1
  .line 400
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$diceChip:Landroid/widget/TextView;
    if-eqz v1, :L74
    const-string v0, "\ue00b  In \u201cPick one for me\u201d"
  :L70
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 401
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$5;->val$diceChip:Landroid/widget/TextView;
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v3, v4, v1, v5 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 402
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$5;->val$diceHint:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$dice:[I
    aget v0, v0, v2
    if-nez v0, :L75
    if-nez v1, :L75
    const-string v0, "Left out because it has a set time. Tap to include it anyway."
  :L71
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 405
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$5;->val$diceBox:Landroid/widget/LinearLayout;
    if-eqz v6, :L77
  :L72
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 406
    return-void
  :L73
    move v7, v2
  .line 398
    goto :L69
  :L74
  .line 400
    const-string v0, "In \u201cPick one for me\u201d"
    goto :L70
  :L75
  .line 403
    if-eqz v1, :L76
    const-string v0, "The dice can pick this when you can't decide what to do next."
    goto :L71
  :L76
  .line 404
    const-string v0, "The dice will never pick this."
    goto :L71
  :L77
    move v8, v2
  .line 405
    goto :L72
.end method
