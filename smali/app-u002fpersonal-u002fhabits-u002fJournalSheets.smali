.class final Lapp/personal/habits/JournalSheets;
.super Ljava/lang/Object;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/JournalSheets$Sheet;,
    Lapp/personal/habits/JournalSheets$Str;
  }
.end annotation

.field final static EVENING:Ljava/lang/String; = "@evening"

.field private final static LONG:Ljava/time/format/DateTimeFormatter;

.field final static MORNING:Ljava/lang/String; = "@morning"

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 35
    const-string v0, "EEE, MMM d"
    invoke-static { v0 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/JournalSheets;->LONG:Ljava/time/format/DateTimeFormatter;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$700(Landroid/widget/EditText;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 31
    invoke-static { p0 }, Lapp/personal/habits/JournalSheets;->t(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$800(Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;)Landroid/view/View;
  .registers 5
  .prologue
  .line 31
    invoke-static { p0, p1, p2, p3 }, Lapp/personal/habits/JournalSheets;->dayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method static ask(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Lapp/personal/habits/JournalSheets$Str;)V
  .registers 10
  .prologue
    const/high16 v4, 16832
  .line 362
    new-instance v0, Landroid/widget/EditText;
    invoke-direct { v0, p0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 363
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 364
    invoke-virtual { v0, p2 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 365
    const/16 v1, 8193
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 366
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 367
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16512
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 368
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 369
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
    const-string v2, "Add"
    new-instance v3, Lapp/personal/habits/JournalSheets$1;
    invoke-direct { v3, v0, p3 }, Lapp/personal/habits/JournalSheets$1;-><init>(Landroid/widget/EditText;Lapp/personal/habits/JournalSheets$Str;)V
  .line 370
    invoke-virtual { v1, v2, v3 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Cancel"
    const/4 v2, 0
  .line 376
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 377
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L0
  .line 378
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  .line 379
    return-void
.end method

.method private static dayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;)Landroid/view/View;
  .registers 14
  .prologue
    const/4 v7, 1
    const/4 v0, -2
    const/high16 v4, 16768
    const/4 v2, 0
  .line 863
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 864
    const/high16 v1, 16784
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 865
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v3, 16704
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16736
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v6, v1, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 866
    invoke-static { p2 }, Lapp/personal/habits/JournalSheets;->when(Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v1
    const/high16 v3, 16696
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v1, v3, v4, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 867
    const v3, 1034147594
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 868
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 869
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v1, :L1
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v1 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 870
    const-string v1, "\ue007  Grateful for"
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->sub(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .line 871
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v1, v1, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L0
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "\u2022 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    goto :L0
  :L1
  .line 873
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 874
    iget v1, p3, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v1, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Slept "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v4, Lapp/personal/habits/Mind;->SLEEP_NAMES:[Ljava/lang/String;
    iget v5, p3, Lapp/personal/habits/Mind$Day;->sleep:I
    add-int/lit8 v5, v5, -1
    aget-object v4, v4, v5
    invoke-virtual { v4 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
  .line 875
    const-string v1, " \u00b7 "
    const/4 v4, 3
    new-array v4, v4, [Ljava/lang/String;
    iget-object v5, p3, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    aput-object v5, v4, v2
    iget-object v5, p3, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    aput-object v5, v4, v7
    const/4 v5, 2
    iget-object v7, p3, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    aput-object v7, v4, v5
    invoke-static { v1, v4 }, Lapp/personal/habits/JournalSheets;->join(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 876
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Ate: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
  .line 877
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Moved: "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, ", "
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    new-array v7, v2, [Ljava/lang/String;
    invoke-virtual { v1, v7 }, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [Ljava/lang/String;
    invoke-static { v5, v1 }, Lapp/personal/habits/JournalSheets;->join(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
  .line 878
    iget v1, p3, Lapp/personal/habits/Mind$Day;->outside:I
    if-lez v1, :L5
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Outside: "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v4, Lapp/personal/habits/Mind;->OUTSIDE_LABELS:[Ljava/lang/String;
    sget-object v5, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
    iget v7, p3, Lapp/personal/habits/Mind$Day;->outside:I
    invoke-static { v5, v7 }, Lapp/personal/habits/JournalSheets;->indexOf([II)I
    move-result v5
    aget-object v4, v4, v5
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L5
  .line 879
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L6
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "With your wife: "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v4, p3, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L6
  .line 880
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L7
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Learning: "
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, ", "
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    new-array v7, v2, [Ljava/lang/String;
    invoke-virtual { v1, v7 }, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [Ljava/lang/String;
    invoke-static { v5, v1 }, Lapp/personal/habits/JournalSheets;->join(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L7
  .line 881
    invoke-virtual { p3 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L8
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L8
    iget-boolean v1, p3, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v1, :L14
  :L8
  .line 882
    const-string v1, "\ue008  Wind-down"
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->sub(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .line 883
    invoke-virtual { p3 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L9
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L10
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "\ue009 "
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    goto :L9
  :L10
  .line 884
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L11
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L12
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    goto :L11
  :L12
  .line 885
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L13
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Small pleasure: "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p3, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L13
  .line 886
    iget-object v1, p3, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L14
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Laughed at: "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p3, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v6, v1 }, Lapp/personal/habits/JournalSheets;->line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  :L14
  .line 888
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 889
    const/high16 v1, 16672
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v7, v2, v1, v2, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 890
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Morning"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v1, v3, v2, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v8
  .line 891
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v3, "Evening"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v1, v3, v2, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v9
  .line 892
    new-instance v1, Lapp/personal/habits/JournalSheets$36;
    invoke-direct { v1, p1, p0, p2 }, Lapp/personal/habits/JournalSheets$36;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-static { v8, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 895
    new-instance v1, Lapp/personal/habits/JournalSheets$37;
    invoke-direct { v1, p1, p0, p2 }, Lapp/personal/habits/JournalSheets$37;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-static { v9, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 898
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    move v1, v0
    move v3, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v7, v8, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 899
    invoke-virtual { v7, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 900
    invoke-virtual { v6, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 901
    return-object v6
.end method

.method static evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .registers 23
  .prologue
  .line 462
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v14
  .line 463
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v2
    if-nez v2, :L10
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Day;
    iget-boolean v2, v2, Lapp/personal/habits/Mind$Day;->evening:Z
    if-nez v2, :L10
  :L0
    const/4 v2, 1
    move v3, v2
  :L1
  .line 464
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L11
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    move-object/from16 v0, p1
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Day;->copy()Lapp/personal/habits/Mind$Day;
    move-result-object v2
    move-object v13, v2
  :L2
  .line 465
    if-eqz v3, :L3
    move-object/from16 v0, p1
    invoke-static { v14, v13, v0 }, Lapp/personal/habits/Auto;->prefill(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Mind$Day;Ljava/time/LocalDate;)V
  :L3
  .line 466
    if-eqz v3, :L12
    invoke-virtual { v13 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v2
    move v12, v2
  :L4
  .line 467
    new-instance v15, Ljava/util/TreeMap;
    invoke-direct { v15 }, Ljava/util/TreeMap;-><init>()V
  .line 468
    const-string v2, "meds"
    new-instance v3, Ljava/util/ArrayList;
    const-string v4, "meds"
    const/4 v5, 0
    invoke-virtual { v14, v4, v5 }, Lapp/personal/habits/Store$Data;->chips(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v4
    invoke-direct { v3, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-interface { v15, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 469
    const-string v2, "moves"
    new-instance v3, Ljava/util/ArrayList;
    const-string v4, "moves"
    sget-object v5, Lapp/personal/habits/Mind;->DEFAULT_MOVES:[Ljava/lang/String;
    invoke-virtual { v14, v4, v5 }, Lapp/personal/habits/Store$Data;->chips(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v4
    invoke-direct { v3, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-interface { v15, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 470
    const-string v2, "people"
    new-instance v3, Ljava/util/ArrayList;
    const-string v4, "people"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/String;
    const/4 v6, 0
    const-string v7, "Wife"
    aput-object v7, v5, v6
    invoke-virtual { v14, v4, v5 }, Lapp/personal/habits/Store$Data;->chips(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v4
    invoke-direct { v3, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-interface { v15, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 471
    const-string v2, "learning"
    new-instance v3, Ljava/util/ArrayList;
    const-string v4, "learning"
    sget-object v5, Lapp/personal/habits/Mind;->DEFAULT_LEARNING:[Ljava/lang/String;
    invoke-virtual { v14, v4, v5 }, Lapp/personal/habits/Store$Data;->chips(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v4
    invoke-direct { v3, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-interface { v15, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 472
    iget-object v2, v14, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    sget-object v4, Lapp/personal/habits/Mind;->EVENING_OK:Lapp/personal/habits/Mind$DayTest;
    invoke-static { v2, v3, v4 }, Lapp/personal/habits/Mind;->journalStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;Lapp/personal/habits/Mind$DayTest;)I
    move-result v3
  .line 474
    new-instance v2, Lapp/personal/habits/JournalSheets$Sheet;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Evening wind-down \u00b7 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static/range { p1 .. p1 }, Lapp/personal/habits/JournalSheets;->when(Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const/4 v5, 1
    if-le v3, v5, :L13
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, " \u00b7 \ue001 "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  :L5
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "How did today go?"
    const v5, -0x1b3f0c
    move-object/from16 v0, p0
    invoke-direct { v2, v0, v3, v4, v5 }, Lapp/personal/habits/JournalSheets$Sheet;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
  .line 476
    new-instance v16, Ljava/util/ArrayList;
    invoke-direct/range { v16 .. v16 }, Ljava/util/ArrayList;-><init>()V
  .line 477
    const-string v3, "Fill in what you feel like. Everything's optional, and it saves when you close it. Tap a section to open it."
    const/high16 v4, 16720
    const v5, -0x342c18
    const/4 v6, 0
    move-object/from16 v0, p0
    invoke-static { v0, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 479
    const/high16 v4, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    const/4 v6, 0
    const/high16 v7, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 480
    iget-object v4, v2, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 481
    invoke-virtual { v2 }, Lapp/personal/habits/JournalSheets$Sheet;->progress()V
  .line 483
    iget-boolean v3, v13, Lapp/personal/habits/Mind$Day;->evening:Z
  .line 484
    const/4 v4, 1
    new-array v4, v4, [Z
    const/4 v5, 0
    const/4 v6, 0
    aput-boolean v6, v4, v5
  .line 493
    new-instance v17, Lapp/personal/habits/JournalSheets$1Opener;
    move-object/from16 v0, v17
    invoke-direct { v0, v3, v4 }, Lapp/personal/habits/JournalSheets$1Opener;-><init>(Z[Z)V
  .line 496
    const-string v3, "moon"
    const-string v4, "Last night's sleep"
    const v5, -0x1b3f0c
    new-instance v6, Lapp/personal/habits/JournalSheets$6;
    invoke-direct { v6, v13 }, Lapp/personal/habits/JournalSheets$6;-><init>(Lapp/personal/habits/Mind$Day;)V
    iget v7, v13, Lapp/personal/habits/Mind$Day;->sleep:I
    if-nez v7, :L14
    const/4 v7, 1
  :L6
  .line 498
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 496
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 499
    sget-object v4, Lapp/personal/habits/Mind;->SLEEP_NAMES:[Ljava/lang/String;
    iget v5, v13, Lapp/personal/habits/Mind$Day;->sleep:I
    add-int/lit8 v5, v5, -1
    new-instance v6, Lapp/personal/habits/JournalSheets$7;
    invoke-direct { v6, v13 }, Lapp/personal/habits/JournalSheets$7;-><init>(Lapp/personal/habits/Mind$Day;)V
    invoke-virtual { v2, v3, v4, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .line 504
    const/4 v3, 6
    new-array v10, v3, [Landroid/widget/EditText;
  .line 505
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L15
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L15
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L15
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L15
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
  .line 506
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L15
    iget v3, v13, Lapp/personal/habits/Mind$Day;->cooked:I
    if-nez v3, :L15
    iget v3, v13, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-gez v3, :L15
    iget v3, v13, Lapp/personal/habits/Mind$Day;->huel:I
    if-gez v3, :L15
    iget v3, v13, Lapp/personal/habits/Mind$Day;->vegan:I
    if-nez v3, :L15
    const/4 v3, 1
    move v7, v3
  :L7
  .line 507
    const-string v3, "tools-kitchen-2"
    const-string v4, "Food & drink"
    const v5, -0x60001a
    new-instance v6, Lapp/personal/habits/JournalSheets$8;
    invoke-direct { v6, v10, v13 }, Lapp/personal/habits/JournalSheets$8;-><init>([Landroid/widget/EditText;Lapp/personal/habits/Mind$Day;)V
  .line 512
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 507
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 513
    const/4 v4, 6
    new-array v5, v4, [Ljava/lang/String;
    const/4 v4, 0
    const-string v6, "breakfast"
    aput-object v6, v5, v4
    const/4 v4, 1
    const-string v6, "lunch"
    aput-object v6, v5, v4
    const/4 v4, 2
    const-string v6, "dinner"
    aput-object v6, v5, v4
    const/4 v4, 3
    const-string v6, "snacks"
    aput-object v6, v5, v4
    const/4 v4, 4
    const-string v6, "drinks"
    aput-object v6, v5, v4
    const/4 v4, 5
    const-string v6, "favMeal"
    aput-object v6, v5, v4
  .line 514
    const/4 v4, 6
    new-array v6, v4, [Ljava/lang/String;
    const/4 v4, 0
    const-string v7, "Breakfast"
    aput-object v7, v6, v4
    const/4 v4, 1
    const-string v7, "Lunch"
    aput-object v7, v6, v4
    const/4 v4, 2
    const-string v7, "Dinner"
    aput-object v7, v6, v4
    const/4 v4, 3
    const-string v7, "Snacks"
    aput-object v7, v6, v4
    const/4 v4, 4
    const-string v7, "Drinks"
    aput-object v7, v6, v4
    const/4 v4, 5
    const-string v7, "Meal you enjoyed most"
    aput-object v7, v6, v4
  .line 515
    const/4 v4, 6
    new-array v7, v4, [Ljava/lang/String;
    const/4 v4, 0
    const-string v8, "What did you have?"
    aput-object v8, v7, v4
    const/4 v4, 1
    const-string v8, ""
    aput-object v8, v7, v4
    const/4 v4, 2
    const-string v8, ""
    aput-object v8, v7, v4
    const/4 v4, 3
    const-string v8, ""
    aput-object v8, v7, v4
    const/4 v4, 4
    const-string v8, "Water, coffee, soda\u2026"
    aput-object v8, v7, v4
    const/4 v4, 5
    const-string v8, ""
    aput-object v8, v7, v4
  .line 516
    const/4 v4, 0
  :L8
    const/4 v8, 6
    if-ge v4, v8, :L16
  .line 517
    aget-object v8, v6, v4
    aget-object v9, v7, v4
    aget-object v11, v5, v4
    invoke-static { v13, v11 }, Lapp/personal/habits/Auto;->field(Lapp/personal/habits/Mind$Day;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v2, v3, v8, v9, v11 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v8
    aput-object v8, v10, v4
  .line 518
    const/4 v8, 5
    if-ge v4, v8, :L9
    aget-object v8, v10, v4
    aget-object v9, v5, v4
    aget-object v11, v5, v4
    invoke-static { v13, v11 }, Lapp/personal/habits/Auto;->field(Lapp/personal/habits/Mind$Day;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    const/16 v18, 6
    move-object/from16 v0, p1
    move/from16 v1, v18
    invoke-static { v14, v9, v0, v11, v1 }, Lapp/personal/habits/Auto;->suggestions(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;Ljava/lang/String;I)Ljava/util/List;
    move-result-object v9
    invoke-virtual { v2, v3, v8, v9 }, Lapp/personal/habits/JournalSheets$Sheet;->suggest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Ljava/util/List;)V
  :L9
  .line 516
    add-int/lit8 v4, v4, 1
    goto :L8
  :L10
  .line 463
    const/4 v2, 0
    move v3, v2
    goto/16 :L1
  :L11
  .line 464
    new-instance v2, Lapp/personal/habits/Mind$Day;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$Day;-><init>()V
    move-object v13, v2
    goto/16 :L2
  :L12
  .line 466
    const/4 v2, -1
    move v12, v2
    goto/16 :L4
  :L13
  .line 474
    const-string v3, ""
    goto/16 :L5
  :L14
  .line 496
    const/4 v7, 0
    goto/16 :L6
  :L15
  .line 506
    const/4 v3, 0
    move v7, v3
    goto/16 :L7
  :L16
  .line 520
    const/4 v4, 0
    aget-object v18, v10, v4
    const/4 v4, 1
    aget-object v19, v10, v4
    const/4 v4, 2
    aget-object v20, v10, v4
    const/4 v4, 3
    aget-object v8, v10, v4
    const/4 v4, 4
    aget-object v9, v10, v4
    const/4 v4, 5
    aget-object v10, v10, v4
  .line 521
    const-string v4, "Cooked at home or ate out?"
    invoke-virtual { v2, v3, v4 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 522
    sget-object v4, Lapp/personal/habits/Mind;->COOKED_NAMES:[Ljava/lang/String;
    iget v5, v13, Lapp/personal/habits/Mind$Day;->cooked:I
    add-int/lit8 v5, v5, -1
    new-instance v6, Lapp/personal/habits/JournalSheets$9;
    invoke-direct { v6, v13 }, Lapp/personal/habits/JournalSheets$9;-><init>(Lapp/personal/habits/Mind$Day;)V
    invoke-virtual { v2, v3, v4, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .line 525
    const-string v4, "Caffeine (drinks)"
    iget v5, v13, Lapp/personal/habits/Mind$Day;->caffeine:I
    const/16 v6, 12
    new-instance v7, Lapp/personal/habits/JournalSheets$10;
    invoke-direct { v7, v13 }, Lapp/personal/habits/JournalSheets$10;-><init>(Lapp/personal/habits/Mind$Day;)V
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->stepperRow(Landroid/widget/LinearLayout;Ljava/lang/String;IILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .line 528
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 529
    const/4 v4, 0
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v7, 0
    const/4 v11, 0
    invoke-virtual { v6, v4, v5, v7, v11 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 530
    const-string v4, "Last caffeine at"
    const/high16 v5, 16752
    const v7, -0xb0906
    const/4 v11, 0
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v7, v11 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
    const/high16 v5, 16256
    invoke-static { v5 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v5
    invoke-virtual { v6, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 531
    move-object/from16 v0, p0
    iget-object v7, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget v4, v13, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    if-gez v4, :L23
    const-string v4, "Set time"
  :L17
    iget v5, v13, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    if-ltz v5, :L24
    const/4 v5, 1
  :L18
    sget v11, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v7, v4, v5, v11 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v4
  .line 532
    new-instance v5, Lapp/personal/habits/JournalSheets$11;
    move-object/from16 v0, p0
    invoke-direct { v5, v13, v0, v4 }, Lapp/personal/habits/JournalSheets$11;-><init>(Lapp/personal/habits/Mind$Day;Lapp/personal/habits/MainActivity;Landroid/widget/TextView;)V
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 545
    invoke-virtual { v6, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 546
    invoke-virtual { v3, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 547
    const-string v4, "Huel shakes"
    iget v5, v13, Lapp/personal/habits/Mind$Day;->huel:I
    const/16 v6, 8
    new-instance v7, Lapp/personal/habits/JournalSheets$12;
    invoke-direct { v7, v13 }, Lapp/personal/habits/JournalSheets$12;-><init>(Lapp/personal/habits/Mind$Day;)V
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->stepperRow(Landroid/widget/LinearLayout;Ljava/lang/String;IILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .line 550
    const-string v4, "Stayed vegan?"
    invoke-virtual { v2, v3, v4 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 551
    new-instance v11, Landroid/widget/EditText;
    move-object/from16 v0, p0
    invoke-direct { v11, v0 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 552
    const/4 v4, 2
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0
    const-string v6, "Yes"
    aput-object v6, v4, v5
    const/4 v5, 1
    const-string v6, "Slipped"
    aput-object v6, v4, v5
    iget v5, v13, Lapp/personal/habits/Mind$Day;->vegan:I
    add-int/lit8 v5, v5, -1
    new-instance v6, Lapp/personal/habits/JournalSheets$13;
    invoke-direct { v6, v13, v11 }, Lapp/personal/habits/JournalSheets$13;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;)V
    invoke-virtual { v2, v3, v4, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .line 558
    const-string v4, "What happened? (no judgment)"
    invoke-virtual { v11, v4 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 559
    iget-object v4, v13, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    invoke-virtual { v11, v4 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 560
    const/16 v4, 16385
    invoke-virtual { v11, v4 }, Landroid/widget/EditText;->setInputType(I)V
  .line 561
    iget v4, v13, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v5, 2
    if-ne v4, v5, :L25
    const/4 v4, 0
  :L19
    invoke-virtual { v11, v4 }, Landroid/widget/EditText;->setVisibility(I)V
  .line 562
    const/4 v4, -1
    const/4 v5, -2
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v3, v11, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 563
    new-instance v3, Lapp/personal/habits/JournalSheets$14;
    move-object v4, v13
    move-object/from16 v5, v18
    move-object/from16 v6, v19
    move-object/from16 v7, v20
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/JournalSheets$14;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 571
    const/4 v3, 1
    new-array v8, v3, [Landroid/widget/EditText;
  .line 572
    const-string v3, "heartbeat"
    const-string v4, "Body"
    const v5, -0x4f38
    new-instance v6, Lapp/personal/habits/JournalSheets$15;
    invoke-direct { v6, v13, v8 }, Lapp/personal/habits/JournalSheets$15;-><init>(Lapp/personal/habits/Mind$Day;[Landroid/widget/EditText;)V
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
  .line 576
    invoke-virtual { v7 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v7
    if-eqz v7, :L26
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v7 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v7
    if-eqz v7, :L26
    iget v7, v13, Lapp/personal/habits/Mind$Day;->outside:I
    if-gez v7, :L26
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/String;->isEmpty()Z
    move-result v7
    if-eqz v7, :L26
    const/4 v7, 1
  :L20
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 572
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 577
    const-string v3, "Meds & supplements taken"
    invoke-virtual { v2, v5, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 578
    const-string v3, "meds"
    invoke-interface { v15, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    iget-object v4, v13, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    const-string v6, "e.g. Vitamin D"
    invoke-virtual { v2, v5, v3, v4, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
  .line 579
    const-string v3, "Movement"
    invoke-virtual { v2, v5, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 580
    const-string v3, "moves"
    invoke-interface { v15, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    iget-object v4, v13, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v6, "e.g. Climbing"
    invoke-virtual { v2, v5, v3, v4, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
  .line 581
    const-string v3, "Workout notes"
    const-string v4, "What you did, how it felt"
    iget-object v6, v13, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    invoke-virtual { v2, v5, v3, v4, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v6
  .line 582
    const/4 v3, 0
    aput-object v6, v8, v3
  .line 583
    const-string v3, "Time outside"
    invoke-virtual { v2, v5, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 584
    const/4 v4, -1
  .line 585
    const/4 v3, 0
  :L21
    sget-object v7, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
    array-length v7, v7
    if-ge v3, v7, :L27
    sget-object v7, Lapp/personal/habits/Mind;->OUTSIDE_MINS:[I
    aget v7, v7, v3
    iget v8, v13, Lapp/personal/habits/Mind$Day;->outside:I
    if-ne v7, v8, :L22
    move v4, v3
  :L22
    add-int/lit8 v3, v3, 1
    goto :L21
  :L23
  .line 531
    iget v4, v13, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v4
    goto/16 :L17
  :L24
    const/4 v5, 0
    goto/16 :L18
  :L25
  .line 561
    const/16 v4, 8
    goto/16 :L19
  :L26
  .line 576
    const/4 v7, 0
    goto :L20
  :L27
  .line 586
    sget-object v3, Lapp/personal/habits/Mind;->OUTSIDE_LABELS:[Ljava/lang/String;
    new-instance v7, Lapp/personal/habits/JournalSheets$16;
    invoke-direct { v7, v13 }, Lapp/personal/habits/JournalSheets$16;-><init>(Lapp/personal/habits/Mind$Day;)V
    invoke-virtual { v2, v5, v3, v4, v7 }, Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .line 589
    new-instance v3, Lapp/personal/habits/JournalSheets$17;
    invoke-direct { v3, v13, v6 }, Lapp/personal/habits/JournalSheets$17;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 594
    new-instance v10, Ljava/util/ArrayList;
    invoke-direct { v10 }, Ljava/util/ArrayList;-><init>()V
  .line 595
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
  .line 596
    invoke-virtual { v13 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :L32
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L32
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L32
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L32
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-eqz v3, :L32
    const/4 v3, 1
    move v7, v3
  :L28
  .line 597
    const-string v3, "sparkles"
    const-string v4, "Good things"
    const v5, -0x3c2b01
    new-instance v6, Lapp/personal/habits/JournalSheets$18;
    invoke-direct { v6, v11 }, Lapp/personal/habits/JournalSheets$18;-><init>(Ljava/util/List;)V
  .line 602
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 597
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 604
    move-object/from16 v0, p1
    invoke-virtual { v14, v0 }, Lapp/personal/habits/Store$Data;->doneOn(Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v5
  .line 605
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-nez v3, :L29
  .line 606
    const-string v3, "You checked off today"
    invoke-virtual { v2, v9, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 607
    const-string v3, " \u00b7 "
    invoke-static { v3, v5 }, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v3
    const/high16 v4, 16736
    const v6, -0x342c18
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-static { v0, v3, v4, v6, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 608
    const/4 v4, 0
    const v6, 1066611507
    invoke-virtual { v3, v4, v6 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 609
    invoke-virtual { v9, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L29
  .line 611
    const-string v3, "Today's wins, small ones count"
    invoke-virtual { v2, v9, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 612
    const/4 v3, 0
    move v4, v3
  :L30
    const/4 v3, 3
    if-ge v4, v3, :L34
  .line 613
    const/4 v6, 0
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    add-int/lit8 v7, v4, 1
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v7, "."
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge v4, v3, :L33
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
  :L31
    invoke-virtual { v2, v9, v6, v7, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v3
  .line 614
    invoke-interface { v10, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 615
    invoke-interface { v11, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 612
    add-int/lit8 v3, v4, 1
    move v4, v3
    goto :L30
  :L32
  .line 596
    const/4 v3, 0
    move v7, v3
    goto/16 :L28
  :L33
  .line 613
    const-string v3, ""
    goto :L31
  :L34
  .line 617
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-nez v3, :L39
  .line 618
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 619
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L35
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L36
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v6
    const/4 v7, 6
    if-ge v6, v7, :L35
    const-string v6, " \u00d7\\d+$"
    const-string v7, ""
    invoke-virtual { v3, v6, v7 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v4, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L35
  :L36
  .line 620
    new-instance v6, Lapp/personal/habits/Flow;
    const/high16 v3, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    move-object/from16 v0, p0
    invoke-direct { v6, v0, v3 }, Lapp/personal/habits/Flow;-><init>(Landroid/content/Context;I)V
  .line 621
    invoke-interface { v4 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v14
  :L37
    invoke-interface { v14 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L38
    invoke-interface { v14 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
  .line 622
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "+ "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/high16 v4, 16720
    const v7, -0x342c18
    const/4 v8, 0
    move-object/from16 v0, p0
    invoke-static { v0, v3, v4, v7, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v7
  .line 623
    const/high16 v3, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16544
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v8, 16672
    move-object/from16 v0, p0
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v8
    const/high16 v18, 16544
    move-object/from16 v0, p0
    move/from16 v1, v18
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v18
    move/from16 v0, v18
    invoke-virtual { v7, v3, v4, v8, v0 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 624
    const v3, 0x14ffffff
    const v4, 0x21ffffff
    const/high16 v8, 16768
    move-object/from16 v0, p0
    invoke-static { v0, v3, v4, v8 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v7, v3 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 625
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Add "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " as a win"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v7, v3 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 626
    new-instance v3, Lapp/personal/habits/JournalSheets$19;
    move-object v4, v10
    move-object/from16 v8, p0
    invoke-direct/range { v3 .. v8 }, Lapp/personal/habits/JournalSheets$19;-><init>(Ljava/util/List;Ljava/lang/String;Lapp/personal/habits/Flow;Landroid/widget/TextView;Lapp/personal/habits/MainActivity;)V
    invoke-static { v7, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 638
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    const/4 v4, -2
    const/4 v5, -2
    invoke-direct { v3, v4, v5 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v7, v3 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L37
  :L38
  .line 640
    const/4 v3, 0
    const/high16 v4, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    const/4 v7, 0
    invoke-virtual { v6, v3, v4, v5, v7 }, Lapp/personal/habits/Flow;->setPadding(IIII)V
  .line 641
    const/4 v3, -1
    const/4 v4, -2
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v9, v6, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L39
  .line 643
    const-string v3, "A small pleasure"
    const-string v4, "A song, a game moment, a cat\u2026"
    iget-object v5, v13, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-virtual { v2, v9, v3, v4, v5 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v6
  .line 644
    const-string v3, "Something that made you laugh"
    const-string v4, ""
    iget-object v5, v13, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-virtual { v2, v9, v3, v4, v5 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v7
  .line 645
    const-string v3, "A kind thing someone did or said"
    const-string v4, ""
    iget-object v5, v13, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    invoke-virtual { v2, v9, v3, v4, v5 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v8
  .line 646
    const-string v3, "A kind thing you did"
    const-string v4, ""
    iget-object v5, v13, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    invoke-virtual { v2, v9, v3, v4, v5 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v9
  .line 647
    invoke-interface { v11, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 648
    invoke-interface { v11, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 649
    invoke-interface { v11, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 650
    invoke-interface { v11, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 651
    new-instance v3, Lapp/personal/habits/JournalSheets$20;
    move-object v4, v13
    move-object v5, v10
    invoke-direct/range { v3 .. v9 }, Lapp/personal/habits/JournalSheets$20;-><init>(Lapp/personal/habits/Mind$Day;Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 661
    const/4 v3, 2
    new-array v8, v3, [Landroid/widget/EditText;
  .line 662
    const-string v3, "users"
    const-string v4, "People"
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    new-instance v6, Lapp/personal/habits/JournalSheets$21;
    invoke-direct { v6, v13, v8 }, Lapp/personal/habits/JournalSheets$21;-><init>(Lapp/personal/habits/Mind$Day;[Landroid/widget/EditText;)V
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
  .line 666
    invoke-virtual { v7 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v7
    if-eqz v7, :L44
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/String;->isEmpty()Z
    move-result v7
    if-eqz v7, :L44
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/String;->isEmpty()Z
    move-result v7
    if-eqz v7, :L44
    const/4 v7, 1
  :L40
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 662
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v4
  .line 667
    const-string v3, "Who you talked to"
    invoke-virtual { v2, v4, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 668
    const-string v3, "people"
    invoke-interface { v15, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    iget-object v5, v13, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    const-string v6, "Name"
    invoke-virtual { v2, v4, v3, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
  .line 669
    const-string v3, "A good interaction"
    const-string v5, ""
    iget-object v6, v13, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    invoke-virtual { v2, v4, v3, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v3
  .line 670
    const-string v5, "Time with your wife"
    const-string v6, "What you did together"
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v2, v4, v5, v6, v7 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v4
  .line 671
    const/4 v5, 0
    aput-object v3, v8, v5
  .line 672
    const/4 v5, 1
    aput-object v4, v8, v5
  .line 673
    new-instance v5, Lapp/personal/habits/JournalSheets$22;
    invoke-direct { v5, v13, v3, v4 }, Lapp/personal/habits/JournalSheets$22;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 678
    const/4 v3, 1
    new-array v8, v3, [Landroid/widget/EditText;
  .line 679
    const-string v3, "school"
    const-string v4, "Learning & hobbies"
    const v5, -0x60001a
    new-instance v6, Lapp/personal/habits/JournalSheets$23;
    invoke-direct { v6, v13, v8 }, Lapp/personal/habits/JournalSheets$23;-><init>(Lapp/personal/habits/Mind$Day;[Landroid/widget/EditText;)V
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
  .line 683
    invoke-virtual { v7 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v7
    if-eqz v7, :L45
    iget v7, v13, Lapp/personal/habits/Mind$Day;->learnMin:I
    if-gez v7, :L45
    iget-object v7, v13, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/String;->isEmpty()Z
    move-result v7
    if-eqz v7, :L45
    const/4 v7, 1
  :L41
    move-object/from16 v0, v17
    invoke-virtual { v0, v7 }, Lapp/personal/habits/JournalSheets$1Opener;->first(Z)Z
    move-result v7
  .line 679
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 684
    const-string v3, "learning"
    invoke-interface { v15, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    iget-object v4, v13, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    const-string v6, "e.g. Guitar"
    invoke-virtual { v2, v5, v3, v4, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
  .line 685
    const-string v3, "About how long?"
    invoke-virtual { v2, v5, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .line 686
    const/4 v3, 6
    new-array v6, v3, [I
    fill-array-data v6, :L50
  .line 687
    const/4 v4, -1
  .line 688
    const/4 v3, 0
  :L42
    array-length v7, v6
    if-ge v3, v7, :L46
    aget v7, v6, v3
    iget v9, v13, Lapp/personal/habits/Mind$Day;->learnMin:I
    if-ne v7, v9, :L43
    move v4, v3
  :L43
    add-int/lit8 v3, v3, 1
    goto :L42
  :L44
  .line 666
    const/4 v7, 0
    goto/16 :L40
  :L45
  .line 683
    const/4 v7, 0
    goto :L41
  :L46
  .line 689
    const/4 v3, 6
    new-array v3, v3, [Ljava/lang/String;
    const/4 v7, 0
    const-string v9, "None"
    aput-object v9, v3, v7
    const/4 v7, 1
    const-string v9, "15 min"
    aput-object v9, v3, v7
    const/4 v7, 2
    const-string v9, "30 min"
    aput-object v9, v3, v7
    const/4 v7, 3
    const-string v9, "45 min"
    aput-object v9, v3, v7
    const/4 v7, 4
    const-string v9, "1 hr"
    aput-object v9, v3, v7
    const/4 v7, 5
    const-string v9, "1.5 hr +"
    aput-object v9, v3, v7
    new-instance v7, Lapp/personal/habits/JournalSheets$24;
    invoke-direct { v7, v13, v6 }, Lapp/personal/habits/JournalSheets$24;-><init>(Lapp/personal/habits/Mind$Day;[I)V
    invoke-virtual { v2, v5, v3, v4, v7 }, Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .line 692
    const-string v3, "What you worked on"
    const-string v4, ""
    iget-object v6, v13, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    invoke-virtual { v2, v5, v3, v4, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v3
  .line 693
    const/4 v4, 0
    aput-object v3, v8, v4
  .line 694
    new-instance v4, Lapp/personal/habits/JournalSheets$25;
    invoke-direct { v4, v13, v3 }, Lapp/personal/habits/JournalSheets$25;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 699
    iget-object v3, v13, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L47
  .line 700
    const/4 v3, 1
    new-array v8, v3, [Landroid/widget/EditText;
  .line 701
    const-string v3, "note"
    const-string v4, "Notes"
    const v5, -0x342c18
    new-instance v6, Lapp/personal/habits/JournalSheets$26;
    invoke-direct { v6, v8 }, Lapp/personal/habits/JournalSheets$26;-><init>([Landroid/widget/EditText;)V
    const/4 v7, 0
    invoke-virtual/range { v2 .. v7 }, Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 704
    const/4 v4, 0
    const-string v5, ""
    iget-object v6, v13, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    invoke-virtual { v2, v3, v4, v5, v6 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v3
  .line 705
    const/4 v4, 0
    aput-object v3, v8, v4
  .line 706
    new-instance v4, Lapp/personal/habits/JournalSheets$27;
    invoke-direct { v4, v13, v3 }, Lapp/personal/habits/JournalSheets$27;-><init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;)V
    move-object/from16 v0, v16
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L47
  .line 712
    const/4 v3, 1
    new-array v11, v3, [Z
    const/4 v3, 0
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v5, "windSync"
    const/4 v6, 1
    invoke-interface { v4, v5, v6 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    aput-boolean v4, v11, v3
  .line 713
    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 714
    const/high16 v4, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16736
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 715
    move-object/from16 v0, p0
    iget-object v4, v0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v5, ""
    const/4 v6, 0
    aget-boolean v6, v11, v6
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    move-object/from16 v0, p0
    invoke-static { v0, v4, v5, v6, v7 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v4
  .line 716
    new-instance v5, Lapp/personal/habits/JournalSheets$28;
    move-object/from16 v0, p0
    invoke-direct { v5, v4, v11, v0 }, Lapp/personal/habits/JournalSheets$28;-><init>(Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;)V
  .line 722
    invoke-interface { v5 }, Ljava/lang/Runnable;->run()V
  .line 723
    new-instance v6, Lapp/personal/habits/JournalSheets$29;
    move-object/from16 v0, p0
    invoke-direct { v6, v11, v0, v5 }, Lapp/personal/habits/JournalSheets$29;-><init>([ZLapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
    invoke-static { v4, v6 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 730
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 731
    iget-object v4, v2, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 732
    const-string v3, "Huel, staying vegan, meds and movement you log here also tick the habit with the same name."
    const/high16 v4, 16704
    const v5, -0x342c18
    const/4 v6, 0
    move-object/from16 v0, p0
    invoke-static { v0, v3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 734
    const/high16 v4, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16576
    move-object/from16 v0, p0
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16512
    move-object/from16 v0, p0
    invoke-static { v0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 735
    iget-object v4, v2, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v4, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 737
    iget-object v4, v2, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    iget-boolean v3, v13, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v3, :L49
    const-string v3, "Save"
  :L48
    invoke-virtual { v4, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 738
    const/4 v3, 1
    new-array v5, v3, [Z
    const/4 v3, 0
    const/4 v4, 0
    aput-boolean v4, v5, v3
  .line 739
    iget-object v3, v2, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    new-instance v4, Lapp/personal/habits/JournalSheets$30;
    invoke-direct { v4, v5, v2 }, Lapp/personal/habits/JournalSheets$30;-><init>([ZLapp/personal/habits/JournalSheets$Sheet;)V
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 746
    iget-object v14, v2, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    new-instance v3, Lapp/personal/habits/JournalSheets$31;
    move-object/from16 v4, v16
    move-object v6, v13
    move v7, v12
    move-object/from16 v8, p0
    move-object/from16 v9, p1
    move-object v10, v15
    invoke-direct/range { v3 .. v11 }, Lapp/personal/habits/JournalSheets$31;-><init>(Ljava/util/List;[ZLapp/personal/habits/Mind$Day;ILapp/personal/habits/MainActivity;Ljava/time/LocalDate;Ljava/util/Map;[Z)V
    invoke-static { v14, v3 }, Lapp/personal/habits/Care;->keep(Landroid/app/Dialog;Landroid/content/DialogInterface$OnDismissListener;)V
  .line 765
    invoke-virtual { v2 }, Lapp/personal/habits/JournalSheets$Sheet;->show()V
  .line 766
    return-void
  :L49
  .line 737
    const-string v3, "Done for today"
    goto :L48
  .line 686
  :L50
  .array-data 4
    0t 0t 0t 0t
    15t 0t 0t 0t
    30t 0t 0t 0t
    45t 0t 0t 0t
    60t 0t 0t 0t
    90t 0t 0t 0t
  .end array-data
.end method

.method static history(Lapp/personal/habits/MainActivity;)V
  .registers 14
  .prologue
  .line 775
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v7
  .line 776
    new-instance v8, Lapp/personal/habits/JournalSheets$Sheet;
    const-string v0, "Journal"
    const-string v1, "Looking back"
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-direct { v8, p0, v0, v1, v2 }, Lapp/personal/habits/JournalSheets$Sheet;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
  .line 777
    iget-object v0, v8, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    const-string v1, "Close"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 778
    iget-object v0, v8, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    new-instance v1, Lapp/personal/habits/JournalSheets$32;
    invoke-direct { v1, v8 }, Lapp/personal/habits/JournalSheets$32;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 783
    const-string v0, "bell"
    const-string v1, "Reminders"
    const-string v2, "A nudge if you haven't written yet."
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v8, v0, v1, v2, v3 }, Lapp/personal/habits/JournalSheets$Sheet;->section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 784
    const/4 v0, 2
    new-array v10, v0, [I
    const/4 v0, 0
    iget v1, v7, Lapp/personal/habits/Store$Data;->morningAt:I
    aput v1, v10, v0
    const/4 v0, 1
    iget v1, v7, Lapp/personal/habits/Store$Data;->eveningAt:I
    aput v1, v10, v0
  .line 785
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v11
  .line 786
    const/4 v0, 0
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 0
    invoke-virtual { v11, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 787
    const/4 v0, 0
    move v6, v0
  :L0
    const/4 v0, 2
    if-ge v6, v0, :L3
  .line 789
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v2, ""
    aget v0, v10, v6
    if-ltz v0, :L2
    const/4 v0, 1
  :L1
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v1, v2, v0, v3 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v12
  .line 790
    new-instance v0, Lapp/personal/habits/JournalSheets$33;
    invoke-direct { v0, v12, v6, v10, p0 }, Lapp/personal/habits/JournalSheets$33;-><init>(Landroid/widget/TextView;I[ILapp/personal/habits/MainActivity;)V
  .line 796
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 797
    new-instance v1, Lapp/personal/habits/JournalSheets$34;
    invoke-direct { v1, v10, v6, p0, v0 }, Lapp/personal/habits/JournalSheets$34;-><init>([IILapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
    invoke-static { v12, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 820
    const/4 v0, -2
    const/4 v1, -2
    const/4 v2, 0
    const/4 v3, 0
    const/high16 v4, 16640
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v5, 0
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v11, v12, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 787
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L0
  :L2
  .line 789
    const/4 v0, 0
    goto :L1
  :L3
  .line 822
    invoke-static { v9, v11 }, Lapp/personal/habits/JournalSheets;->hscroll(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
  .line 824
    iget-object v0, v7, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
  .line 825
    const-string v0, "Nothing yet. Your morning gratitude and evening wind-downs will collect here."
    const/high16 v1, 16736
    const v2, -0x342c18
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 826
    const/high16 v1, 16512
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16768
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 827
    iget-object v1, v8, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L4
  .line 852
    invoke-virtual { v8 }, Lapp/personal/habits/JournalSheets$Sheet;->show()V
  .line 853
    return-void
  :L5
  .line 829
    new-instance v1, Ljava/util/ArrayList;
    iget-object v0, v7, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 830
    iget-object v6, v7, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
  .line 831
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 832
    iget-object v0, v8, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 833
    const/4 v0, 1
    new-array v2, v0, [I
    const/4 v0, 0
    const/4 v4, 0
    aput v4, v2, v0
  .line 834
    iget-object v0, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v4, "Show more"
    const/4 v5, 0
    sget v7, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v0, v4, v5, v7 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v7
  .line 835
    new-instance v0, Lapp/personal/habits/JournalSheets$35;
    move-object v4, p0
    move-object v5, v8
    invoke-direct/range { v0 .. v7 }, Lapp/personal/habits/JournalSheets$35;-><init>(Ljava/util/List;[ILandroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/util/TreeMap;Landroid/widget/TextView;)V
  .line 844
    invoke-static { v7, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 845
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 846
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 847
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 848
    const/4 v1, 0
    const/high16 v2, 16704
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 849
    invoke-virtual { v0, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 850
    iget-object v1, v8, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L4
.end method

.method private static hscroll(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
  .registers 4
  .prologue
  .line 856
    new-instance v0, Lapp/personal/habits/U$ChipRow;
    invoke-virtual { p0 }, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lapp/personal/habits/U$ChipRow;-><init>(Landroid/content/Context;)V
  .line 857
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V
  .line 858
    invoke-virtual { v0, p1 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V
  .line 859
    invoke-virtual { p0, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 860
    return-void
.end method

.method private static indexOf([II)I
  .registers 5
  .prologue
    const/4 v1, 0
  .line 905
    move v0, v1
  :L0
    array-length v2, p0
    if-ge v0, v2, :L3
    aget v2, p0, v0
    if-ne v2, p1, :L2
  :L1
  .line 906
    return v0
  :L2
  .line 905
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    move v0, v1
  .line 906
    goto :L1
.end method

.method private static varargs join(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .prologue
  .line 923
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 924
    array-length v2, p1
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L4
    aget-object v3, p1, v0
  .line 925
    if-eqz v3, :L1
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L2
  :L1
  .line 924
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 926
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L3
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
  .line 927
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L1
  :L4
  .line 929
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static line(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 916
    const/high16 v0, 16744
    const v1, -0xb0906
    invoke-static { p0, p2, v0, v1, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 917
    const/4 v1, 0
    const v2, 1066192077
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 918
    const/high16 v1, 16384
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v3, v1, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 919
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 920
    return-void
.end method

.method static morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .registers 16
  .prologue
    const/4 v13, 0
    const v12, -0x342c18
    const/4 v11, 1
    const/4 v7, 0
  .line 391
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 392
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Day;->copy()Lapp/personal/habits/Mind$Day;
    move-result-object v4
  :L0
  .line 393
    iget-object v8, v4, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
  .line 394
    new-array v3, v11, [I
    aput v7, v3, v7
  .line 395
    new-array v2, v11, [Ljava/lang/String;
    if-eqz v8, :L6
    iget-object v0, v8, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L6
    iget-object v0, v8, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  :L1
    aput-object v0, v2, v7
  .line 396
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    sget-object v5, Lapp/personal/habits/Mind;->MORNING_OK:Lapp/personal/habits/Mind$DayTest;
    invoke-static { v0, v1, v5 }, Lapp/personal/habits/Mind;->journalStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;Lapp/personal/habits/Mind$DayTest;)I
    move-result v0
  .line 397
    new-instance v9, Lapp/personal/habits/JournalSheets$Sheet;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Morning gratitude \u00b7 "
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { p1 }, Lapp/personal/habits/JournalSheets;->when(Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    if-le v0, v11, :L7
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, " \u00b7 \ue001 "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Three good things"
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-direct { v9, p0, v0, v1, v5 }, Lapp/personal/habits/JournalSheets$Sheet;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
  .line 400
    const-string v0, "sun"
    const-string v1, "Today's prompt"
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v9, v0, v1, v13, v5 }, Lapp/personal/habits/JournalSheets$Sheet;->section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 401
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 402
    aget-object v1, v2, v7
    const/high16 v6, 16792
    const v10, -0xb0906
    invoke-static { p0, v1, v6, v10, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 403
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v6
    invoke-virtual { v1, v6 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 404
    const/4 v6, 0
    const v10, 1066192077
    invoke-virtual { v1, v6, v10 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 405
    const/high16 v6, 16640
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v10, 16576
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v10
    invoke-virtual { v1, v7, v6, v10, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 406
    const/high16 v6, 16256
    invoke-static { v6 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v6
    invoke-virtual { v0, v1, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 407
    const-string v6, "arrows-shuffle"
    const/16 v10, 38
    invoke-static { p0, v6, v12, v10, v7 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v6
  .line 408
    const-string v10, "Different prompt"
    invoke-virtual { v6, v10 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 409
    new-instance v10, Lapp/personal/habits/JournalSheets$2;
    invoke-direct { v10, v3, v2, p1, v1 }, Lapp/personal/habits/JournalSheets$2;-><init>([I[Ljava/lang/String;Ljava/time/LocalDate;Landroid/widget/TextView;)V
    invoke-static { v6, v10 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 416
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 417
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 418
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    move v1, v7
  :L3
  .line 419
    const/4 v0, 3
    if-ge v1, v0, :L9
  .line 420
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    add-int/lit8 v6, v1, 1
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "."
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    if-eqz v8, :L8
    iget-object v0, v8, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L8
    iget-object v0, v8, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  :L4
    invoke-virtual { v9, v5, v13, v6, v0 }, Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v0
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 419
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L3
  :L5
  .line 392
    new-instance v4, Lapp/personal/habits/Mind$Day;
    invoke-direct { v4 }, Lapp/personal/habits/Mind$Day;-><init>()V
    goto/16 :L0
  :L6
  .line 395
    sget-object v0, Lapp/personal/habits/Mind;->GRATITUDE:Lapp/personal/habits/Mind$Pack;
    const-string v5, "morning"
    invoke-static { v0, v5, p1, v7 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L1
  :L7
  .line 397
    const-string v0, ""
    goto/16 :L2
  :L8
  .line 420
    const-string v0, ""
    goto :L4
  :L9
  .line 421
    const-string v0, "A few words each is plenty. Specific beats big."
    const/high16 v1, 16712
    invoke-static { p0, v0, v1, v12, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 422
    const/high16 v1, 16672
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v7, v1, v7, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 423
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 425
    new-array v1, v11, [Z
    aput-boolean v7, v1, v7
  .line 426
    new-instance v0, Lapp/personal/habits/JournalSheets$3;
    move-object v5, p0
    move-object v6, p1
    invoke-direct/range { v0 .. v6 }, Lapp/personal/habits/JournalSheets$3;-><init>([Z[Ljava/lang/String;Ljava/util/List;Lapp/personal/habits/Mind$Day;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .line 438
    iget-object v1, v9, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    new-instance v2, Lapp/personal/habits/JournalSheets$4;
    invoke-direct { v2, v9 }, Lapp/personal/habits/JournalSheets$4;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 444
    iget-object v1, v9, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    new-instance v2, Lapp/personal/habits/JournalSheets$5;
    invoke-direct { v2, v0, p0, p1 }, Lapp/personal/habits/JournalSheets$5;-><init>(Ljava/lang/Runnable;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    invoke-static { v1, v0, v2 }, Lapp/personal/habits/Care;->keep(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/content/DialogInterface$OnDismissListener;)V
  .line 451
    invoke-virtual { v9 }, Lapp/personal/habits/JournalSheets$Sheet;->show()V
  .line 452
    if-eqz v8, :L10
    invoke-virtual { v8 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v0
    if-eqz v0, :L11
  :L10
  .line 453
    invoke-interface { v3, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->requestFocus()Z
  .line 454
    iget-object v0, v9, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L11
    iget-object v0, v9, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 20
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setSoftInputMode(I)V
  :L11
  .line 457
    return-void
.end method

.method private static row(Lapp/personal/habits/MainActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;
  .registers 15
  .prologue
    const/4 v7, 1
    const/high16 v6, 16928
    const/4 v5, 0
    const/high16 v4, 16672
  .line 995
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 996
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v1, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 997
    if-eqz p5, :L0
    const-string p1, "check"
  :L0
    if-eqz p5, :L4
    const v0, -0xf9f5ec
  :L1
    const/16 v2, 20
    invoke-static { p0, p1, v0, v2 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v2
  .line 998
    const/high16 v0, 16656
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 999
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 1000
    if-eqz p5, :L5
    invoke-static { p2 }, Lapp/personal/habits/U;->oval(I)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
  :L2
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 1001
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1002
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 1003
    const/high16 v0, 16704
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v2, v0, v5, v5, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 1004
    const/high16 v0, 16760
    const v3, -0xb0906
    invoke-static { p0, p3, v0, v3, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 1005
    const/high16 v3, 16712
    if-eqz p5, :L6
    invoke-static { p2 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L3
    invoke-static { p0, p4, v3, v0, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 1006
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->fit(Landroid/widget/TextView;)V
  .line 1007
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 1008
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 1009
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 1010
    const-string v0, "chevron-right"
    const v2, 0x66f4f6fa
    const/16 v3, 18
    invoke-static { p0, v0, v2, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 1011
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ". "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p4 }, Lapp/personal/habits/Glyph;->plain(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 1012
    invoke-static { v1, p6 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 1013
    return-object v1
  :L4
  .line 997
    invoke-static { p2 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
    goto/16 :L1
  :L5
  .line 1000
    const/16 v0, 28
    invoke-static { p2, v0 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v0
    const/16 v3, 102
    invoke-static { p2, v3 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v3
    const/high16 v4, 16880
    invoke-static { p0, v0, v3, v4 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto/16 :L2
  :L6
  .line 1005
    const v0, -0x342c18
    goto :L3
.end method

.method private static sub(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 910
    const/high16 v0, 16712
    const v1, -0x342c18
    const/4 v2, 1
    invoke-static { p0, p2, v0, v1, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 911
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16384
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v3, v1, v3, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 912
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 913
    return-void
.end method

.method private static t(Landroid/widget/EditText;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 769
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static todayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
  .registers 16
  .prologue
  .line 940
    iget-object v0, p1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, p2 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    move-object v7, v0
    check-cast v7, Lapp/personal/habits/Mind$Day;
  .line 941
    if-eqz v7, :L7
    invoke-virtual { v7 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v0
    if-eqz v0, :L7
    const/4 v5, 1
  :L0
  .line 942
    if-eqz v7, :L8
    iget-boolean v0, v7, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v0, :L8
    const/4 v0, 1
    move v8, v0
  :L1
  .line 943
    invoke-static { }, Lapp/personal/habits/Clock;->evening()Z
    move-result v2
  .line 944
    if-nez p3, :L2
    if-nez v5, :L9
    if-nez v2, :L9
  :L2
    const/4 v0, 1
    move v1, v0
  :L3
  .line 945
    if-nez p3, :L4
    if-nez v8, :L10
    if-eqz v2, :L10
  :L4
    const/4 v0, 1
    move v10, v0
  :L5
  .line 946
    if-nez p3, :L16
    if-nez v1, :L16
    if-nez v10, :L16
  .line 947
    if-nez v5, :L11
    if-nez v8, :L11
    const/4 v0, 0
  :L6
  .line 991
    return-object v0
  :L7
  .line 941
    const/4 v5, 0
    goto :L0
  :L8
  .line 942
    const/4 v0, 0
    move v8, v0
    goto :L1
  :L9
  .line 944
    const/4 v0, 0
    move v1, v0
    goto :L3
  :L10
  .line 945
    const/4 v0, 0
    move v10, v0
    goto :L5
  :L11
  .line 949
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 950
    if-eqz v5, :L12
    const-string v0, "\ue007"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " Gratitude done"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L12
  .line 951
    if-eqz v8, :L14
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L15
    const-string v0, "   \u00b7   "
  :L13
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "\ue008"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " Wind-down done"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L14
  .line 952
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/high16 v1, 16720
    const v2, -0x342c18
    const/4 v3, 1
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 953
    const/high16 v1, 16736
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16672
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16736
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16672
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 954
    const/high16 v1, 16784
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 955
    new-instance v1, Lapp/personal/habits/JournalSheets$38;
    invoke-direct { v1, p0 }, Lapp/personal/habits/JournalSheets$38;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
    goto :L6
  :L15
  .line 951
    const-string v0, ""
    goto :L13
  :L16
  .line 960
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 961
    invoke-static { p0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 962
    const/high16 v0, 16576
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v2, 16576
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16576
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16576
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v9, v0, v2, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 963
    if-eqz v1, :L21
  .line 964
    if-eqz v7, :L17
    iget-object v0, v7, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-nez v0, :L27
  :L17
    const/4 v0, 0
  :L18
  .line 965
    iget-object v1, p1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    sget-object v2, Lapp/personal/habits/Mind;->MORNING_OK:Lapp/personal/habits/Mind$DayTest;
    invoke-static { v1, p2, v2 }, Lapp/personal/habits/Mind;->journalStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;Lapp/personal/habits/Mind$DayTest;)I
    move-result v4
  .line 966
    const-string v1, "sun"
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const-string v3, "Morning gratitude"
  .line 967
    if-eqz v5, :L29
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Done"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const/4 v0, 1
    if-le v4, v0, :L28
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, " \u00b7 \ue001 "
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L19
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L20
  .line 968
    new-instance v6, Lapp/personal/habits/JournalSheets$39;
    invoke-direct { v6, p0, p2 }, Lapp/personal/habits/JournalSheets$39;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    move-object v0, p0
  .line 966
    invoke-static/range { v0 .. v6 }, Lapp/personal/habits/JournalSheets;->row(Lapp/personal/habits/MainActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L21
  .line 973
    if-eqz v10, :L25
  .line 974
    if-nez v7, :L33
    const/4 v0, 0
  :L22
  .line 975
    iget-object v1, p1, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    sget-object v2, Lapp/personal/habits/Mind;->EVENING_OK:Lapp/personal/habits/Mind$DayTest;
    invoke-static { v1, p2, v2 }, Lapp/personal/habits/Mind;->journalStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;Lapp/personal/habits/Mind$DayTest;)I
    move-result v4
  .line 976
    const-string v1, "moon"
    const v2, -0x1b3f0c
    const-string v3, "Evening wind-down"
  .line 977
    if-eqz v8, :L35
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Done"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const/4 v0, 1
    if-le v4, v0, :L34
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, " \u00b7 \ue001 "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L23
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L24
  .line 978
    new-instance v6, Lapp/personal/habits/JournalSheets$40;
    invoke-direct { v6, p0, p2 }, Lapp/personal/habits/JournalSheets$40;-><init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
    move-object v0, p0
    move v5, v8
  .line 976
    invoke-static/range { v0 .. v6 }, Lapp/personal/habits/JournalSheets;->row(Lapp/personal/habits/MainActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L25
  .line 983
    if-eqz p3, :L26
  .line 984
    const-string v0, "History & reminders  \u203a"
    const/high16 v1, 16712
    const v2, -0x342c18
    const/4 v3, 1
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 985
    const/high16 v1, 16704
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16576
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 16704
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16640
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 986
    new-instance v1, Lapp/personal/habits/JournalSheets$41;
    invoke-direct { v1, p0 }, Lapp/personal/habits/JournalSheets$41;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 989
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L26
    move-object v0, v9
  .line 991
    goto/16 :L6
  :L27
  .line 964
    iget-object v0, v7, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v0
    goto/16 :L18
  :L28
  .line 967
    const-string v0, ""
    goto/16 :L19
  :L29
    if-lez v0, :L30
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " of 3"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L20
  :L30
  .line 968
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "3 good things"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    if-lez v4, :L32
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, " \u00b7 \ue001 "
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L31
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L20
  :L32
    const-string v0, ""
    goto :L31
  :L33
  .line 974
    invoke-virtual { v7 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v0
    goto/16 :L22
  :L34
  .line 977
    const-string v0, ""
    goto/16 :L23
  :L35
    if-lez v0, :L36
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Started \u00b7 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " filled in"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L24
  :L36
  .line 978
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Food, body, good things, people"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    if-lez v4, :L38
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, " \u00b7 \ue001 "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L37
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L24
  :L38
    const-string v0, ""
    goto :L37
.end method

.method private static when(Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 5
  .prologue
  .line 382
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
  .line 383
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    const-string v0, "Today"
  :L0
  .line 385
    return-object v0
  :L1
  .line 384
    const-wide/16 v2, 1
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "Yesterday"
    goto :L0
  :L2
  .line 385
    sget-object v0, Lapp/personal/habits/JournalSheets;->LONG:Ljava/time/format/DateTimeFormatter;
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method
