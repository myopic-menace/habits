.class Lapp/personal/habits/TodoEditor$20;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$date:[Ljava/time/LocalDate;

.field final synthetic val$dice:[I

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$every:[I

.field final synthetic val$flag:[Z

.field final synthetic val$fromDone:[Z

.field final synthetic val$list:[Ljava/lang/String;

.field final synthetic val$mask:[I

.field final synthetic val$mdays:[J

.field final synthetic val$nag:[I

.field final synthetic val$notes:Landroid/widget/EditText;

.field final synthetic val$quest:[Z

.field final synthetic val$rep:[Lapp/personal/habits/Repeat;

.field final synthetic val$roll:[Z

.field final synthetic val$src:Lapp/personal/habits/Todo;

.field final synthetic val$subs:Ljava/util/ArrayList;

.field final synthetic val$time:[I

.field final synthetic val$title:Landroid/widget/EditText;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/MainActivity;[Ljava/lang/String;[Z[Lapp/personal/habits/Repeat;[I[JLapp/personal/habits/Todo;Landroid/app/AlertDialog;[ZLandroid/widget/EditText;[I[Z[Z[I[I[ILjava/util/ArrayList;[Ljava/time/LocalDate;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 22
  .prologue
  .line 475
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$20;->val$title:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$20;->val$quest:[Z
    iput-object p5, p0, Lapp/personal/habits/TodoEditor$20;->val$rep:[Lapp/personal/habits/Repeat;
    iput-object p6, p0, Lapp/personal/habits/TodoEditor$20;->val$mask:[I
    iput-object p7, p0, Lapp/personal/habits/TodoEditor$20;->val$mdays:[J
    iput-object p8, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    iput-object p9, p0, Lapp/personal/habits/TodoEditor$20;->val$dlg:Landroid/app/AlertDialog;
    iput-object p10, p0, Lapp/personal/habits/TodoEditor$20;->val$flag:[Z
    iput-object p11, p0, Lapp/personal/habits/TodoEditor$20;->val$notes:Landroid/widget/EditText;
    iput-object p12, p0, Lapp/personal/habits/TodoEditor$20;->val$every:[I
    iput-object p13, p0, Lapp/personal/habits/TodoEditor$20;->val$fromDone:[Z
    iput-object p14, p0, Lapp/personal/habits/TodoEditor$20;->val$roll:[Z
    move-object/from16 v0, p15
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$dice:[I
    move-object/from16 v0, p16
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$time:[I
    move-object/from16 v0, p17
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$nag:[I
    move-object/from16 v0, p18
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$subs:Ljava/util/ArrayList;
    move-object/from16 v0, p19
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$date:[Ljava/time/LocalDate;
    move-object/from16 v0, p20
    iput-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 16
  .prologue
    const-wide/16 v6, 0
    const/4 v0, 1
    const/4 v2, 0
  .line 477
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$20;->val$title:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
  .line 478
    invoke-virtual { v5 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  .line 479
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Give it a name"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 534
    return-void
  :L1
  .line 482
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v10
  .line 483
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    aget-object v1, v1, v2
    invoke-virtual { v10, v1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v1
  .line 484
    if-eqz v1, :L6
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-eqz v1, :L6
    move v1, v0
  :L2
  .line 485
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$20;->val$quest:[Z
    aget-boolean v3, v3, v2
    if-eqz v3, :L7
    if-nez v1, :L7
    move v9, v0
  :L3
  .line 486
    if-nez v1, :L4
    if-eqz v9, :L8
  :L4
    sget-object v3, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
  :L5
  .line 487
    sget-object v4, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v4, :L9
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$mask:[I
    aget v4, v4, v2
    if-nez v4, :L9
  .line 488
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Pick at least one day"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L6
    move v1, v2
  .line 484
    goto :L2
  :L7
    move v9, v2
  .line 485
    goto :L3
  :L8
  .line 486
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$20;->val$rep:[Lapp/personal/habits/Repeat;
    aget-object v3, v3, v2
    goto :L5
  :L9
  .line 491
    sget-object v4, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v4, :L10
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$mdays:[J
    aget-wide v12, v4, v2
    cmp-long v4, v12, v6
    if-nez v4, :L10
  .line 492
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Pick at least one date"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L10
  .line 495
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    if-nez v4, :L12
    new-instance v4, Lapp/personal/habits/Todo;
    invoke-direct { v4 }, Lapp/personal/habits/Todo;-><init>()V
    move-object v8, v4
  :L11
  .line 496
    if-nez v8, :L13
  .line 497
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
    goto :L0
  :L12
  .line 495
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    iget-object v4, v4, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v10, v4 }, Lapp/personal/habits/Store$Data;->todo(Ljava/lang/String;)Lapp/personal/habits/Todo;
    move-result-object v4
    move-object v8, v4
    goto :L11
  :L13
  .line 500
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    if-nez v4, :L14
  .line 501
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v4
    iput-object v4, v8, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 502
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    aget-object v4, v4, v2
    invoke-virtual { v10, v4 }, Lapp/personal/habits/Store$Data;->nextOrder(Ljava/lang/String;)J
    move-result-wide v12
    iput-wide v12, v8, Lapp/personal/habits/Todo;->order:J
  .line 503
    iget-object v4, v10, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v4, v8 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L14
  .line 505
    iput-object v5, v8, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 506
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$flag:[Z
    aget-boolean v4, v4, v2
    iput-boolean v4, v8, Lapp/personal/habits/Todo;->flagged:Z
  .line 507
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    if-eqz v4, :L15
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    aget-object v4, v4, v2
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$20;->val$src:Lapp/personal/habits/Todo;
    iget-object v5, v5, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L15
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    aget-object v4, v4, v2
    invoke-virtual { v10, v4 }, Lapp/personal/habits/Store$Data;->nextOrder(Ljava/lang/String;)J
    move-result-wide v4
    iput-wide v4, v8, Lapp/personal/habits/Todo;->order:J
  :L15
  .line 508
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$notes:Landroid/widget/EditText;
    invoke-virtual { v4 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v4
    invoke-interface { v4 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    iput-object v4, v8, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
  .line 509
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$list:[Ljava/lang/String;
    aget-object v4, v4, v2
    iput-object v4, v8, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 510
    iput-object v3, v8, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 511
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$every:[I
    aget v4, v4, v2
    iput v4, v8, Lapp/personal/habits/Todo;->every:I
  .line 512
    sget-object v4, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v4, :L24
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$mask:[I
    aget v4, v4, v2
  :L16
    iput v4, v8, Lapp/personal/habits/Todo;->dayMask:I
  .line 513
    sget-object v4, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v4, :L25
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$mdays:[J
    aget-wide v4, v4, v2
  :L17
    iput-wide v4, v8, Lapp/personal/habits/Todo;->monthDays:J
  .line 514
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->interval()Z
    move-result v4
    if-eqz v4, :L26
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$fromDone:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L26
    move v4, v0
  :L18
    iput-boolean v4, v8, Lapp/personal/habits/Todo;->fromCompletion:Z
  .line 515
    iput-boolean v9, v8, Lapp/personal/habits/Todo;->quest:Z
  .line 516
    iget-object v4, p0, Lapp/personal/habits/TodoEditor$20;->val$roll:[Z
    aget-boolean v4, v4, v2
    if-eqz v4, :L27
    sget-object v4, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v3, v4, :L27
  :L19
    iput-boolean v0, v8, Lapp/personal/habits/Todo;->roll:Z
  .line 517
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$dice:[I
    aget v0, v0, v2
    iput v0, v8, Lapp/personal/habits/Todo;->dice:I
  .line 518
    if-nez v1, :L20
    if-eqz v9, :L28
  :L20
    const/4 v0, -1
  :L21
    iput v0, v8, Lapp/personal/habits/Todo;->time:I
  .line 519
    iget v0, v8, Lapp/personal/habits/Todo;->time:I
    if-ltz v0, :L29
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$nag:[I
    aget v0, v0, v2
  :L22
    iput v0, v8, Lapp/personal/habits/Todo;->nag:I
  .line 520
    iput-wide v6, v8, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 521
    iget-object v0, v8, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 522
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$subs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L23
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L30
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    iget-object v5, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    invoke-virtual { v5 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-nez v5, :L23
    iget-object v5, v8, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    new-instance v6, Lapp/personal/habits/Todo$Sub;
    iget-object v7, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    iget-boolean v0, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    invoke-direct { v6, v7, v0 }, Lapp/personal/habits/Todo$Sub;-><init>(Ljava/lang/String;Z)V
    invoke-virtual { v5, v6 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L23
  :L24
    move v4, v2
  .line 512
    goto :L16
  :L25
    move-wide v4, v6
  .line 513
    goto :L17
  :L26
    move v4, v2
  .line 514
    goto :L18
  :L27
    move v0, v2
  .line 516
    goto :L19
  :L28
  .line 518
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$time:[I
    aget v0, v0, v2
    goto :L21
  :L29
    move v0, v2
  .line 519
    goto :L22
  :L30
  .line 523
    if-nez v1, :L31
    if-eqz v9, :L34
  :L31
  .line 524
    const/4 v0, 0
    iput-object v0, v8, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  :L32
  .line 530
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v10 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 531
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 532
    iget v0, v8, Lapp/personal/habits/Todo;->time:I
    if-ltz v0, :L33
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  :L33
  .line 533
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto/16 :L0
  :L34
  .line 526
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v2
  .line 527
    sget-object v1, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v3, v1, :L35
    if-nez v0, :L35
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$20;->val$today:Ljava/time/LocalDate;
  :L35
  .line 528
    invoke-virtual { v3 }, Lapp/personal/habits/Repeat;->calendar()Z
    move-result v1
    if-eqz v1, :L36
    invoke-virtual { v8, v0 }, Lapp/personal/habits/Todo;->firstOnOrAfter(Ljava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
  :L36
    iput-object v0, v8, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    goto :L32
.end method
