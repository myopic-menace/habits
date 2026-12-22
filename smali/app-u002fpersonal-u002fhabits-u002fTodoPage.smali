.class final Lapp/personal/habits/TodoPage;
.super Ljava/lang/Object;
.source "TodoPage.java"

.field final static FLAGGED:Ljava/lang/String; = "*flagged"

.field final static MANUAL:Ljava/util/Comparator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Comparator",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;"
    }
  .end annotation
.end field

.field final static ORDER:Ljava/util/Comparator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Comparator",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;"
    }
  .end annotation
.end field

.field private final a:Lapp/personal/habits/MainActivity;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 41
    new-instance v0, Lapp/personal/habits/TodoPage$1;
    invoke-direct { v0 }, Lapp/personal/habits/TodoPage$1;-><init>()V
    sput-object v0, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
  .line 59
    new-instance v0, Lapp/personal/habits/TodoPage$2;
    invoke-direct { v0 }, Lapp/personal/habits/TodoPage$2;-><init>()V
    sput-object v0, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
    return-void
.end method

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    iput-object p1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
  .line 31
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
  .registers 2
  .prologue
  .line 26
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    return-object v0
.end method

.method static anyFlagged(Lapp/personal/habits/Store$Data;)Z
  .registers 4
  .prologue
  .line 67
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-boolean v2, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v2, :L0
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->checked:Z
    if-nez v0, :L0
    const/4 v0, 1
  :L1
  .line 68
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method static complete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .registers 7
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 517
    iget-boolean v0, p1, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v0, :L3
  .line 518
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v0
    add-int/lit8 v0, v0, 1
  .line 519
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    if-ne v0, v4, :L2
    const-string v0, "done"
  :L0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/TodoPage$15;
    invoke-direct { v1, p0, p1 }, Lapp/personal/habits/TodoPage$15;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  :L1
  .line 531
    return-void
  :L2
  .line 519
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "\u00d7 today"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 524
    new-array v0, v4, [Ljava/time/LocalDate;
  .line 525
    const-string v1, ""
    new-instance v2, Lapp/personal/habits/TodoPage$16;
    invoke-direct { v2, v0, p0, p1 }, Lapp/personal/habits/TodoPage$16;-><init>([Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    invoke-virtual { p0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 529
    aget-object v1, v0, v3
    if-eqz v1, :L5
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Done \u00b7 back "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    aget-object v0, v0, v3
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->retitleUndo(Ljava/lang/String;)V
    goto :L1
  :L5
  .line 530
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Done \u00b7 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L4
.end method

.method static delete(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
  .registers 4
  .prologue
  .line 534
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Deleted \u00b7 "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p1, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/TodoPage$17;
    invoke-direct { v1, p0, p1 }, Lapp/personal/habits/TodoPage$17;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 542
    return-void
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 34
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private empty(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .registers 8
  .prologue
    const/4 v4, 0
    const/high16 v3, 16512
  .line 221
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16736
    const v2, -0x342c18
    invoke-static { v0, p2, v1, v2, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 222
    const/4 v1, 0
    const v2, 1066611507
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 223
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/high16 v2, 16768
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 224
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 225
    return-void
.end method

.method private hint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 228
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16704
    const v2, -0x342c18
    invoke-static { v0, p2, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 229
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 230
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    invoke-virtual { v0, v3, v1, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 231
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 232
    return-void
.end method

.method private listChip(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
  .registers 11
  .prologue
    const/4 v0, -2
    const/4 v2, 0
  .line 284
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
  .line 285
    iget-object v3, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, v4, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    invoke-static { v3, v4, p1, v1, p3 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v6
  .line 286
    new-instance v1, Lapp/personal/habits/TodoPage$7;
    invoke-direct { v1, p0, p2 }, Lapp/personal/habits/TodoPage$7;-><init>(Lapp/personal/habits/TodoPage;Ljava/lang/String;)V
    invoke-static { v6, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 289
    invoke-virtual { p2 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
  .line 290
    new-instance v1, Lapp/personal/habits/TodoPage$8;
    invoke-direct { v1, p0, p2 }, Lapp/personal/habits/TodoPage$8;-><init>(Lapp/personal/habits/TodoPage;Ljava/lang/String;)V
    invoke-static { v6, v1 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  :L0
  .line 294
    const/high16 v1, 16640
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    move v1, v0
    move v3, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 295
    return-object v6
.end method

.method static menu(Lapp/personal/habits/MainActivity;Landroid/view/View;Lapp/personal/habits/Todo;)V
  .registers 13
  .prologue
    const/4 v9, 4
    const/4 v8, 3
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 545
    new-instance v1, Landroid/widget/PopupMenu;
    invoke-direct { v1, p0, p1 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 546
    invoke-virtual { v1 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v2
  .line 547
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v3
  .line 548
    const/4 v4, 6
    iget-boolean v0, p2, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v0, :L3
    const-string v0, "Remove flag"
  :L0
    invoke-interface { v2, v5, v4, v5, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 549
    iget-boolean v0, p2, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v0, :L1
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 7
    const-string v4, "\u22121 today"
    invoke-interface { v2, v5, v0, v5, v4 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L1
  .line 550
    if-nez v3, :L2
    iget-boolean v0, p2, Lapp/personal/habits/Todo;->quest:Z
    if-nez v0, :L2
  .line 551
    const-string v0, "Tomorrow"
    invoke-interface { v2, v5, v6, v5, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 552
    const-string v0, "Next week"
    invoke-interface { v2, v5, v7, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 553
    const-string v0, "Pick a date\u2026"
    invoke-interface { v2, v5, v8, v7, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L2
  .line 555
    const-string v0, "Edit"
    invoke-interface { v2, v5, v9, v8, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 556
    const/4 v0, 5
    const-string v3, "Delete"
    invoke-interface { v2, v5, v0, v9, v3 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 557
    new-instance v0, Lapp/personal/habits/TodoPage$18;
    invoke-direct { v0, p0, p2 }, Lapp/personal/habits/TodoPage$18;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    invoke-virtual { v1, v0 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 600
    invoke-virtual { v1 }, Landroid/widget/PopupMenu;->show()V
  .line 601
    return-void
  :L3
  .line 548
    const-string v0, "Flag"
    goto :L0
.end method

.method private static onlyQuests(Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;)Z"
    }
  .end annotation
  .registers 3
  .prologue
  .line 307
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->quest:Z
    if-nez v0, :L0
    const/4 v0, 0
  :L1
  .line 308
    return v0
  :L2
    const/4 v0, 1
    goto :L1
.end method

.method static questLook(Lapp/personal/habits/Todo;Lapp/personal/habits/TodoList;Ljava/time/LocalDate;)Lapp/personal/habits/Ring$Look;
  .registers 7
  .prologue
    const/4 v1, 1
  .line 507
    iget v0, p1, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v2
  .line 508
    const-string v0, "sword"
    iput-object v0, v2, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
  .line 509
    invoke-virtual { p0, p2 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v3
  .line 510
    if-lez v3, :L3
    move v0, v1
  :L0
    iput-boolean v0, v2, Lapp/personal/habits/Ring$Look;->done:Z
  .line 511
    if-lez v3, :L4
    const/high16 v0, 16256
  :L1
    iput v0, v2, Lapp/personal/habits/Ring$Look;->progress:F
  .line 512
    if-le v3, v1, :L2
    iput v3, v2, Lapp/personal/habits/Ring$Look;->badge:I
  :L2
  .line 513
    return-object v2
  :L3
  .line 510
    const/4 v0, 0
    goto :L0
  :L4
  .line 511
    const/4 v0, 0
    goto :L1
.end method

.method private static questsLast(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 313
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 314
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
  .line 315
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 316
    iget-boolean v3, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v3, :L0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    invoke-interface { v2 }, Ljava/util/Iterator;->remove()V
    goto :L0
  :L1
  .line 318
    invoke-interface { p0, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 319
    return-void
.end method

.method private renderChecklist(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
  .registers 14
  .prologue
  .line 235
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 236
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 237
    iget-object v1, p3, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v4, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 238
    iget-boolean v1, v0, Lapp/personal/habits/Todo;->checked:Z
    if-eqz v1, :L2
    move-object v1, v6
  :L1
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
    move-object v1, v2
    goto :L1
  :L3
  .line 240
    sget-object v0, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
    invoke-static { v2, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 241
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 242
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v6 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
  .line 243
    const-string v0, "Add items above. Separate several with commas. Checked items move to \u201cGot it\u201d so you can re-add them with one tap next time."
    invoke-direct { p0, p1, v0 }, Lapp/personal/habits/TodoPage;->empty(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L4
  .line 281
    return-void
  :L5
  .line 247
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L8
  .line 248
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "Everything's checked off"
    const/high16 v2, 16768
    const v3, -0x342c18
    const/4 v4, 1
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 249
    const/high16 v1, 16512
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/high16 v2, 16736
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/4 v3, 0
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 250
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L6
  .line 255
    invoke-interface { v6 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L11
  .line 256
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "check"
    const-string v2, "Got it \u00b7 tap to add again"
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    const v4, -0x342c18
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 257
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 258
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 259
    const/high16 v0, 16576
    invoke-direct { p0, v0 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v0
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/high16 v3, 16576
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    const/high16 v4, 16512
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 260
    invoke-interface { v6 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L10
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 261
    iget-object v3, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 262
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    const/high16 v5, 16672
    invoke-direct { p0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    const/high16 v6, 16672
    invoke-direct { p0, v6 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v6
    const/high16 v7, 16672
    invoke-direct { p0, v7 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v7
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 263
    iget-object v4, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v5, "plus"
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v7, 18
    invoke-static { v4, v5, v6, v7 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 264
    iget-object v4, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v5, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    const/high16 v6, 16752
    const v7, -0x342c18
    const/4 v8, 0
    invoke-static { v4, v5, v6, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 265
    const/high16 v5, 16704
    invoke-direct { p0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 266
    const/high16 v5, 16256
    invoke-static { v5 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    invoke-virtual { v3, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 267
    new-instance v4, Lapp/personal/habits/TodoPage$5;
    invoke-direct { v4, p0, v0 }, Lapp/personal/habits/TodoPage$5;-><init>(Lapp/personal/habits/TodoPage;Lapp/personal/habits/Todo;)V
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 273
    new-instance v4, Lapp/personal/habits/TodoPage$6;
    invoke-direct { v4, p0, v0 }, Lapp/personal/habits/TodoPage$6;-><init>(Lapp/personal/habits/TodoPage;Lapp/personal/habits/Todo;)V
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 276
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L7
  :L8
  .line 252
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v1, "list-check"
    const-string v3, "To get"
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    iget v5, p3, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v5 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v5
    invoke-static { v0, v1, v3, v4, v5 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 253
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v8
  :L9
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v2, 0
    invoke-static { v1, v0, p2, v7, v2 }, Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v9
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16640
    invoke-direct { p0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L9
  :L10
  .line 278
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L11
  .line 280
    const-string v0, "Swipe right or tap the box to check off \u00b7 long-press \u201cGot it\u201d items to remove them"
    invoke-direct { p0, p1, v0 }, Lapp/personal/habits/TodoPage;->hint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    goto/16 :L4
.end method

.method static row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
  .registers 29
  .prologue
  .line 322
    move-object/from16 v0, p2
    move-object/from16 v1, p1
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v8
  .line 323
    invoke-virtual { v8 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v20
  .line 324
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v23
  .line 325
    const/16 v4, 48
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 326
    const/high16 v4, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16736
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16704
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    move-object/from16 v0, v23
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 327
    const/high16 v4, 16800
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 329
    new-instance v18, Lapp/personal/habits/Ring$RingView;
    move-object/from16 v0, v18
    move-object/from16 v1, p0
    invoke-direct { v0, v1 }, Lapp/personal/habits/Ring$RingView;-><init>(Landroid/content/Context;)V
  .line 330
    move-object/from16 v0, p1
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v4, :L15
    move-object/from16 v0, p1
    move-object/from16 v1, p3
    invoke-static { v0, v8, v1 }, Lapp/personal/habits/TodoPage;->questLook(Lapp/personal/habits/Todo;Lapp/personal/habits/TodoList;Ljava/time/LocalDate;)Lapp/personal/habits/Ring$Look;
    move-result-object v4
  :L0
  .line 331
    move-object/from16 v0, p1
    iget-boolean v5, v0, Lapp/personal/habits/Todo;->quest:Z
    if-nez v5, :L1
    move-object/from16 v0, p1
    iget-object v5, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v5
    if-nez v5, :L1
    invoke-virtual/range { p1 .. p1 }, Lapp/personal/habits/Todo;->subsDone()I
    move-result v5
    int-to-float v5, v5
    move-object/from16 v0, p1
    iget-object v6, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v6 }, Ljava/util/ArrayList;->size()I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v5, v6
    iput v5, v4, Lapp/personal/habits/Ring$Look;->progress:F
  :L1
  .line 332
    move-object/from16 v0, v18
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 333
    const/high16 v4, 16864
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16864
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v23
    move-object/from16 v1, v18
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 335
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v21
  .line 336
    const/high16 v4, 16736
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    move-object/from16 v0, v21
    invoke-virtual { v0, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 337
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 338
    const/16 v4, 48
    invoke-virtual { v5, v4 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 339
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    const/high16 v6, 16768
    const v7, -0xb0906
    const/4 v9, 1
    move-object/from16 v0, p0
    invoke-static { v0, v4, v6, v7, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 340
    const/high16 v6, 16256
    invoke-static { v6 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    invoke-virtual { v5, v4, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 341
    move-object/from16 v0, p1
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v4, :L2
  .line 342
    const-string v4, "flag"
    const v6, -0x3c2b01
    const/16 v7, 16
    move-object/from16 v0, p0
    invoke-static { v0, v4, v6, v7 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v6
  .line 343
    invoke-virtual { v6 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v7, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 344
    invoke-virtual { v6 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v7, 16384
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 345
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L2
  .line 347
    move-object/from16 v0, v21
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 349
    new-instance v5, Landroid/text/SpannableStringBuilder;
    invoke-direct { v5 }, Landroid/text/SpannableStringBuilder;-><init>()V
  .line 350
    if-eqz p4, :L3
  .line 351
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
  .line 352
    const-string v6, "\u25cf "
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  .line 353
    new-instance v6, Landroid/text/style/ForegroundColorSpan;
    iget v7, v8, Lapp/personal/habits/TodoList;->color:I
    invoke-direct { v6, v7 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v7
    const/16 v9, 33
    invoke-virtual { v5, v6, v4, v7, v9 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  .line 354
    iget-object v4, v8, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L3
  .line 356
    move-object/from16 v0, p1
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->quest:Z
    if-eqz v4, :L18
  .line 357
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
    if-lez v4, :L4
    const-string v4, "  \u00b7  "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L4
  .line 358
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
  .line 359
    const-string v6, "\ue005 Side quest"
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  .line 360
    new-instance v6, Landroid/text/style/ForegroundColorSpan;
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-direct { v6, v7 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v7
    const/16 v9, 33
    invoke-virtual { v5, v6, v4, v7, v9 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  .line 361
    move-object/from16 v0, p1
    move-object/from16 v1, p3
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Todo;->questToday(Ljava/time/LocalDate;)I
    move-result v4
  .line 362
    if-lez v4, :L17
    const-string v6, "  \u00b7  "
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v6
    const/4 v7, 1
    if-ne v4, v7, :L16
    const-string v4, "done today"
  :L5
    invoke-virtual { v6, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L6
  .line 364
    move-object/from16 v0, p1
    iget v4, v0, Lapp/personal/habits/Todo;->doneCount:I
    const/4 v6, 1
    if-le v4, v6, :L7
    const-string v4, "  \u00b7  "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v4
    move-object/from16 v0, p1
    iget v6, v0, Lapp/personal/habits/Todo;->doneCount:I
    invoke-static { v6 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v4
    const-string v6, " total"
    invoke-virtual { v4, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L7
  .line 383
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L9
  .line 384
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
    if-lez v4, :L8
    const-string v4, "  \u00b7  "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L8
  .line 385
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual/range { p1 .. p1 }, Lapp/personal/habits/Todo;->subsDone()I
    move-result v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, "/"
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    move-object/from16 v0, p1
    iget-object v6, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v6 }, Ljava/util/ArrayList;->size()I
    move-result v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, " steps"
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L9
  .line 387
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
    if-lez v4, :L10
  .line 388
    const/high16 v4, 16712
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v5, v4, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 389
    const/4 v5, 0
    const/high16 v6, 16448
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v6, v7, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 390
    move-object/from16 v0, v21
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L10
  .line 392
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L11
  .line 393
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    const/high16 v5, 16720
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 394
    const/4 v5, 2
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 395
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 396
    const/4 v5, 0
    const/high16 v6, 16448
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v6, v7, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 397
    move-object/from16 v0, v21
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L11
  .line 399
    const/4 v4, 1
    new-array v14, v4, [I
    const/4 v4, 0
    invoke-virtual/range { p1 .. p1 }, Lapp/personal/habits/Todo;->subsDone()I
    move-result v5
    aput v5, v14, v4
  .line 401
    const/4 v12, 0
  :L12
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v12, v4, :L26
  .line 403
    const/4 v4, 1
    new-array v7, v4, [Z
    const/4 v5, 0
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4, v12 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Todo$Sub;
    iget-boolean v4, v4, Lapp/personal/habits/Todo$Sub;->done:Z
    aput-boolean v4, v7, v5
  .line 404
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v22
  .line 405
    const/4 v4, 0
    const/high16 v5, 16608
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    const/high16 v9, 16256
    move-object/from16 v0, p0
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v9
    move-object/from16 v0, v22
    invoke-virtual { v0, v4, v5, v6, v9 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 406
    const/4 v4, 0
    aget-boolean v4, v7, v4
    if-eqz v4, :L24
    const-string v4, "square-check"
  :L13
    const/4 v5, 0
    aget-boolean v5, v7, v5
    if-eqz v5, :L25
    iget v5, v8, Lapp/personal/habits/TodoList;->color:I
  :L14
    const/16 v6, 18
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v5
  .line 407
    move-object/from16 v0, v22
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 408
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4, v12 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Todo$Sub;
    iget-object v4, v4, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    const/high16 v6, 16736
    const v9, -0xb0906
    const/4 v10, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v6, v9, v10 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v9
  .line 409
    const/high16 v4, 16640
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v6, 0
    const/4 v10, 0
    const/4 v11, 0
    invoke-virtual { v9, v4, v6, v10, v11 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 410
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v22
    invoke-virtual { v0, v9, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 411
    new-instance v4, Lapp/personal/habits/TodoPage$9;
    move-object/from16 v6, p0
    invoke-direct/range { v4 .. v9 }, Lapp/personal/habits/TodoPage$9;-><init>(Landroid/widget/ImageView;Lapp/personal/habits/MainActivity;[ZLapp/personal/habits/TodoList;Landroid/widget/TextView;)V
  .line 419
    invoke-interface { v4 }, Ljava/lang/Runnable;->run()V
  .line 420
    move-object/from16 v0, p1
    iget-object v6, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v6 }, Ljava/util/ArrayList;->size()I
    move-result v17
  .line 421
    new-instance v9, Lapp/personal/habits/TodoPage$10;
    move-object/from16 v10, p0
    move-object/from16 v11, p1
    move-object v13, v7
    move-object v15, v4
    move-object/from16 v16, v8
    move-object/from16 v19, v5
    invoke-direct/range { v9 .. v19 }, Lapp/personal/habits/TodoPage$10;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;I[Z[ILjava/lang/Runnable;Lapp/personal/habits/TodoList;ILapp/personal/habits/Ring$RingView;Landroid/widget/ImageView;)V
    move-object/from16 v0, v22
    invoke-static { v0, v9 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 437
    invoke-virtual/range { v21 .. v22 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 401
    add-int/lit8 v12, v12, 1
    goto/16 :L12
  :L15
  .line 330
    iget v4, v8, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v4 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v4
    goto/16 :L0
  :L16
  .line 362
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v7, "\u00d7 today"
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L5
  :L17
  .line 363
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    if-eqz v4, :L6
    const-string v4, "  \u00b7  last "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v4
    move-object/from16 v0, p1
    iget-object v6, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    move-object/from16 v0, p3
    invoke-static { v6, v0 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    goto/16 :L6
  :L18
  .line 365
    if-nez v20, :L7
  .line 366
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v4, :L20
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    move-object/from16 v0, p3
    invoke-virtual { v4, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L20
  .line 367
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
    if-lez v4, :L19
    const-string v4, "  \u00b7  "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L19
  .line 368
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
  .line 369
    move-object/from16 v0, p1
    iget-object v6, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    move-object/from16 v0, p3
    invoke-static { v6, v0 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  .line 370
    move-object/from16 v0, p1
    move-object/from16 v1, p3
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Todo;->overdue(Ljava/time/LocalDate;)Z
    move-result v6
    if-eqz v6, :L20
  .line 371
    new-instance v6, Landroid/text/style/ForegroundColorSpan;
    const v7, -0x4f38
    invoke-direct { v6, v7 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v7
    const/16 v9, 33
    invoke-virtual { v5, v6, v4, v7, v9 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L20
  .line 373
    move-object/from16 v0, p1
    iget v4, v0, Lapp/personal/habits/Todo;->time:I
    if-ltz v4, :L22
  .line 374
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v4
    if-lez v4, :L21
    const-string v4, "  \u00b7  "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L21
  .line 375
    const-string v4, "\ue002 "
    invoke-virtual { v5, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v4
    move-object/from16 v0, p1
    iget v6, v0, Lapp/personal/habits/Todo;->time:I
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L22
  .line 377
    move-object/from16 v0, p2
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    move-object/from16 v0, p1
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Todo;->repeatLabel(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v4
  .line 378
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :L7
  .line 379
    invoke-virtual { v5 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v6
    if-lez v6, :L23
    const-string v6, "  \u00b7  "
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  :L23
  .line 380
    const-string v6, "\ue003 "
    invoke-virtual { v5, v6 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v6
    invoke-virtual { v6, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    goto/16 :L7
  :L24
  .line 406
    const-string v4, "square"
    goto/16 :L13
  :L25
    const v5, -0x342c18
    goto/16 :L14
  :L26
  .line 439
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    if-eqz v4, :L27
    move-object/from16 v0, p1
    iget-object v4, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v5, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v4, v5, :L27
    if-nez v20, :L27
  .line 440
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Last done "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    move-object/from16 v0, p1
    iget-object v5, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    move-object/from16 v0, p3
    invoke-static { v5, v0 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16696
    const v6, -0x770b0906
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 441
    const/4 v5, 0
    const/high16 v6, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    const/4 v9, 0
    invoke-virtual { v4, v5, v6, v7, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 442
    move-object/from16 v0, v21
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L27
  .line 444
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    move-object/from16 v0, v23
    move-object/from16 v1, v21
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 446
    new-instance v22, Lapp/personal/habits/SwipeRow;
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const/high16 v5, 16800
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    int-to-float v5, v5
    move-object/from16 v0, v22
    move-object/from16 v1, p0
    move-object/from16 v2, v23
    invoke-direct { v0, v1, v2, v4, v5 }, Lapp/personal/habits/SwipeRow;-><init>(Landroid/content/Context;Landroid/view/View;Lapp/personal/habits/U$Theme;F)V
  .line 447
    const/4 v4, 1
    new-array v0, v4, [Z
    move-object/from16 v17, v0
    const/4 v4, 0
    const/4 v5, 0
    aput-boolean v5, v17, v4
  .line 448
    new-instance v15, Lapp/personal/habits/TodoPage$11;
    move-object/from16 v16, p1
    move-object/from16 v19, v8
    move-object/from16 v20, p3
    move-object/from16 v21, p0
    invoke-direct/range { v15 .. v22 }, Lapp/personal/habits/TodoPage$11;-><init>(Lapp/personal/habits/Todo;[ZLapp/personal/habits/Ring$RingView;Lapp/personal/habits/TodoList;Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;)V
    move-object/from16 v0, v18
    invoke-static { v0, v15 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 480
    new-instance v4, Lapp/personal/habits/TodoPage$12;
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v4, v0, v1 }, Lapp/personal/habits/TodoPage$12;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;)V
    move-object/from16 v0, v23
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 483
    new-instance v4, Lapp/personal/habits/TodoPage$13;
    move-object/from16 v0, p0
    move-object/from16 v1, v22
    move-object/from16 v2, p1
    invoke-direct { v4, v0, v1, v2 }, Lapp/personal/habits/TodoPage$13;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;Lapp/personal/habits/Todo;)V
    move-object/from16 v0, v23
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 486
    new-instance v4, Lapp/personal/habits/TodoPage$14;
    move-object/from16 v0, v17
    move-object/from16 v1, p1
    move-object/from16 v2, p0
    move-object/from16 v3, v22
    invoke-direct { v4, v0, v1, v2, v3 }, Lapp/personal/habits/TodoPage$14;-><init>([ZLapp/personal/habits/Todo;Lapp/personal/habits/MainActivity;Lapp/personal/habits/SwipeRow;)V
    move-object/from16 v0, v22
    invoke-virtual { v0, v4 }, Lapp/personal/habits/SwipeRow;->setListener(Lapp/personal/habits/SwipeRow$Listener;)V
  .line 502
    return-object v22
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/LinearLayout;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "I",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/time/LocalDate;",
      "Z)V"
    }
  .end annotation
  .registers 20
  .prologue
  .line 300
    invoke-interface/range { p5 .. p5 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :L1
  :L0
  .line 303
    return-void
  :L1
  .line 301
    iget-object v3, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-interface/range { p5 .. p5 }, Ljava/util/List;->size()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, p2, p3, v4, p4 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 302
    invoke-interface/range { p5 .. p5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L2
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L0
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Todo;
    iget-object v4, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p6
    move-object/from16 v1, p7
    move/from16 v2, p8
    invoke-static { v4, v3, v0, v1, v2 }, Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v10
    const/4 v3, -1
    const/4 v4, -2
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16640
    invoke-direct { p0, v8 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v8
    invoke-static/range { v3 .. v8 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v10, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L2
.end method

.method render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  .registers 21
  .prologue
  .line 72
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v10
  .line 73
    const-string v3, "*flagged"
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, v4, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
  .line 74
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L0
    if-nez v14, :L0
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    move-object/from16 v0, p2
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v3
    if-nez v3, :L0
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, ""
    invoke-virtual { v3, v4 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
  :L0
  .line 75
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L1
    if-eqz v14, :L6
  :L1
    const/4 v3, 0
    move-object v12, v3
  :L2
  .line 78
    new-instance v9, Landroid/widget/HorizontalScrollView;
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v9, v3 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V
  .line 79
    const/4 v3, 0
    invoke-virtual { v9, v3 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 80
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 81
    const-string v3, "All"
    const-string v5, ""
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-direct { v0, v3, v5, v6 }, Lapp/personal/habits/TodoPage;->listChip(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 82
    if-nez v14, :L3
    invoke-static/range { p2 .. p2 }, Lapp/personal/habits/TodoPage;->anyFlagged(Lapp/personal/habits/Store$Data;)Z
    move-result v3
    if-eqz v3, :L4
  :L3
    const-string v3, "\ue004 Flagged"
    const-string v5, "*flagged"
    const v6, -0x3c2b01
    move-object/from16 v0, p0
    invoke-direct { v0, v3, v5, v6 }, Lapp/personal/habits/TodoPage;->listChip(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L4
  .line 83
    move-object/from16 v0, p2
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L5
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/TodoList;
    iget-object v6, v3, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    iget-object v7, v3, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget v3, v3, Lapp/personal/habits/TodoList;->color:I
    move-object/from16 v0, p0
    invoke-direct { v0, v6, v7, v3 }, Lapp/personal/habits/TodoPage;->listChip(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L5
  :L6
  .line 75
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    move-object/from16 v0, p2
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v3
    move-object v12, v3
    goto :L2
  :L7
  .line 84
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    move-object/from16 v0, p0
    iget-object v5, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v5, v5, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v6, "+ List"
    const/4 v7, 0
    sget v8, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v5, v6, v7, v8 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v3
  .line 85
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v3, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 86
    new-instance v5, Lapp/personal/habits/TodoPage$3;
    move-object/from16 v0, p0
    invoke-direct { v5, v0 }, Lapp/personal/habits/TodoPage$3;-><init>(Lapp/personal/habits/TodoPage;)V
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 89
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 90
    invoke-virtual { v9, v4 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 91
    const/4 v3, -1
    const/4 v4, -2
    const/4 v5, 0
    const/high16 v6, 16384
    move-object/from16 v0, p0
    invoke-direct { v0, v6 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v6
    const/4 v7, 0
    const/high16 v8, 16704
    move-object/from16 v0, p0
    invoke-direct { v0, v8 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v8
    invoke-static/range { v3 .. v8 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 93
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    if-nez v12, :L10
    const/4 v3, 0
  :L8
    invoke-static { v4, v3, v14 }, Lapp/personal/habits/QuickAddBar;->make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
    move-result-object v9
    const/4 v3, -1
    const/4 v4, -2
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16512
  .line 94
    move-object/from16 v0, p0
    invoke-direct { v0, v8 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v8
    invoke-static/range { v3 .. v8 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
  .line 93
    move-object/from16 v0, p1
    invoke-virtual { v0, v9, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 96
    if-eqz v12, :L11
    invoke-virtual { v12 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v3
    if-eqz v3, :L11
  .line 97
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-direct { v0, v1, v2, v12 }, Lapp/personal/habits/TodoPage;->renderChecklist(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
  :L9
  .line 164
    return-void
  :L10
  .line 93
    iget-object v3, v12, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    goto :L8
  :L11
  .line 101
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9 }, Ljava/util/ArrayList;-><init>()V
    new-instance v15, Ljava/util/ArrayList;
    invoke-direct { v15 }, Ljava/util/ArrayList;-><init>()V
    new-instance v16, Ljava/util/ArrayList;
    invoke-direct/range { v16 .. v16 }, Ljava/util/ArrayList;-><init>()V
    new-instance v17, Ljava/util/ArrayList;
    invoke-direct/range { v17 .. v17 }, Ljava/util/ArrayList;-><init>()V
  .line 102
    const/4 v3, 0
  .line 103
    move-object/from16 v0, p2
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v13, v3
  :L12
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L20
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Todo;
  .line 104
    move-object/from16 v0, p2
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v6
  .line 105
    if-eqz v14, :L16
  .line 106
    iget-boolean v4, v3, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v4, :L12
    iget-boolean v4, v3, Lapp/personal/habits/Todo;->checked:Z
    if-nez v4, :L12
  :L13
  .line 111
    add-int/lit8 v4, v13, 1
  .line 112
    iget-object v7, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v7, :L14
    invoke-virtual { v6 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v6
    if-eqz v6, :L17
  :L14
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L15
    move v13, v4
  .line 116
    goto :L12
  :L16
  .line 108
    invoke-virtual { v6 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v4
    if-nez v4, :L12
  .line 109
    if-eqz v12, :L13
    iget-object v4, v12, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v7, v6, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v4, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L13
    goto :L12
  :L17
  .line 113
    iget-object v6, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v6, v10 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v6
    if-eqz v6, :L18
    invoke-interface { v9, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L15
  :L18
  .line 114
    iget-object v6, v3, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v6, v10 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L19
    invoke-interface { v15, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L15
  :L19
  .line 115
    move-object/from16 v0, v17
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L15
  :L20
  .line 117
    if-nez v12, :L28
    move-object/from16 v0, p2
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 1
    if-le v3, v4, :L28
    const/4 v11, 1
  :L21
  .line 119
    if-nez v13, :L30
    if-nez v12, :L22
    if-eqz v14, :L30
  :L22
  .line 120
    if-eqz v14, :L29
    const-string v3, "No flagged tasks. Flag one from its menu, or add \u201c!\u201d when typing it."
  :L23
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v3 }, Lapp/personal/habits/TodoPage;->empty(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L24
  .line 128
    if-eqz v12, :L31
    invoke-virtual { v12 }, Lapp/personal/habits/TodoList;->manual()Z
    move-result v3
    if-eqz v3, :L31
  .line 130
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8, v9 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 131
    invoke-interface { v8, v15 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 132
    move-object/from16 v0, v16
    invoke-interface { v8, v0 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 133
    sget-object v3, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
    invoke-static { v8, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 134
    sget-object v3, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
    move-object/from16 v0, v17
    invoke-static { v0, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 135
    const-string v5, "arrows-sort"
    const-string v6, "Due now"
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v11, 0
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  .line 136
    const-string v5, "calendar"
    const-string v6, "Upcoming"
    const v7, -0x342c18
    const/4 v11, 0
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object/from16 v8, v17
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  :L25
  .line 150
    if-nez v12, :L35
    if-nez v14, :L35
  .line 151
    move-object/from16 v0, p2
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L26
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L34
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/TodoList;
  .line 152
    invoke-virtual { v3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v4
    if-eqz v4, :L26
  .line 153
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 154
    move-object/from16 v0, p2
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L27
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L32
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lapp/personal/habits/Todo;
    iget-object v7, v3, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v8, v4, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L27
    iget-boolean v7, v4, Lapp/personal/habits/Todo;->checked:Z
    if-nez v7, :L27
    invoke-interface { v5, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L27
  :L28
  .line 117
    const/4 v11, 0
    goto/16 :L21
  :L29
  .line 121
    const-string v3, "Nothing here yet. Type above to add a task. Tasks can repeat (every few days, on certain weekdays or dates, each quarter\u2026) and come back on their own when they're due."
    goto/16 :L23
  :L30
  .line 123
    invoke-interface { v9 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :L24
    invoke-interface { v15 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :L24
    invoke-static/range { v16 .. v16 }, Lapp/personal/habits/TodoPage;->onlyQuests(Ljava/util/List;)Z
    move-result v3
    if-eqz v3, :L24
    if-lez v13, :L24
  .line 124
    move-object/from16 v0, p0
    iget-object v3, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "All caught up"
    const/high16 v5, 16768
    const v6, -0x342c18
    const/4 v7, 1
    invoke-static { v3, v4, v5, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 125
    const/high16 v4, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    const/high16 v5, 16736
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 16512
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v7
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 126
    move-object/from16 v0, p1
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L24
  :L31
  .line 138
    sget-object v3, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    invoke-static { v9, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 139
    sget-object v3, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    invoke-static { v15, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 140
    sget-object v3, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    move-object/from16 v0, v16
    invoke-static { v0, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 141
    invoke-static/range { v16 .. v16 }, Lapp/personal/habits/TodoPage;->questsLast(Ljava/util/List;)V
  .line 142
    sget-object v3, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    move-object/from16 v0, v17
    invoke-static { v0, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 143
    const-string v5, "alert-circle"
    const-string v6, "Overdue"
    const v7, -0x4f38
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object v8, v9
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  .line 144
    const-string v5, "calendar-event"
    const-string v6, "Today"
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object v8, v15
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  .line 145
    const-string v5, "inbox"
    const-string v6, "Anytime"
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object/from16 v8, v16
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
  .line 146
    const-string v5, "calendar"
    const-string v6, "Upcoming"
    const v7, -0x342c18
    move-object/from16 v3, p0
    move-object/from16 v4, p1
    move-object/from16 v8, v17
    move-object/from16 v9, p2
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/TodoPage;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)V
    goto/16 :L25
  :L32
  .line 155
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L26
  .line 156
    sget-object v4, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
    invoke-static { v5, v4 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 157
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v6, "shopping-cart"
    iget-object v7, v3, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-interface { v5 }, Ljava/util/List;->size()I
    move-result v8
    invoke-static { v8 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v8
    iget v3, v3, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v3 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v3
    invoke-static { v4, v6, v7, v8, v3 }, Lapp/personal/habits/U;->header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v3
    move-object/from16 v0, p1
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 158
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v11
  :L33
    invoke-interface { v11 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L26
    invoke-interface { v11 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Todo;
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const/4 v5, 0
    move-object/from16 v0, p2
    invoke-static { v4, v3, v0, v10, v5 }, Lapp/personal/habits/TodoPage;->row(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Todo;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
    move-result-object v12
    const/4 v3, -1
    const/4 v4, -2
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v8, 16640
    move-object/from16 v0, p0
    invoke-direct { v0, v8 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v8
    invoke-static/range { v3 .. v8 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    move-object/from16 v0, p1
    invoke-virtual { v0, v12, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L33
  :L34
  .line 160
    if-nez v13, :L35
    move-object/from16 v0, p2
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-eqz v3, :L35
  .line 161
    const-string v3, "Type above to add your first task, e.g. \u201cmop weekly\u201d or \u201cpay rent 1st monthly\u201d."
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v3 }, Lapp/personal/habits/TodoPage;->empty(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L35
  .line 163
    const-string v3, "Swipe right to finish \u00b7 left to delete \u00b7 long-press to postpone or flag"
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v3 }, Lapp/personal/habits/TodoPage;->hint(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    goto/16 :L9
.end method

.method renderReorder(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
  .registers 16
  .prologue
  .line 168
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 169
    iget-object v0, p2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v3, p3, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v4, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
    invoke-virtual { p3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v3
    if-eqz v3, :L1
    iget-boolean v3, v0, Lapp/personal/habits/Todo;->checked:Z
    if-nez v3, :L0
  :L1
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 170
    invoke-virtual { p3 }, Lapp/personal/habits/TodoList;->manual()Z
    move-result v0
    if-eqz v0, :L6
    sget-object v0, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
  :L3
    invoke-static { v1, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 171
    iget-object v2, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-virtual { p3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, "Drag the handles to put items in the order you shop."
  :L4
  .line 172
    const/high16 v3, 16720
    const v4, -0x342c18
    const/4 v5, 0
  .line 171
    invoke-static { v2, v0, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 173
    const/high16 v2, 16512
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/high16 v3, 16512
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    const/4 v4, 0
    const/high16 v5, 16672
    invoke-direct { p0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    invoke-virtual { v0, v2, v3, v4, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 174
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 175
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L8
  .line 176
    const-string v0, "Nothing to reorder yet."
    invoke-direct { p0, p1, v0 }, Lapp/personal/habits/TodoPage;->empty(Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L5
  .line 218
    return-void
  :L6
  .line 170
    sget-object v0, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    goto :L3
  :L7
  .line 172
    const-string v0, "Drag the handles to set the order. This list will show tasks in your order."
    goto :L4
  :L8
  .line 179
    new-instance v6, Lapp/personal/habits/DragList;
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v6, v0 }, Lapp/personal/habits/DragList;-><init>(Landroid/content/Context;)V
  .line 180
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v7
  .line 181
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v8
  :L9
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L17
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 182
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 183
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/high16 v3, 16576
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    invoke-virtual { v9, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 184
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16800
    invoke-static { v1, v2 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v9, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 185
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 186
    iget v2, p3, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v2 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 187
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/high16 v3, 16672
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v9, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 188
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 189
    const/high16 v1, 16736
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual { v2, v1, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 190
    iget-object v3, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    iget-boolean v1, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v1, :L14
    const-string v1, "\ue004 "
  :L10
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v4, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v4, 16752
    const v5, -0xb0906
    const/4 v10, 1
    invoke-static { v3, v1, v4, v5, v10 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 191
    iget-object v1, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v1, :L13
    invoke-virtual { p3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-nez v1, :L13
  .line 192
    iget-object v3, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v4, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-static { v4, v7 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v1, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v5, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v1, v5, :L15
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "  \u00b7  \ue003 "
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v5, p2, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v0, v5 }, Lapp/personal/habits/Todo;->repeatLabel(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L11
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16704
  .line 193
    invoke-virtual { v0, v7 }, Lapp/personal/habits/Todo;->overdue(Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L16
    const v1, -0x4f38
  :L12
    const/4 v10, 0
  .line 192
    invoke-static { v3, v4, v5, v1, v10 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L13
  .line 194
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v9, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 195
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "grip-vertical"
    const v3, -0x342c18
    const/16 v4, 24
    invoke-static { v1, v2, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v10
  .line 196
    const/high16 v1, 16944
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/high16 v2, 16944
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v10, v1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 197
    const/high16 v1, 16672
    invoke-direct { p0, v1 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v1
    const/high16 v2, 16672
    invoke-direct { p0, v2 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v2
    const/high16 v3, 16672
    invoke-direct { p0, v3 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v3
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v4
    invoke-virtual { v10, v1, v2, v3, v4 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 198
    invoke-virtual { v9, v10 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 199
    iget-object v11, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    const/4 v0, -1
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 16640
    invoke-direct { p0, v5 }, Lapp/personal/habits/TodoPage;->dp(F)I
    move-result v5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v9, v10, v11, v0 }, Lapp/personal/habits/DragList;->add(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/widget/LinearLayout$LayoutParams;)V
    goto/16 :L9
  :L14
  .line 190
    const-string v1, ""
    goto/16 :L10
  :L15
  .line 192
    const-string v1, ""
    goto :L11
  :L16
  .line 193
    const v1, -0x342c18
    goto :L12
  :L17
  .line 201
    new-instance v0, Lapp/personal/habits/TodoPage$4;
    invoke-direct { v0, p0, p3 }, Lapp/personal/habits/TodoPage$4;-><init>(Lapp/personal/habits/TodoPage;Lapp/personal/habits/TodoList;)V
    invoke-virtual { v6, v0 }, Lapp/personal/habits/DragList;->setOnReorder(Lapp/personal/habits/DragList$OnReorder;)V
  .line 217
    invoke-virtual { p1, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto/16 :L5
.end method

.method share()V
  .registers 13
  .prologue
    const/16 v11, 10
  .line 605
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 606
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
  .line 607
    const-string v0, "*flagged"
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
  .line 608
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    if-eqz v4, :L7
  :L0
    const/4 v0, 0
    move-object v1, v0
  :L1
  .line 609
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
  .line 610
    if-eqz v4, :L8
    const-string v0, "Flagged"
  :L2
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ":\n"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 611
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 612
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L3
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L11
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 613
    invoke-virtual { v2, v0 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v8
  .line 614
    if-eqz v1, :L4
    iget-object v9, v1, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v10, v8, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v9, v10 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :L3
  :L4
  .line 615
    if-eqz v4, :L5
    iget-boolean v9, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v9, :L3
  :L5
  .line 616
    invoke-virtual { v8 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v8
    if-eqz v8, :L10
    iget-boolean v8, v0, Lapp/personal/habits/Todo;->checked:Z
    if-nez v8, :L3
  :L6
  .line 617
    invoke-interface { v6, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L7
  .line 608
    iget-object v0, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    iget-object v0, v0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v2, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    move-object v1, v0
    goto :L1
  :L8
  .line 610
    if-nez v1, :L9
    const-string v0, "To-do"
    goto :L2
  :L9
    iget-object v0, v1, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    goto :L2
  :L10
  .line 616
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v8
    if-nez v8, :L6
    goto :L3
  :L11
  .line 619
    if-eqz v1, :L16
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->manual()Z
    move-result v0
    if-eqz v0, :L16
    sget-object v0, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
  :L12
    invoke-static { v6, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 620
    invoke-interface { v6 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L13
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L17
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 621
    const-string v2, "- [ ] "
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v4, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 622
    invoke-virtual { v0, v3 }, Lapp/personal/habits/Todo;->overdue(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L14
    const-string v2, " (overdue)"
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L14
  .line 623
    invoke-virtual { v5, v11 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 624
    iget-object v0, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L15
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
    iget-boolean v4, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-nez v4, :L15
    const-string v4, "    - [ ] "
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v0, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L16
  .line 619
    sget-object v0, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    goto :L12
  :L17
  .line 626
    invoke-interface { v6 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L18
    const-string v0, "(nothing right now)\n"
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L18
  .line 627
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.SEND"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "text/plain"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "android.intent.extra.TEXT"
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 628
    iget-object v1, p0, Lapp/personal/habits/TodoPage;->a:Lapp/personal/habits/MainActivity;
    const-string v2, "Share list"
    invoke-static { v0, v2 }, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->startActivity(Landroid/content/Intent;)V
  .line 629
    return-void
.end method
