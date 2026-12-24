.class Lapp/personal/habits/HabitEditor$32;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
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

.field final synthetic val$breath:[Z

.field final synthetic val$color:[I

.field final synthetic val$dice:[I

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$drill:[Z

.field final synthetic val$emoji:[Ljava/lang/String;

.field final synthetic val$essential:[Z

.field final synthetic val$gentle:[Z

.field final synthetic val$goal:Landroid/widget/EditText;

.field final synthetic val$icon:[Ljava/lang/String;

.field final synthetic val$journal:[Z

.field final synthetic val$kind:[I

.field final synthetic val$limit:[I

.field final synthetic val$lines:[I

.field final synthetic val$mask:[I

.field final synthetic val$nag:[I

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$pack:[Ljava/lang/String;

.field final synthetic val$pattern:[I

.field final synthetic val$perDay:[I

.field final synthetic val$perWeek:[I

.field final synthetic val$reminders:Ljava/util/ArrayList;

.field final synthetic val$sched:[I

.field final synthetic val$src:Lapp/personal/habits/Habit;

.field final synthetic val$step:Landroid/widget/EditText;

.field final synthetic val$tod:[I

.field final synthetic val$unit:Landroid/widget/EditText;

.field final synthetic val$weeklyTotal:[Z

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;[Z[Z[I[I[Z[ILandroid/widget/EditText;Lapp/personal/habits/Habit;Landroid/app/AlertDialog;[Ljava/lang/String;[Ljava/lang/String;[I[I[I[I[Ljava/lang/String;[I[Z[Z[Z[I[Z[ILandroid/widget/EditText;Landroid/widget/EditText;[I[ILjava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 32
  .prologue
  .line 565
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$32;->val$name:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$32;->val$avoid:[Z
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$32;->val$journal:[Z
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$32;->val$kind:[I
    iput-object p6, p0, Lapp/personal/habits/HabitEditor$32;->val$sched:[I
    iput-object p7, p0, Lapp/personal/habits/HabitEditor$32;->val$weeklyTotal:[Z
    iput-object p8, p0, Lapp/personal/habits/HabitEditor$32;->val$mask:[I
    iput-object p9, p0, Lapp/personal/habits/HabitEditor$32;->val$goal:Landroid/widget/EditText;
    iput-object p10, p0, Lapp/personal/habits/HabitEditor$32;->val$src:Lapp/personal/habits/Habit;
    iput-object p11, p0, Lapp/personal/habits/HabitEditor$32;->val$dlg:Landroid/app/AlertDialog;
    iput-object p12, p0, Lapp/personal/habits/HabitEditor$32;->val$icon:[Ljava/lang/String;
    iput-object p13, p0, Lapp/personal/habits/HabitEditor$32;->val$emoji:[Ljava/lang/String;
    iput-object p14, p0, Lapp/personal/habits/HabitEditor$32;->val$color:[I
    move-object/from16 v0, p15
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$limit:[I
    move-object/from16 v0, p16
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$perWeek:[I
    move-object/from16 v0, p17
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$perDay:[I
    move-object/from16 v0, p18
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$pack:[Ljava/lang/String;
    move-object/from16 v0, p19
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$lines:[I
    move-object/from16 v0, p20
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$gentle:[Z
    move-object/from16 v0, p21
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$essential:[Z
    move-object/from16 v0, p22
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$drill:[Z
    move-object/from16 v0, p23
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$dice:[I
    move-object/from16 v0, p24
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$breath:[Z
    move-object/from16 v0, p25
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$pattern:[I
    move-object/from16 v0, p26
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$unit:Landroid/widget/EditText;
    move-object/from16 v0, p27
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$step:Landroid/widget/EditText;
    move-object/from16 v0, p28
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$tod:[I
    move-object/from16 v0, p29
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$nag:[I
    move-object/from16 v0, p30
    iput-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$reminders:Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 12
  .prologue
  .line 567
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$name:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v8
  .line 568
    invoke-virtual { v8 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  .line 569
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Give it a name"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 640
    return-void
  :L1
  .line 572
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$avoid:[Z
    const/4 v1, 0
    aget-boolean v9, v0, v1
  .line 573
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$journal:[Z
    const/4 v1, 0
    aget-boolean v0, v0, v1
    if-eqz v0, :L6
    if-nez v9, :L6
    const/4 v0, 1
    move v7, v0
  :L2
  .line 574
    if-nez v9, :L3
    if-eqz v7, :L7
  :L3
    const/4 v0, 0
  :L4
  .line 575
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$sched:[I
    const/4 v2, 0
    aget v1, v1, v2
  .line 576
    if-eqz v9, :L8
    const/4 v1, 0
    move v6, v1
  :L5
  .line 579
    const/4 v1, 1
    if-ne v6, v1, :L10
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$mask:[I
    const/4 v2, 0
    aget v1, v1, v2
    if-nez v1, :L10
  .line 580
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Pick at least one day"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L6
  .line 573
    const/4 v0, 0
    move v7, v0
    goto :L2
  :L7
  .line 574
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$kind:[I
    const/4 v1, 0
    aget v0, v0, v1
    goto :L4
  :L8
  .line 577
    if-eqz v0, :L9
    iget-object v2, p0, Lapp/personal/habits/HabitEditor$32;->val$weeklyTotal:[Z
    const/4 v3, 0
    aget-boolean v2, v2, v3
    if-eqz v2, :L9
    const/4 v1, 3
    move v6, v1
    goto :L5
  :L9
  .line 578
    const/4 v2, 3
    if-ne v1, v2, :L34
    const/4 v1, 0
    move v6, v1
    goto :L5
  :L10
  .line 583
    if-nez v0, :L13
    const-wide/high16 v2, 16368
    move-wide v4, v2
  :L11
  .line 584
    const-wide/16 v2, 0
    cmpg-double v1, v4, v2
    if-gtz v1, :L15
  .line 585
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v2, 2
    if-ne v0, v2, :L14
    const-string v0, "Set a goal in minutes"
  :L12
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L13
  .line 583
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$goal:Landroid/widget/EditText;
    const-wide/high16 v2, -16400
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/HabitEditor;->access$100(Landroid/widget/EditText;D)D
    move-result-wide v2
    move-wide v4, v2
    goto :L11
  :L14
  .line 585
    const-string v0, "Set a goal amount"
    goto :L12
  :L15
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$32;->val$src:Lapp/personal/habits/Habit;
    invoke-static { v1, v3, v9, p1 }, Lapp/personal/habits/Care;->mayTurn(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;ZLandroid/view/View;)Z
    move-result v1
    if-nez v1, :LG
    return-void
  :LG
  .line 588
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 589
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$src:Lapp/personal/habits/Habit;
    if-nez v1, :L17
    new-instance v1, Lapp/personal/habits/Habit;
    invoke-direct { v1 }, Lapp/personal/habits/Habit;-><init>()V
    move-object v2, v1
  :L16
  .line 590
    if-nez v2, :L18
  .line 591
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
    goto/16 :L0
  :L17
  .line 589
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$src:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v3, v1 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v1
    move-object v2, v1
    goto :L16
  :L18
  .line 594
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$src:Lapp/personal/habits/Habit;
    if-nez v1, :L27
  .line 595
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 596
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    iput-object v1, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
  .line 597
    iget-object v1, v3, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L19
  .line 603
    iput-object v8, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 604
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$icon:[Ljava/lang/String;
    const/4 v8, 0
    aget-object v1, v1, v8
    iput-object v1, v2, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  .line 605
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$emoji:[Ljava/lang/String;
    const/4 v8, 0
    aget-object v1, v1, v8
    iput-object v1, v2, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
  .line 606
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$color:[I
    const/4 v8, 0
    aget v1, v1, v8
    iput v1, v2, Lapp/personal/habits/Habit;->color:I
  .line 607
    iput-boolean v9, v2, Lapp/personal/habits/Habit;->avoid:Z
  .line 608
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$limit:[I
    const/4 v8, 0
    aget v1, v1, v8
    iput v1, v2, Lapp/personal/habits/Habit;->limit:I
  .line 609
    iput v0, v2, Lapp/personal/habits/Habit;->kind:I
  .line 610
    iput v6, v2, Lapp/personal/habits/Habit;->sched:I
  .line 611
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$mask:[I
    const/4 v6, 0
    aget v1, v1, v6
    iput v1, v2, Lapp/personal/habits/Habit;->dayMask:I
  .line 612
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$perWeek:[I
    const/4 v6, 0
    aget v1, v1, v6
    iput v1, v2, Lapp/personal/habits/Habit;->perWeek:I
  .line 613
    if-eqz v7, :L28
    const/4 v1, 1
  :L20
    iput v1, v2, Lapp/personal/habits/Habit;->perDay:I
  .line 614
    iput-boolean v7, v2, Lapp/personal/habits/Habit;->journal:Z
  .line 615
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$pack:[Ljava/lang/String;
    const/4 v6, 0
    aget-object v1, v1, v6
    iput-object v1, v2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
  .line 616
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$lines:[I
    const/4 v6, 0
    aget v1, v1, v6
    iput v1, v2, Lapp/personal/habits/Habit;->lines:I
  .line 617
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$gentle:[Z
    const/4 v6, 0
    aget-boolean v1, v1, v6
    if-eqz v1, :L29
    if-nez v9, :L29
    const/4 v1, 1
  :L21
    iput-boolean v1, v2, Lapp/personal/habits/Habit;->gentle:Z
  .line 618
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$essential:[Z
    const/4 v6, 0
    aget-boolean v1, v1, v6
    iput-boolean v1, v2, Lapp/personal/habits/Habit;->essential:Z
  .line 619
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$drill:[Z
    const/4 v6, 0
    aget-boolean v1, v1, v6
    iput-boolean v1, v2, Lapp/personal/habits/Habit;->drill:Z
  .line 620
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$dice:[I
    const/4 v6, 0
    aget v1, v1, v6
    iput v1, v2, Lapp/personal/habits/Habit;->dice:I
  .line 621
    const/4 v1, 2
    if-ne v0, v1, :L30
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$breath:[Z
    const/4 v6, 0
    aget-boolean v1, v1, v6
    if-eqz v1, :L30
    const/4 v1, 1
  :L22
    iput-boolean v1, v2, Lapp/personal/habits/Habit;->breath:Z
  .line 622
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$pattern:[I
    const/4 v6, 0
    aget v1, v1, v6
    iput v1, v2, Lapp/personal/habits/Habit;->pattern:I
  .line 623
    iput-wide v4, v2, Lapp/personal/habits/Habit;->goal:D
  .line 624
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$unit:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v2, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  .line 625
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$step:Landroid/widget/EditText;
    const-wide/high16 v4, 16368
    invoke-static { v1, v4, v5 }, Lapp/personal/habits/HabitEditor;->access$100(Landroid/widget/EditText;D)D
    move-result-wide v4
    iput-wide v4, v2, Lapp/personal/habits/Habit;->step:D
  .line 626
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$tod:[I
    const/4 v4, 0
    aget v1, v1, v4
    iput v1, v2, Lapp/personal/habits/Habit;->tod:I
  .line 627
    if-eqz v9, :L31
    const/4 v1, 0
  :L23
    iput v1, v2, Lapp/personal/habits/Habit;->nag:I
  .line 628
    iget-object v1, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  .line 629
    if-nez v9, :L24
    iget-object v1, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    iget-object v4, p0, Lapp/personal/habits/HabitEditor$32;->val$reminders:Ljava/util/ArrayList;
    invoke-virtual { v1, v4 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  :L24
  .line 630
    const/4 v1, 2
    if-eq v0, v1, :L25
    iget-wide v0, v2, Lapp/personal/habits/Habit;->timerStart:J
    const-wide/16 v4, 0
    cmp-long v0, v0, v4
    if-lez v0, :L25
  .line 631
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v1, 0
    invoke-static { v0, v2, v1 }, Lapp/personal/habits/Scheduler;->timerNotification(Landroid/content/Context;Lapp/personal/habits/Habit;Z)V
  .line 632
    const-wide/16 v0, 0
    iput-wide v0, v2, Lapp/personal/habits/Habit;->timerStart:J
  :L25
  .line 635
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v1 }, Ljava/util/TreeMap;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L26
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L32
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v2, v0 }, Lapp/personal/habits/Habit;->value(Ljava/time/LocalDate;)D
    move-result-wide v4
    invoke-virtual { v2, v0, v4, v5 }, Lapp/personal/habits/Habit;->setValue(Ljava/time/LocalDate;D)V
    goto :L26
  :L27
  .line 598
    iget-boolean v1, v2, Lapp/personal/habits/Habit;->avoid:Z
    if-eq v1, v9, :L19
  .line 600
    invoke-virtual { v2 }, Lapp/personal/habits/Habit;->clearValues()V
  .line 601
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    iput-object v1, v2, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    goto/16 :L19
  :L28
  .line 613
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$perDay:[I
    const/4 v6, 0
    aget v1, v1, v6
    goto/16 :L20
  :L29
  .line 617
    const/4 v1, 0
    goto/16 :L21
  :L30
  .line 621
    const/4 v1, 0
    goto/16 :L22
  :L31
  .line 627
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$32;->val$nag:[I
    const/4 v4, 0
    aget v1, v1, v4
    goto :L23
  :L32
  .line 636
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v3 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 637
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 638
    iget-object v0, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L33
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  :L33
  .line 639
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$32;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto/16 :L0
  :L34
    move v6, v1
    goto/16 :L5
.end method
