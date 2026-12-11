.class public Lapp/personal/habits/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

.field final static EXTRA_ADD:Ljava/lang/String; = "add"

.field final static EXTRA_BREATHE:Ljava/lang/String; = "breathe"

.field final static EXTRA_CHECKIN:Ljava/lang/String; = "checkin"

.field final static EXTRA_JOURNAL:Ljava/lang/String; = "journal"

.field final static EXTRA_LIST:Ljava/lang/String; = "list"

.field final static EXTRA_QUICK:Ljava/lang/String; = "quick"

.field final static EXTRA_TAB:Ljava/lang/String; = "tab"

.field final static M_ABOUT:I = 8

.field final static M_BACKUP:I = 4

.field final static M_CLEAR_GOT:I = 10

.field final static M_EDIT_LIST:I = 7

.field final static M_FOLDER:I = 13

.field final static M_NEW_LIST:I = 6

.field final static M_OBSIDIAN:I = 14

.field final static M_REORDER:I = 1

.field final static M_REORDER_TASKS:I = 12

.field final static M_RESTORE:I = 5

.field final static M_SETTINGS:I = 11

.field final static M_SHARE:I = 9

.field final static M_VACATION:I = 2

.field final static M_WEEK:I = 3

.field private final static REQ_BACKUP:I = 11

.field private final static REQ_FOLDER:I = 13

.field private final static REQ_OBSIDIAN:I = 14

.field private final static REQ_RESTORE:I = 12

.field final static TABS:I = 4

.field final static TAB_HABITS:I = 1

.field final static TAB_MIND:I = 3

.field final static TAB_TODAY:I = 0

.field final static TAB_TODO:I = 2

.field private actions:Landroid/widget/LinearLayout;

.field private backCallback:Ljava/lang/Object;

.field private backView:Landroid/widget/ImageView;

.field private content:Landroid/widget/LinearLayout;

.field detailId:Ljava/lang/String;

.field private detailPage:Lapp/personal/habits/HabitDetailPage;

.field private eyebrow:Landroid/widget/TextView;

.field focusQuickAdd:Z

.field private habitsPage:Lapp/personal/habits/HabitsPage;

.field private final handler:Landroid/os/Handler;

.field private final hideUndo:Ljava/lang/Runnable;

.field private lastKey:Ljava/lang/String;

.field listFilter:Ljava/lang/String;

.field private mindPage:Lapp/personal/habits/MindPage;

.field private pill:Landroid/view/View;

.field private pillPlaced:Z

.field reorder:Z

.field reorderTasks:Z

.field private resumed:Z

.field private root:Landroid/widget/FrameLayout;

.field private scroll:Lapp/personal/habits/PageScroll;

.field settings:Z

.field private settingsPage:Lapp/personal/habits/SettingsPage;

.field tab:I

.field private tabRow:Landroid/widget/LinearLayout;

.field private final tabs:[Landroid/widget/LinearLayout;

.field th:Lapp/personal/habits/U$Theme;

.field private final tick:Ljava/lang/Runnable;

.field private final tickers:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Ljava/lang/Runnable;",
      ">;"
    }
  .end annotation
.end field

.field private titleView:Landroid/widget/TextView;

.field private todayPage:Lapp/personal/habits/TodayPage;

.field private todoPage:Lapp/personal/habits/TodoPage;

.field private undoBar:Landroid/widget/LinearLayout;

.method public constructor <init>()V
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
  .line 48
    const/4 v0, 0
    iput v0, p0, Lapp/personal/habits/MainActivity;->tab:I
  .line 57
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->lastKey:Ljava/lang/String;
  .line 59
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
  .line 67
    const/4 v0, 4
    new-array v0, v0, [Landroid/widget/LinearLayout;
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->tabs:[Landroid/widget/LinearLayout;
  .line 101
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
  .line 102
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->tickers:Ljava/util/List;
  .line 105
    new-instance v0, Lapp/personal/habits/MainActivity$1;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$1;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->tick:Ljava/lang/Runnable;
  .line 112
    new-instance v0, Lapp/personal/habits/MainActivity$2;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$2;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->hideUndo:Ljava/lang/Runnable;
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/MainActivity;)Z
  .registers 2
  .prologue
  .line 36
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->resumed:Z
    return v0
.end method

.method static synthetic access$100(Lapp/personal/habits/MainActivity;)Ljava/util/List;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tickers:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$1000(Lapp/personal/habits/MainActivity;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$1100(Lapp/personal/habits/MainActivity;Landroid/view/View;)V
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lapp/personal/habits/MainActivity;->addMenu(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$1200(Lapp/personal/habits/MainActivity;Landroid/view/View;)V
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lapp/personal/habits/MainActivity;->showMenu(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$200(Lapp/personal/habits/MainActivity;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$300(Lapp/personal/habits/MainActivity;)V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->hideUndo()V
    return-void
.end method

.method static synthetic access$400(Lapp/personal/habits/MainActivity;)V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->goBack()V
    return-void
.end method

.method static synthetic access$500(Lapp/personal/habits/MainActivity;II)V
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/MainActivity;->slideTo(II)V
    return-void
.end method

.method static synthetic access$600(Lapp/personal/habits/MainActivity;Z)V
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lapp/personal/habits/MainActivity;->movePill(Z)V
    return-void
.end method

.method static synthetic access$700(Lapp/personal/habits/MainActivity;)Lapp/personal/habits/PageScroll;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    return-object v0
.end method

.method static synthetic access$800(Lapp/personal/habits/MainActivity;F)I
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v0
    return v0
.end method

.method static synthetic access$900(Lapp/personal/habits/MainActivity;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method private actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
  .registers 7
  .prologue
  .line 491
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v1, 42
    invoke-static { p0, p1, v0, v1, p2 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v1
  .line 492
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 16640
    invoke-direct { p0, v2 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v2
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 493
    if-eqz p3, :L0
    invoke-static { v1, p3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  :L0
  .line 494
    return-object v1
.end method

.method private addMenu(Landroid/view/View;)V
  .registers 8
  .prologue
    const/4 v5, 2
    const/4 v3, 1
    const/4 v4, 0
  .line 654
    new-instance v0, Landroid/widget/PopupMenu;
    invoke-direct { v0, p0, p1 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 655
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const-string v2, "New task"
    invoke-interface { v1, v4, v3, v4, v2 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 656
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const-string v2, "New habit"
    invoke-interface { v1, v4, v5, v3, v2 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 657
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const/4 v2, 3
    const-string v3, "New side quest"
    invoke-interface { v1, v4, v2, v5, v3 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 658
    new-instance v1, Lapp/personal/habits/MainActivity$22;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MainActivity$22;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 666
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->show()V
  .line 667
    return-void
.end method

.method private addMenuAndPlus(Ljava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 640
    const-string v0, "dots-vertical"
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { p0, v0, v1, v2 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v0
  .line 641
    const-string v1, "More"
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 642
    new-instance v1, Lapp/personal/habits/MainActivity$21;
    invoke-direct { v1, p0, v0 }, Lapp/personal/habits/MainActivity$21;-><init>(Lapp/personal/habits/MainActivity;Landroid/widget/ImageView;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 645
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 646
    const-string v0, "plus"
    const/4 v1, 1
    invoke-direct { p0, v0, v1, p1 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v0
  .line 647
    const/high16 v1, 16936
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->aurora(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 648
    const-string v1, "Add"
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 649
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 650
    return-void
.end method

.method private buildShell()V
  .registers 14
  .prologue
    const/4 v12, -2
    const/4 v11, -1
    const/high16 v10, 16576
    const/4 v9, 1
    const/4 v1, 0
  .line 340
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
  .line 341
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 342
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v11, v11 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 344
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 345
    const/high16 v3, 16736
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v3
    const/high16 v4, 16640
    invoke-direct { p0, v4 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    const/high16 v5, 16736
    invoke-direct { p0, v5 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v5
    const/high16 v6, 16512
    invoke-direct { p0, v6 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-virtual { v0, v3, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 346
    const-string v3, "chevron-left"
    const v4, -985862
    const/16 v5, 40
    invoke-static { p0, v3, v4, v5, v1 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v3
    iput-object v3, p0, Lapp/personal/habits/MainActivity;->backView:Landroid/widget/ImageView;
  .line 347
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->backView:Landroid/widget/ImageView;
    const-string v4, "Back"
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 348
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->backView:Landroid/widget/ImageView;
    new-instance v4, Lapp/personal/habits/MainActivity$5;
    invoke-direct { v4, p0 }, Lapp/personal/habits/MainActivity$5;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 351
    const/high16 v3, 16928
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v3
    const/high16 v4, 16928
    invoke-direct { p0, v4 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
  .line 352
    const/high16 v4, 16672
    invoke-direct { p0, v4 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  .line 353
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->backView:Landroid/widget/ImageView;
    invoke-virtual { v0, v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 354
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 355
    const-string v4, ""
    const/high16 v5, 16696
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v4, v5, v6, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
    iput-object v4, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
  .line 356
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    const v5, 1034147594
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 357
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 358
    const-string v4, ""
    const/high16 v5, 16904
    const v6, -985862
    invoke-static { p0, v4, v5, v6, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
    iput-object v4, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
  .line 359
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    invoke-static { }, Lapp/personal/habits/Disc;->display()Landroid/graphics/Typeface;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 360
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    invoke-virtual { v4, v9 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 361
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 362
    iget-object v4, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 363
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v0, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 364
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
    iput-object v3, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
  .line 365
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 366
    invoke-static { v11, v12 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 368
    new-instance v0, Lapp/personal/habits/PageScroll;
    invoke-direct { v0, p0 }, Lapp/personal/habits/PageScroll;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
  .line 369
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    new-instance v3, Lapp/personal/habits/MainActivity$6;
    invoke-direct { v3, p0 }, Lapp/personal/habits/MainActivity$6;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v3, v0, Lapp/personal/habits/PageScroll;->listener:Lapp/personal/habits/PageScroll$Listener;
  .line 381
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v0, v9 }, Lapp/personal/habits/PageScroll;->setFillViewport(Z)V
  .line 382
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/PageScroll;->setClipToPadding(Z)V
  .line 383
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/PageScroll;->setVerticalScrollBarEnabled(Z)V
  .line 384
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
  .line 385
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    const/high16 v3, 16768
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v3
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    const/high16 v5, 16768
    invoke-direct { p0, v5 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v5
    const/high16 v6, 17116
    invoke-direct { p0, v6 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-virtual { v0, v3, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 386
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v3, v4 }, Lapp/personal/habits/PageScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 387
    invoke-static { v11, v1 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
  .line 388
    const/high16 v3, 16256
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 389
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 392
    new-instance v3, Landroid/widget/FrameLayout;
    invoke-direct { v3, p0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 393
    const/high16 v0, 16880
    invoke-static { p0, v0 }, Lapp/personal/habits/Horizon;->bar(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 394
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v0
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v5
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-virtual { v3, v0, v4, v5, v6 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 395
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
  .line 396
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 36
    invoke-static { v4, v5 }, Lapp/personal/habits/Pal;->alpha(II)I
    move-result v4
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v6, 128
    invoke-static { v5, v6 }, Lapp/personal/habits/Pal;->alpha(II)I
    move-result v5
    const/high16 v6, 16832
    invoke-static { p0, v4, v5, v6 }, Lapp/personal/habits/Horizon;->star(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v0, v4 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 397
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v1, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 398
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
  .line 399
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v4, v11, v12 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v0, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 400
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    new-instance v4, Lapp/personal/habits/MainActivity$7;
    invoke-direct { v4, p0 }, Lapp/personal/habits/MainActivity$7;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 405
    const/4 v0, 4
    new-array v4, v0, [[Ljava/lang/String;
    const/4 v0, 2
    new-array v0, v0, [Ljava/lang/String;
    const-string v5, "Today"
    aput-object v5, v0, v1
    const-string v5, "sun"
    aput-object v5, v0, v9
    aput-object v0, v4, v1
    const/4 v0, 2
    new-array v0, v0, [Ljava/lang/String;
    const-string v5, "Habits"
    aput-object v5, v0, v1
    const-string v5, "flame"
    aput-object v5, v0, v9
    aput-object v0, v4, v9
    const/4 v0, 2
    const/4 v5, 2
    new-array v5, v5, [Ljava/lang/String;
    const-string v6, "To-do"
    aput-object v6, v5, v1
    const-string v6, "checklist"
    aput-object v6, v5, v9
    aput-object v5, v4, v0
    const/4 v0, 3
    const/4 v5, 2
    new-array v5, v5, [Ljava/lang/String;
    const-string v6, "Mind"
    aput-object v6, v5, v1
    const-string v6, "leaf"
    aput-object v6, v5, v9
    aput-object v5, v4, v0
    move v0, v1
  :L0
  .line 406
    const/4 v5, 4
    if-ge v0, v5, :L1
  .line 408
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 409
    const/16 v6, 17
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 410
    const/high16 v6, 16608
    invoke-direct { p0, v6 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v7
    invoke-virtual { v5, v1, v6, v1, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 411
    aget-object v6, v4, v0
    aget-object v6, v6, v9
    const v7, -4273445
    const/16 v8, 22
    invoke-static { p0, v6, v7, v8 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v6
  .line 412
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "icon:"
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    aget-object v8, v4, v0
    aget-object v8, v8, v9
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v6, v7 }, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V
  .line 413
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 414
    aget-object v6, v4, v0
    aget-object v6, v6, v1
    const/high16 v7, 16696
    const v8, -4273445
    invoke-static { p0, v6, v7, v8, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 415
    const/16 v7, 17
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setGravity(I)V
  .line 416
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 417
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    aget-object v7, v4, v0
    aget-object v7, v7, v1
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " tab"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 418
    new-instance v6, Lapp/personal/habits/MainActivity$8;
    invoke-direct { v6, p0, v0 }, Lapp/personal/habits/MainActivity$8;-><init>(Lapp/personal/habits/MainActivity;I)V
    invoke-static { v5, v6 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 432
    iget-object v6, p0, Lapp/personal/habits/MainActivity;->tabs:[Landroid/widget/LinearLayout;
    aput-object v5, v6, v0
  .line 433
    iget-object v6, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    const/high16 v7, 16256
    invoke-static { v7 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v7
    invoke-virtual { v6, v5, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 406
    add-int/lit8 v0, v0, 1
    goto/16 :L0
  :L1
  .line 435
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v0, 80
    invoke-direct { v4, v11, v12, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 436
    const/high16 v0, 16816
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v0
    const/high16 v5, 16816
    invoke-direct { p0, v5 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v5
    const/high16 v6, 16736
    invoke-direct { p0, v6 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-virtual { v4, v0, v1, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 437
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v3, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 439
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
  .line 440
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    const/high16 v5, 16800
    invoke-static { p0, v5 }, Lapp/personal/habits/Glass;->panel(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v5
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 441
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    const/high16 v5, 16768
    invoke-direct { p0, v5 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v5
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v7
    invoke-direct { p0, v10 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v8
    invoke-virtual { v0, v5, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 442
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    const/16 v5, 8
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 443
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v0, 80
    invoke-direct { v5, v11, v12, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 444
    const/high16 v0, 16816
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v0
    const/high16 v6, 16816
    invoke-direct { p0, v6 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v6
    const/high16 v7, 17080
    invoke-direct { p0, v7 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v7
    invoke-virtual { v5, v0, v1, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 445
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 447
    iget-object v6, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
    new-instance v0, Lapp/personal/habits/MainActivity$9;
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/MainActivity$9;-><init>(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/FrameLayout$LayoutParams;)V
    invoke-virtual { v6, v0 }, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
  .line 461
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->root:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setContentView(Landroid/view/View;)V
  .line 462
    return-void
.end method

.method private canGoBack()Z
  .registers 2
  .prologue
  .line 286
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-nez v0, :L0
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorder:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->settings:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private dp(F)I
  .registers 3
  .prologue
  .line 336
    invoke-static { p0, p1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    return v0
.end method

.method private goBack()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 290
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-eqz v0, :L1
    const/4 v0, 0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  :L0
  .line 296
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 297
    return-void
  :L1
  .line 291
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->settings:Z
    if-eqz v0, :L2
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->settings:Z
    goto :L0
  :L2
  .line 293
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorder:Z
  .line 294
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    goto :L0
.end method

.method private habitsEyebrow(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 8
  .prologue
    const/4 v0, 0
  .line 629
    invoke-virtual { p1 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v1
    if-eqz v1, :L1
    const-string v0, "VACATION MODE"
  :L0
  .line 636
    return-object v0
  :L1
  .line 631
    iget-object v1, p1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
    move v1, v0
    move v2, v0
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 632
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L2
  .line 633
    add-int/lit8 v2, v2, 1
  .line 634
    invoke-virtual { v0, p2 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L6
    add-int/lit8 v0, v1, 1
  :L3
    move v1, v0
  .line 635
    goto :L2
  :L4
  .line 636
    if-nez v2, :L5
    const-string v0, "NOTHING TODAY"
    goto :L0
  :L5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " OF "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " DONE TODAY"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L6
    move v0, v1
    goto :L3
.end method

.method private handleIntent(Landroid/content/Intent;)V
  .registers 9
  .prologue
    const/4 v6, 1
    const/4 v5, 0
    const/4 v4, 0
  .line 169
    if-nez p1, :L1
  :L0
  .line 245
    return-void
  :L1
  .line 170
    const-string v0, "journal"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 171
    const-string v1, "breathe"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 172
    if-nez v0, :L2
    if-eqz v1, :L3
  :L2
  .line 173
    const-string v2, "journal"
    invoke-virtual { p1, v2 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 174
    const-string v2, "breathe"
    invoke-virtual { p1, v2 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 175
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->settings:Z
  .line 176
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
  .line 177
    iput-object v5, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 178
    invoke-virtual { p0, v4 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 179
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 180
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v2
    new-instance v3, Lapp/personal/habits/MainActivity$3;
    invoke-direct { v3, p0, v0, v1 }, Lapp/personal/habits/MainActivity$3;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto :L0
  :L3
  .line 190
    const-string v0, "tab"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "checkin"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "quick"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    const-string v0, "add"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
  :L4
  .line 191
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->settings:Z
  .line 192
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
  :L5
  .line 194
    const-string v0, "tab"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L7
  .line 195
    const-string v0, "tab"
    invoke-virtual { p1, v0, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 196
    iput-object v5, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 197
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->reorder:Z
  .line 198
    const-string v0, "tab"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 199
    const-string v0, "add"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L6
    const-string v0, "list"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L6
  .line 200
    const-string v0, "list"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
  .line 201
    const-string v0, "list"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  :L6
  .line 203
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  :L7
  .line 205
    const-string v0, "checkin"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 206
    if-eqz v0, :L9
  .line 207
    const-string v1, "checkin"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 208
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { p0, v0, v1 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    move-result v1
    if-eqz v1, :L12
  .line 209
    invoke-static { p0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 210
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 211
    invoke-static { v1 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 212
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v0
  .line 213
    if-eqz v0, :L8
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v1 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v1
    invoke-static { v0, v3, v1 }, Lapp/personal/habits/HabitsPage;->status(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->plain(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L8
  .line 217
    invoke-virtual { p0, v6 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 218
    iput-object v5, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 219
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  :L9
  .line 221
    const-string v0, "quick"
    invoke-virtual { p1, v0, v4 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L11
  .line 222
    const-string v0, "quick"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 223
    iget v0, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-ne v0, v6, :L10
    invoke-virtual { p0, v4 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  :L10
  .line 224
    iput-object v5, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 225
    iput-boolean v6, p0, Lapp/personal/habits/MainActivity;->focusQuickAdd:Z
  .line 226
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  :L11
  .line 228
    const-string v0, "add"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 229
    if-eqz v0, :L0
  .line 230
    const-string v1, "add"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 231
    iput-object v5, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 232
    const-string v1, "habit"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
  .line 233
    invoke-virtual { p0, v6 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 234
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 235
    invoke-static { p0, v5 }, Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto/16 :L0
  :L12
  .line 215
    const-string v0, "Already done for today"
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L8
  :L13
  .line 237
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 238
    const-string v0, "list"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 239
    const-string v1, "list"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
  .line 240
    if-eqz v0, :L14
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
  :L14
  .line 241
    iput-boolean v6, p0, Lapp/personal/habits/MainActivity;->focusQuickAdd:Z
  .line 242
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto/16 :L0
.end method

.method private hideUndo()V
  .registers 5
  .prologue
  .line 751
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->hideUndo:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 752
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getVisibility()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 756
    return-void
  :L1
  .line 753
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16768
    invoke-direct { p0, v1 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 160
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/MainActivity$25;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MainActivity$25;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 755
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto :L0
.end method

.method private movePill(Z)V
  .registers 6
  .prologue
  .line 74
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getWidth()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 92
    return-void
  :L1
  .line 75
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getWidth()I
    move-result v0
    div-int/lit8 v1, v0, 4
  .line 76
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 77
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->tabRow:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v2
  .line 78
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
    if-ne v3, v1, :L2
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I
    if-eq v3, v2, :L3
  :L2
  .line 79
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 80
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 81
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 83
    iget v0, p0, Lapp/personal/habits/MainActivity;->tab:I
    mul-int/2addr v0, v1
    int-to-float v0, v0
  .line 84
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 85
    if-eqz p1, :L5
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->pillPlaced:Z
    if-eqz v1, :L5
  .line 86
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 260
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const v2, 1072064102
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 87
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L4
  .line 91
    const/4 v0, 1
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->pillPlaced:Z
    goto :L0
  :L5
  .line 89
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->pill:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
.end method

.method private pageKey()Ljava/lang/String;
  .registers 3
  .prologue
  .line 498
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorder:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->settings:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private renderPage()V
  .registers 13
  .prologue
    const v5, -4273445
    const/high16 v11, 16848
    const/4 v6, 0
    const/4 v3, 1
    const/4 v4, 0
  .line 514
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tickers:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 515
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->tick:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 516
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v8
  .line 517
    invoke-static { v8 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 518
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    invoke-virtual { v8, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v0
    if-nez v0, :L0
    iput-object v6, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  :L0
  .line 519
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-eqz v0, :L1
    iput v3, p0, Lapp/personal/habits/MainActivity;->tab:I
  :L1
    move v7, v4
  :L2
  .line 520
    const/4 v0, 4
    if-ge v7, v0, :L9
  .line 521
    iget v0, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-ne v0, v7, :L6
    move v2, v3
  :L3
  .line 522
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tabs:[Landroid/widget/LinearLayout;
    aget-object v9, v0, v7
  .line 523
    invoke-virtual { v9, v4 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 524
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const/4 v10, 5
    invoke-virtual { v1, v10 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v10
  .line 525
    if-eqz v2, :L7
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
  :L4
    invoke-static { p0, v10, v1 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 526
    invoke-virtual { v9, v3 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    if-eqz v2, :L8
    const v1, -985862
  :L5
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 520
    add-int/lit8 v0, v7, 1
    move v7, v0
    goto :L2
  :L6
    move v2, v4
  .line 521
    goto :L3
  :L7
    move v1, v5
  .line 525
    goto :L4
  :L8
    move v1, v5
  .line 526
    goto :L5
  :L9
  .line 528
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->movePill(Z)V
  .line 529
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 530
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->backView:Landroid/widget/ImageView;
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-nez v0, :L10
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->settings:Z
    if-eqz v0, :L13
  :L10
    move v0, v4
  :L11
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 531
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 532
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    const/high16 v1, 16904
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 533
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->updateBackCallback()V
  .line 535
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
  .line 536
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->settings:Z
    if-eqz v1, :L14
  .line 537
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "HABITS "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->versionName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 538
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    const-string v1, "Settings"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 539
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->settingsPage:Lapp/personal/habits/SettingsPage;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v8 }, Lapp/personal/habits/SettingsPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
  :L12
  .line 618
    return-void
  :L13
  .line 530
    const/16 v0, 8
    goto :L11
  :L14
  .line 542
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    if-eqz v1, :L15
  .line 543
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    invoke-virtual { v8, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v0
  .line 544
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    iget-object v2, v8, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v0, v2 }, Lapp/personal/habits/Habit;->scheduleText(Ljava/time/DayOfWeek;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 545
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 546
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    invoke-virtual { v1, v11 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 547
    const-string v1, "pencil"
    new-instance v2, Lapp/personal/habits/MainActivity$12;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/MainActivity$12;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
    invoke-direct { p0, v1, v4, v2 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v1
  .line 550
    const-string v2, "Edit habit"
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 551
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 552
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->detailPage:Lapp/personal/habits/HabitDetailPage;
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2, v8, v0 }, Lapp/personal/habits/HabitDetailPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;)V
    goto :L12
  :L15
  .line 555
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-nez v1, :L16
  .line 556
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    const-string v2, "EEEE \u00b7 MMM d"
    invoke-static { v2 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 557
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    const-string v1, "Today"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 558
    const-string v0, "dice-5"
    new-instance v1, Lapp/personal/habits/MainActivity$13;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MainActivity$13;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v0, v4, v1 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v0
  .line 561
    const-string v1, "Pick one for me"
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 562
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 563
    new-instance v0, Lapp/personal/habits/MainActivity$14;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$14;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->addMenuAndPlus(Ljava/lang/Runnable;)V
  .line 566
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->todayPage:Lapp/personal/habits/TodayPage;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v8 }, Lapp/personal/habits/TodayPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
    goto/16 :L12
  :L16
  .line 567
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    const/4 v2, 3
    if-ne v1, v2, :L17
  .line 568
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    const-string v2, "EEEE \u00b7 MMM d"
    invoke-static { v2 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 569
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    const-string v1, "Mind"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 570
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    const-string v1, "history"
    new-instance v2, Lapp/personal/habits/MainActivity$15;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MainActivity$15;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v1, v4, v2 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 573
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    const-string v1, "Journal history"
    invoke-virtual { v0, v1 }, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 574
    const-string v0, "dots-vertical"
    invoke-direct { p0, v0, v4, v6 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v0
  .line 575
    const-string v1, "More"
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 576
    new-instance v1, Lapp/personal/habits/MainActivity$16;
    invoke-direct { v1, p0, v0 }, Lapp/personal/habits/MainActivity$16;-><init>(Lapp/personal/habits/MainActivity;Landroid/widget/ImageView;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 579
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 580
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->mindPage:Lapp/personal/habits/MindPage;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v8 }, Lapp/personal/habits/MindPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
    goto/16 :L12
  :L17
  .line 581
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-ne v1, v3, :L24
  .line 582
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    iget-boolean v2, p0, Lapp/personal/habits/MainActivity;->reorder:Z
    if-eqz v2, :L21
    const-string v0, "DRAG THE HANDLES"
  :L18
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 583
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorder:Z
    if-eqz v0, :L22
    const-string v0, "Reorder"
  :L19
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 584
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorder:Z
    if-eqz v0, :L23
  .line 585
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    const-string v1, "check"
    new-instance v2, Lapp/personal/habits/MainActivity$17;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MainActivity$17;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v1, v3, v2 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L20
  .line 593
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->habitsPage:Lapp/personal/habits/HabitsPage;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v8 }, Lapp/personal/habits/HabitsPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
    goto/16 :L12
  :L21
  .line 582
    invoke-direct { p0, v8, v0 }, Lapp/personal/habits/MainActivity;->habitsEyebrow(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v0
    goto :L18
  :L22
  .line 583
    const-string v0, "Habits"
    goto :L19
  :L23
  .line 589
    new-instance v0, Lapp/personal/habits/MainActivity$18;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$18;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->addMenuAndPlus(Ljava/lang/Runnable;)V
    goto :L20
  :L24
  .line 595
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L26
    move-object v0, v6
  :L25
  .line 596
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
    if-eqz v1, :L27
    if-eqz v0, :L27
  .line 597
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    const-string v2, "DRAG THE HANDLES"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 598
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Reorder "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v4, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 599
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    invoke-virtual { v1, v11 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 600
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->actions:Landroid/widget/LinearLayout;
    const-string v2, "check"
    new-instance v4, Lapp/personal/habits/MainActivity$19;
    invoke-direct { v4, p0 }, Lapp/personal/habits/MainActivity$19;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v2, v3, v4 }, Lapp/personal/habits/MainActivity;->actionButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/ImageView;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 603
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->todoPage:Lapp/personal/habits/TodoPage;
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2, v8, v0 }, Lapp/personal/habits/TodoPage;->renderReorder(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/TodoList;)V
    goto/16 :L12
  :L26
  .line 595
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v8, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    goto :L25
  :L27
  .line 606
    iput-boolean v4, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
  .line 607
    const-string v1, "*flagged"
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
  .line 608
    iget-object v3, p0, Lapp/personal/habits/MainActivity;->eyebrow:Landroid/widget/TextView;
    if-eqz v2, :L30
    const-string v1, "SMART LIST"
  :L28
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 609
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->titleView:Landroid/widget/TextView;
    if-eqz v2, :L33
    const-string v0, "Flagged"
  :L29
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 610
    new-instance v0, Lapp/personal/habits/MainActivity$20;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$20;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->addMenuAndPlus(Ljava/lang/Runnable;)V
  .line 616
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->todoPage:Lapp/personal/habits/TodoPage;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1, v8 }, Lapp/personal/habits/TodoPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
    goto/16 :L12
  :L30
  .line 608
    if-nez v0, :L31
    const-string v1, "ALL LISTS"
    goto :L28
  :L31
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v1
    if-eqz v1, :L32
    const-string v1, "CHECKLIST"
    goto :L28
  :L32
    const-string v1, "LIST"
    goto :L28
  :L33
  .line 609
    if-nez v0, :L34
    const-string v0, "To-do"
    goto :L29
  :L34
    iget-object v0, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    goto :L29
.end method

.method private showMenu(Landroid/view/View;)V
  .registers 11
  .prologue
    const/16 v8, 9
    const/4 v7, 2
    const/4 v6, 1
    const/4 v5, 0
  .line 765
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 766
    new-instance v2, Landroid/widget/PopupMenu;
    invoke-direct { v2, p0, p1 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 767
    invoke-virtual { v2 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v3
  .line 768
    iget v0, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-ne v0, v6, :L2
  .line 769
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-le v0, v6, :L0
    const-string v0, "Reorder habits"
    invoke-interface { v3, v5, v6, v5, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L0
  .line 770
    invoke-virtual { v1 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v0
    if-eqz v0, :L6
    const-string v0, "End vacation mode"
  :L1
    invoke-interface { v3, v5, v7, v6, v0 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L2
  .line 772
    iget v0, p0, Lapp/personal/habits/MainActivity;->tab:I
    if-ne v0, v7, :L5
  .line 773
    const/4 v0, 6
    const-string v4, "New list"
    invoke-interface { v3, v5, v0, v5, v4 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 774
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L7
    const/4 v0, 0
  :L3
  .line 775
    if-eqz v0, :L4
  .line 776
    const/4 v1, 7
    const-string v4, "Edit this list"
    invoke-interface { v3, v5, v1, v6, v4 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 777
    const/16 v1, 12
    const-string v4, "Reorder"
    invoke-interface { v3, v5, v1, v7, v4 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 778
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L4
    const/16 v0, 10
    const/4 v1, 3
    const-string v4, "Clear \u201cGot it\u201d"
    invoke-interface { v3, v5, v0, v1, v4 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L4
  .line 780
    const/4 v0, 4
    const-string v1, "Share as text"
    invoke-interface { v3, v5, v8, v0, v1 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  :L5
  .line 782
    const/16 v0, 11
    const-string v1, "Settings"
    invoke-interface { v3, v5, v0, v8, v1 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 783
    new-instance v0, Lapp/personal/habits/MainActivity$26;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$26;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v2, v0 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 789
    invoke-virtual { v2 }, Landroid/widget/PopupMenu;->show()V
  .line 790
    return-void
  :L6
  .line 770
    const-string v0, "Vacation mode"
    goto :L1
  :L7
  .line 774
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    goto :L3
.end method

.method private showUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
  .registers 11
  .prologue
    const/high16 v3, 16704
    const/high16 v4, 16640
    const/high16 v7, 16256
    const/4 v6, 0
    const/4 v5, 0
  .line 716
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 717
    const/high16 v0, 16736
    const v1, -985862
    invoke-static { p0, p1, v0, v1, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 718
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 719
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 720
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-static { v7 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 721
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 722
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v1
    invoke-direct { p0, v4 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v2
    invoke-direct { p0, v3 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v3
    invoke-direct { p0, v4 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 723
    const-string v1, "arrow-back-up"
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v3, 18
    invoke-static { p0, v1, v2, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 724
    const-string v1, "UNDO"
    const/high16 v2, 16720
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v4, 1
    invoke-static { p0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 725
    const v2, 1034147594
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 726
    const/high16 v2, 16576
    invoke-direct { p0, v2 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v2
    invoke-virtual { v1, v2, v5, v5, v5 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 727
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 728
    new-instance v1, Lapp/personal/habits/MainActivity$24;
    invoke-direct { v1, p0, p2 }, Lapp/personal/habits/MainActivity$24;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 735
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 736
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->setAlpha(F)V
  .line 737
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    const/high16 v1, 16768
    invoke-direct { p0, v1 }, Lapp/personal/habits/MainActivity;->dp(F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setTranslationY(F)V
  .line 738
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 739
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 180
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 740
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->hideUndo:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 741
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->hideUndo:Ljava/lang/Runnable;
    const-wide/16 v2, 5000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 742
    return-void
.end method

.method private slideTo(II)V
  .registers 11
  .prologue
  .line 477
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->content:Landroid/widget/LinearLayout;
  .line 478
    const/4 v0, 1
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v1 }, Lapp/personal/habits/PageScroll;->getWidth()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v4, v0
  .line 479
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 480
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    neg-int v1, p2
    int-to-float v1, v1
    mul-float/2addr v1, v4
    const/high16 v3, 16000
    mul-float/2addr v1, v3
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v6, 110
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v6
    new-instance v0, Lapp/personal/habits/MainActivity$10;
    move-object v1, p0
    move v3, p2
    move v5, p1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/MainActivity$10;-><init>(Lapp/personal/habits/MainActivity;Landroid/view/View;IFI)V
    invoke-virtual { v6, v0 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 487
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 488
    return-void
.end method

.method private updateBackCallback()V
  .registers 4
  .prologue
  .line 307
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 33
    if-ge v0, v1, :L1
  :L0
  .line 319
    return-void
  :L1
  .line 308
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;
    move-result-object v1
  .line 309
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->canGoBack()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->backCallback:Ljava/lang/Object;
    if-nez v0, :L2
  .line 310
    new-instance v0, Lapp/personal/habits/MainActivity$4;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$4;-><init>(Lapp/personal/habits/MainActivity;)V
  .line 313
    const/4 v2, 0
    invoke-interface { v1, v2, v0 }, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
  .line 314
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->backCallback:Ljava/lang/Object;
    goto :L0
  :L2
  .line 315
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->canGoBack()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->backCallback:Ljava/lang/Object;
    if-eqz v0, :L0
  .line 316
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->backCallback:Ljava/lang/Object;
    check-cast v0, Landroid/window/OnBackInvokedCallback;
    invoke-interface { v1, v0 }, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
  .line 317
    const/4 v0, 0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->backCallback:Ljava/lang/Object;
    goto :L0
.end method

.method addTicker(Ljava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 328
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->tickers:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 329
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->tick:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 330
    iget-boolean v0, p0, Lapp/personal/habits/MainActivity;->resumed:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->tick:Ljava/lang/Runnable;
    const-wide/16 v2, 1000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 331
    return-void
.end method

.method askNotificationPermission()V
  .registers 4
  .prologue
  .line 690
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 33
    if-lt v0, v1, :L0
    const-string v0, "android.permission.POST_NOTIFICATIONS"
  .line 691
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :L0
  .line 692
    const/4 v0, 1
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.POST_NOTIFICATIONS"
    aput-object v2, v0, v1
    const/4 v1, 5
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->requestPermissions([Ljava/lang/String;I)V
  :L0
  .line 694
    return-void
.end method

.method changed()V
  .registers 1
  .prologue
  .line 671
    invoke-static { p0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 672
    invoke-static { p0 }, Lapp/personal/habits/Shortcuts;->update(Landroid/content/Context;)V
  .line 673
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 674
    return-void
.end method

.method confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
  .registers 8
  .prologue
  .line 681
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    new-instance v1, Lapp/personal/habits/MainActivity$23;
    invoke-direct { v1, p0, p4 }, Lapp/personal/habits/MainActivity$23;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .line 682
    invoke-virtual { v0, p3, v1 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Cancel"
    const/4 v2, 0
  .line 685
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 686
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 687
    return-void
.end method

.method offerUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
  .registers 3
  .prologue
  .line 712
    if-eqz p2, :L0
    invoke-direct { p0, p1, p2 }, Lapp/personal/habits/MainActivity;->showUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
  :L0
  .line 713
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L10
  .catch Ljava/lang/Exception; { :L12 .. :L14 } :L15
  .catch Ljava/lang/Exception; { :L16 .. :L17 } :L15
  .registers 9
  .prologue
  .line 895
    invoke-super { p0, p1, p2, p3 }, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
  .line 896
    const/4 v0, -1
    if-ne p2, v0, :L0
    if-eqz p3, :L0
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :L1
  :L0
  .line 959
    return-void
  :L1
  .line 897
    invoke-virtual { p3 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
  .line 898
    const/16 v1, 14
    if-ne p1, v1, :L4
  .line 899
    invoke-static { p0, v0 }, Lapp/personal/habits/Obsidian;->setFolder(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L3
  .line 900
    const-string v0, "Writing Habits Journal.md\u2026"
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 901
    new-instance v0, Lapp/personal/habits/MainActivity$29;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$29;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { p0, v0 }, Lapp/personal/habits/Obsidian;->exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  :L2
  .line 910
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L3
  .line 908
    const-string v0, "Couldn't use that folder. Try another one."
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L2
  :L4
  .line 913
    const/16 v1, 13
    if-ne p1, v1, :L7
  .line 914
    invoke-static { p0, v0 }, Lapp/personal/habits/AutoBackup;->setFolder(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L6
  .line 915
    const-string v0, "Auto-backup is on. Backing up now\u2026"
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 916
    new-instance v0, Lapp/personal/habits/MainActivity$30;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MainActivity$30;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { p0, v0 }, Lapp/personal/habits/AutoBackup;->runNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  :L5
  .line 922
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L6
  .line 920
    const-string v0, "Couldn't use that folder. Try another one."
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L5
  :L7
  .line 925
    const/16 v1, 11
    if-ne p1, v1, :L11
  :L8
  .line 927
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "wt"
    invoke-virtual { v1, v0, v2 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v0
  .line 928
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
    invoke-static { v1 }, Lapp/personal/habits/Store;->toJson(Lapp/personal/habits/Store$Data;)Lorg/json/JSONObject;
    move-result-object v1
    const/4 v2, 2
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "UTF-8"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/io/OutputStream;->write([B)V
  .line 929
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  .line 930
    const-string v0, "Backup saved"
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L9
    goto :L0
  :L10
  .line 931
    move-exception v0
  .line 932
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Couldn't save backup: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto/16 :L0
  :L11
  .line 934
    const/16 v1, 12
    if-ne p1, v1, :L0
  :L12
  .line 936
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 937
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 938
    const/16 v2, 8192
    new-array v2, v2, [B
  :L13
  .line 940
    invoke-virtual { v0, v2 }, Ljava/io/InputStream;->read([B)I
    move-result v3
    if-lez v3, :L16
    const/4 v4, 0
    invoke-virtual { v1, v2, v4, v3 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
  :L14
    goto :L13
  :L15
  .line 955
    move-exception v0
  .line 956
    const-string v0, "That file isn't a Habits backup"
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto/16 :L0
  :L16
  .line 941
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  .line 942
    const-string v0, "UTF-8"
    invoke-virtual { v1, v0 }, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->fromJson(Ljava/lang/String;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 943
    const-string v1, "Restore this backup?"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
  .line 944
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " habits, "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " tasks in "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v3, 1
    iget-object v4, v0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " lists.\n\nThis replaces everything currently in the app."
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "Restore"
    new-instance v4, Lapp/personal/habits/MainActivity$31;
    invoke-direct { v4, p0, v0 }, Lapp/personal/habits/MainActivity$31;-><init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;)V
  .line 943
    invoke-virtual { p0, v1, v2, v3, v4 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
  :L17
    goto/16 :L0
.end method

.method public onBackPressed()V
  .registers 2
  .prologue
  .line 301
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->canGoBack()Z
    move-result v0
    if-eqz v0, :L1
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->goBack()V
  :L0
  .line 303
    return-void
  :L1
  .line 302
    invoke-super { p0 }, Landroid/app/Activity;->onBackPressed()V
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .catch Ljava/lang/RuntimeException; { :L2 .. :L3 } :L4
  .registers 6
  .prologue
    const/4 v3, 0
  .line 118
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 119
    invoke-static { }, Lapp/personal/habits/Glass;->appTheme()I
    move-result v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->setTheme(I)V
  .line 120
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 121
    invoke-static { p0 }, Lapp/personal/habits/CrashLog;->install(Landroid/content/Context;)V
  .line 122
    new-instance v0, Lapp/personal/habits/U$Theme;
    invoke-direct { v0, p0 }, Lapp/personal/habits/U$Theme;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
  .line 123
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 124
    const-string v1, "listFilter"
    const-string v2, ""
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
  .line 125
    const-string v1, "lastTab"
    invoke-interface { v0, v1, v3 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/MainActivity;->tab:I
  .line 126
    if-eqz p1, :L0
  .line 127
    const-string v0, "tab"
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/MainActivity;->tab:I
  .line 128
    const-string v0, "detail"
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 129
    const-string v0, "settings"
    invoke-virtual { p1, v0, v3 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->settings:Z
  :L0
  .line 131
    new-instance v0, Lapp/personal/habits/TodayPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/TodayPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->todayPage:Lapp/personal/habits/TodayPage;
  .line 132
    new-instance v0, Lapp/personal/habits/HabitsPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/HabitsPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->habitsPage:Lapp/personal/habits/HabitsPage;
  .line 133
    new-instance v0, Lapp/personal/habits/HabitDetailPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/HabitDetailPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->detailPage:Lapp/personal/habits/HabitDetailPage;
  .line 134
    new-instance v0, Lapp/personal/habits/TodoPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/TodoPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->todoPage:Lapp/personal/habits/TodoPage;
  .line 135
    new-instance v0, Lapp/personal/habits/SettingsPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/SettingsPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->settingsPage:Lapp/personal/habits/SettingsPage;
  .line 136
    new-instance v0, Lapp/personal/habits/MindPage;
    invoke-direct { v0, p0 }, Lapp/personal/habits/MindPage;-><init>(Lapp/personal/habits/MainActivity;)V
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->mindPage:Lapp/personal/habits/MindPage;
  .line 138
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-static { }, Lapp/personal/habits/Glass;->background()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 139
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V
  .line 140
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 141
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 142
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L1
  .line 143
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V
  .line 144
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V
  :L1
  .line 146
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->buildShell()V
  :L2
  .line 148
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;
    move-result-object v0
  .line 149
    if-eqz v0, :L3
    const/4 v1, 0
    const/16 v2, 24
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V
  :L3
  .line 154
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->ensureChannel(Landroid/content/Context;)V
  .line 155
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->reschedule(Landroid/content/Context;)V
  .line 156
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 157
    invoke-static { p0 }, Lapp/personal/habits/CrashLog;->showIfAny(Landroid/app/Activity;)V
  .line 158
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-direct { p0, v0 }, Lapp/personal/habits/MainActivity;->handleIntent(Landroid/content/Intent;)V
  .line 159
    return-void
  :L4
  .line 151
    move-exception v0
    goto :L3
.end method

.method onMenu(I)V
  .registers 6
  .prologue
    const/4 v3, 0
    const/16 v2, 195
    const/4 v0, 1
  .line 793
    packed-switch p1, :L18
  :L0
  .line 891
    return-void
  :L1
  .line 795
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorder:Z
  .line 796
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L2
  .line 799
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
  .line 800
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L3
  .line 803
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->settings:Z
  .line 804
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
    goto :L0
  :L4
  .line 807
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 808
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 810
    const/16 v1, 13
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto :L0
  :L5
  .line 814
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 815
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 817
    const/16 v1, 14
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto :L0
  :L6
  .line 821
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 822
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->onVacation()Z
    move-result v1
    if-nez v1, :L7
  .line 823
    const-string v0, "Start vacation mode?"
    const-string v1, "Streaks are paused until you turn it off. Days on vacation don't count against any habit."
    const-string v2, "Start"
    new-instance v3, Lapp/personal/habits/MainActivity$27;
    invoke-direct { v3, p0 }, Lapp/personal/habits/MainActivity$27;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { p0, v0, v1, v2, v3 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    goto :L0
  :L7
  .line 834
    const/4 v1, 0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/Store$Data;->setVacation(ZLjava/time/LocalDate;)V
  .line 835
    invoke-static { p0, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 836
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 837
    const-string v0, "Welcome back! Streaks are running again."
    invoke-virtual { p0, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L0
  :L8
  .line 842
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 843
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    sget-object v2, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    if-ne v0, v2, :L10
    sget-object v0, Ljava/time/DayOfWeek;->MONDAY:Ljava/time/DayOfWeek;
  :L9
    iput-object v0, v1, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
  .line 844
    invoke-static { p0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 845
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L10
  .line 843
    sget-object v0, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    goto :L9
  :L11
  .line 849
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "application/json"
  .line 850
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "android.intent.extra.TITLE"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "habits-backup-"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 851
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ".json"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 852
    const/16 v1, 11
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto/16 :L0
  :L12
  .line 856
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "*/*"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 857
    const/16 v1, 12
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto/16 :L0
  :L13
  .line 861
    invoke-static { p0, v3 }, Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto/16 :L0
  :L14
  .line 864
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-static { p0, v0 }, Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    goto/16 :L0
  :L15
  .line 867
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->todoPage:Lapp/personal/habits/TodoPage;
    invoke-virtual { v0 }, Lapp/personal/habits/TodoPage;->share()V
    goto/16 :L0
  :L16
  .line 870
    const-string v0, "Cleared \u201cGot it\u201d"
    new-instance v1, Lapp/personal/habits/MainActivity$28;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MainActivity$28;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
    goto/16 :L0
  :L17
  .line 882
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Habits "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->versionName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Habits and to-dos, with widgets.\n\nIcons: Tabler Icons (MIT license).\n\nTurn on auto-backup in Settings: uninstalling the app deletes everything that isn't backed up."
  .line 883
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "OK"
  .line 886
    invoke-virtual { v0, v1, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    goto/16 :L0
  .line 793
  :L18
  .packed-switch 1
    :L1
    :L6
    :L8
    :L11
    :L12
    :L13
    :L14
    :L17
    :L15
    :L16
    :L3
    :L2
    :L4
    :L5
  .end packed-switch
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
  .registers 2
  .prologue
  .line 163
    invoke-super { p0, p1 }, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V
  .line 164
    invoke-virtual { p0, p1 }, Lapp/personal/habits/MainActivity;->setIntent(Landroid/content/Intent;)V
  .line 165
    invoke-direct { p0, p1 }, Lapp/personal/habits/MainActivity;->handleIntent(Landroid/content/Intent;)V
  .line 166
    return-void
.end method

.method protected onPause()V
  .registers 3
  .prologue
  .line 272
    invoke-super { p0 }, Landroid/app/Activity;->onPause()V
  .line 273
    const/4 v0, 0
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->resumed:Z
  .line 274
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->tick:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 275
    return-void
.end method

.method protected onResume()V
  .registers 2
  .prologue
  .line 262
    invoke-super { p0 }, Landroid/app/Activity;->onResume()V
  .line 263
    const/4 v0, 1
    iput-boolean v0, p0, Lapp/personal/habits/MainActivity;->resumed:Z
  .line 264
    invoke-static { p0 }, Lapp/personal/habits/Actions;->daily(Landroid/content/Context;)V
  .line 265
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 266
    invoke-static { p0 }, Lapp/personal/habits/Shortcuts;->update(Landroid/content/Context;)V
  .line 267
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->runIfDue(Landroid/content/Context;)V
  .line 268
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
  .registers 4
  .prologue
  .line 254
    invoke-super { p0, p1 }, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V
  .line 255
    const-string v0, "tab"
    iget v1, p0, Lapp/personal/habits/MainActivity;->tab:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 256
    const-string v0, "detail"
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  .line 257
    const-string v0, "settings"
    iget-boolean v1, p0, Lapp/personal/habits/MainActivity;->settings:Z
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 258
    return-void
.end method

.method protected onStop()V
  .registers 1
  .prologue
  .line 279
    invoke-super { p0 }, Landroid/app/Activity;->onStop()V
  .line 280
    invoke-static { p0 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V
  .line 281
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
  .line 282
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->exportIfDue(Landroid/content/Context;)V
  .line 283
    return-void
.end method

.method openTab(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 466
    invoke-virtual { p0, p1 }, Lapp/personal/habits/MainActivity;->setTab(I)V
  .line 467
    const/4 v0, 0
    iput-object v0, p0, Lapp/personal/habits/MainActivity;->detailId:Ljava/lang/String;
  .line 468
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorder:Z
  .line 469
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->settings:Z
  .line 470
    iput-boolean v1, p0, Lapp/personal/habits/MainActivity;->reorderTasks:Z
  .line 471
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v0, v1, v1 }, Lapp/personal/habits/PageScroll;->scrollTo(II)V
  .line 472
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 473
    return-void
.end method

.method render()V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 503
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->pageKey()Ljava/lang/String;
    move-result-object v2
  .line 504
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->lastKey:Ljava/lang/String;
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v0 }, Lapp/personal/habits/PageScroll;->getScrollY()I
    move-result v0
  :L0
  .line 505
    iput-object v2, p0, Lapp/personal/habits/MainActivity;->lastKey:Ljava/lang/String;
  .line 506
    invoke-direct { p0 }, Lapp/personal/habits/MainActivity;->renderPage()V
  .line 507
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    invoke-virtual { v2, v1, v0 }, Lapp/personal/habits/PageScroll;->scrollTo(II)V
  .line 508
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->scroll:Lapp/personal/habits/PageScroll;
    new-instance v2, Lapp/personal/habits/MainActivity$11;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/MainActivity$11;-><init>(Lapp/personal/habits/MainActivity;I)V
    invoke-virtual { v1, v2 }, Lapp/personal/habits/PageScroll;->post(Ljava/lang/Runnable;)Z
  .line 511
    return-void
  :L1
    move v0, v1
  .line 504
    goto :L0
.end method

.method retitleUndo(Ljava/lang/String;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 746
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 747
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->undoBar:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 748
    return-void
.end method

.method setListFilter(Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 322
    if-nez p1, :L0
    const-string p1, ""
  :L0
    iput-object p1, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
  .line 323
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "listFilter"
    iget-object v2, p0, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 324
    return-void
.end method

.method setTab(I)V
  .registers 5
  .prologue
  .line 248
    const/4 v0, 0
    const/4 v1, 3
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/MainActivity;->tab:I
  .line 249
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lastTab"
    iget v2, p0, Lapp/personal/habits/MainActivity;->tab:I
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 250
    return-void
.end method

.method snapshot()Lapp/personal/habits/Store$Data;
  .registers 2
  .prologue
  .line 708
    invoke-static { p0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    return-object v0
.end method

.method toast(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 677
    const/4 v0, 0
    invoke-static { p0, p1, v0 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  .line 678
    return-void
.end method

.method undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .registers 4
  .prologue
  .line 700
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->snapshot()Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 701
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  .line 702
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 703
    invoke-virtual { p0, p1, v0 }, Lapp/personal/habits/MainActivity;->offerUndo(Ljava/lang/String;Lapp/personal/habits/Store$Data;)V
  .line 704
    return-void
.end method

.method versionName()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 622
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { p0 }, Lapp/personal/habits/MainActivity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
  :L1
  .line 624
    return-object v0
  :L2
  .line 623
    move-exception v0
  .line 624
    const-string v0, ""
    goto :L1
.end method
