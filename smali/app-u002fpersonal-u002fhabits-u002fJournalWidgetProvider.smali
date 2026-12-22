.class public Lapp/personal/habits/JournalWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "JournalWidgetProvider.java"

.field final static ACTION_MOOD:Ljava/lang/String; = "app.personal.habits.W_MOOD"

.field final static EXTRA_SCORE:Ljava/lang/String; = "score"

.field private final static FACES:[I

.field private final static ON:[I

.method static constructor <clinit>()V
  .registers 2
  .prologue
    const/4 v1, 5
  .line 15
    new-array v0, v1, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
  .line 16
    new-array v0, v1, [I
    fill-array-data v0, :L1
    sput-object v0, Lapp/personal/habits/JournalWidgetProvider;->ON:[I
    return-void
  .line 15
  .line 16
  :L0
  .array-data 4
    9t 0t 3t 127t
    10t 0t 3t 127t
    11t 0t 3t 127t
    12t 0t 3t 127t
    13t 0t 3t 127t
  .end array-data
  :L1
  .array-data 4
    73t 20t 2t 127t
    74t 20t 2t 127t
    75t 20t 2t 127t
    76t 20t 2t 127t
    77t 20t 2t 127t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 12
    invoke-direct { p0 }, Landroid/appwidget/AppWidgetProvider;-><init>()V
    return-void
.end method

.method static build(Landroid/content/Context;)Landroid/widget/RemoteViews;
  .registers 15

    invoke-static/range { p0 .. p0 }, Lapp/personal/habits/Dusk;->widgetJournal(Landroid/content/Context;)V
  .prologue
    const v5, -0xb0906
    const v13, 2130903061
    const v12, 2130903047
    const/4 v2, 1
    const/4 v3, 0
  .line 40
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 41
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v7
  .line 42
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v8
  .line 43
    new-instance v9, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const v1, 2130968587
    invoke-direct { v9, v0, v1 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v9 .. v9 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 44
    iget-object v0, v7, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, v8 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
  .line 45
    const v4, 2130903067
    if-nez v0, :L6
    const-string v1, "HOW ARE YOU FEELING?"
  :L0
    invoke-static { v9, v4, v1 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 46
    const v1, 2130903067
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v9, v1, v4 }, Lapp/personal/habits/WidgetWords;->color(Landroid/widget/RemoteViews;II)V
  .line 47
    const v1, 2130903055
    const-string v4, "setColorFilter"
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v9, v1, v4, v6 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 48
    iget-object v1, v7, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-static { v1, v8 }, Lapp/personal/habits/Mind;->moodStreak(Ljava/util/TreeMap;Ljava/time/LocalDate;)I
    move-result v1
  .line 49
    const v4, 2130903045
    if-le v1, v2, :L7
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v6, " days"
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L1
    invoke-static { v9, v4, v1 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
    move v6, v3
  :L2
  .line 50
    const/4 v1, 5
    if-ge v6, v1, :L11
  .line 51
    if-eqz v0, :L8
    iget v1, v0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v4, v6, 1
    if-ne v1, v4, :L8
    move v1, v2
  :L3
  .line 52
    sget-object v4, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
    aget v4, v4, v6
    sget-object v10, Lapp/personal/habits/Mind;->MOOD_ICONS:[Ljava/lang/String;
    aget-object v10, v10, v6
    invoke-static { p0, v10 }, Lapp/personal/habits/Ico;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v10
    invoke-virtual { v9, v4, v10 }, Landroid/widget/RemoteViews;->setImageViewResource(II)V
  .line 53
    sget-object v4, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
    aget v10, v4, v6
    const-string v11, "setColorFilter"
    if-eqz v1, :L9
    const v4, -0xf9f5ec
  :L4
    invoke-virtual { v9, v10, v11, v4 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 54
    sget-object v4, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
    aget v4, v4, v6
    const-string v10, "setBackgroundResource"
    if-eqz v1, :L10
    sget-object v1, Lapp/personal/habits/JournalWidgetProvider;->ON:[I
    aget v1, v1, v6
  :L5
    invoke-virtual { v9, v4, v10, v1 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 55
    sget-object v1, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
    aget v1, v1, v6
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "Feeling "
    invoke-virtual { v4, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v10, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    aget-object v10, v10, v6
    invoke-virtual { v10 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v4, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v9, v1, v4 }, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V
  .line 56
    new-instance v1, Landroid/content/Intent;
    const-class v4, Lapp/personal/habits/JournalWidgetProvider;
    invoke-direct { v1, p0, v4 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v4, "app.personal.habits.W_MOOD"
    invoke-virtual { v1, v4 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    const-string v4, "score"
    add-int/lit8 v10, v6, 1
    invoke-virtual { v1, v4, v10 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v1
  .line 57
    sget-object v4, Lapp/personal/habits/JournalWidgetProvider;->FACES:[I
    aget v4, v4, v6
    add-int/lit16 v10, v6, 7200
    const/high16 v11, 3072
    invoke-static { p0, v10, v1, v11 }, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v1
    invoke-virtual { v9, v4, v1 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 50
    add-int/lit8 v1, v6, 1
    move v6, v1
    goto/16 :L2
  :L6
  .line 45
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "FEELING "
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v6, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget v10, v0, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v10, v10, -1
    aget-object v6, v6, v10
    invoke-virtual { v6 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L0
  :L7
  .line 49
    const-string v1, ""
    goto/16 :L1
  :L8
    move v1, v3
  .line 51
    goto/16 :L3
  :L9
  .line 53
    sget-object v4, Lapp/personal/habits/Mind;->MOOD_COLORS:[I
    aget v4, v4, v6
    goto/16 :L4
  :L10
  .line 54
    const v1, 2130842695
    goto :L5
  :L11
  .line 60
    iget-object v0, v7, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0, v8 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 61
    if-eqz v0, :L18
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Day;->morningDone()Z
    move-result v1
    if-eqz v1, :L18
    move v1, v2
  :L12
    if-eqz v0, :L19
    iget-boolean v0, v0, Lapp/personal/habits/Mind$Day;->evening:Z
    if-eqz v0, :L19
  :L13
  .line 62
    if-eqz v1, :L20
    const-string v0, "Gratitude \u2713"
  :L14
    invoke-static { v9, v13, v0 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 63
    if-eqz v2, :L21
    const-string v0, "Wind-down \u2713"
  :L15
    invoke-static { v9, v12, v0 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 64
    if-eqz v1, :L22
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
  :L16
    invoke-static { v9, v13, v0 }, Lapp/personal/habits/WidgetWords;->color(Landroid/widget/RemoteViews;II)V
  .line 65
    if-eqz v2, :L17
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
  :L17
    invoke-static { v9, v12, v5 }, Lapp/personal/habits/WidgetWords;->color(Landroid/widget/RemoteViews;II)V
  .line 66
    const-string v0, "@morning"
    const/16 v1, 7210
    invoke-static { p0, v0, v1 }, Lapp/personal/habits/JournalWidgetProvider;->open(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    move-result-object v0
    invoke-virtual { v9, v13, v0 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 67
    const-string v0, "@evening"
    const/16 v1, 7211
    invoke-static { p0, v0, v1 }, Lapp/personal/habits/JournalWidgetProvider;->open(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    move-result-object v0
    invoke-virtual { v9, v12, v0 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 68
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "tab"
    const/4 v2, 3
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 5120
  .line 69
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 70
    const v1, 2130903058
    const/16 v2, 7212
    const/high16 v3, 3072
    invoke-static { p0, v2, v0, v3 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    invoke-virtual { v9, v1, v0 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 72
    return-object v9
  :L18
    move v1, v3
  .line 61
    goto :L12
  :L19
    move v2, v3
    goto :L13
  :L20
  .line 62
    const-string v0, "Morning"
    goto :L14
  :L21
  .line 63
    const-string v0, "Evening"
    goto :L15
  :L22
    move v0, v5
  .line 64
    goto :L16
.end method

.method private static open(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
  .registers 5
  .prologue
  .line 76
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "journal"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 5120
  .line 77
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 78
    const/high16 v1, 3072
    invoke-static { p0, p2, v0, v1 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 6
  .prologue
  .line 26
    invoke-super { p0, p1, p2 }, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .line 27
    const-string v0, "app.personal.habits.W_MOOD"
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 37
    return-void
  :L1
  .line 28
    const-string v0, "score"
    const/4 v1, 0
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
  .line 29
    const/4 v0, 1
    if-lt v1, v0, :L0
    const/4 v0, 5
    if-gt v1, v0, :L0
  .line 30
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
  .line 31
    invoke-static { p1 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0, v2 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Mood;
  .line 32
    if-nez v0, :L3
    new-instance v0, Lapp/personal/habits/Mind$Mood;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Mood;-><init>()V
  :L2
  .line 33
    iput v1, v0, Lapp/personal/habits/Mind$Mood;->score:I
  .line 34
    invoke-static { p1, v2, v0 }, Lapp/personal/habits/Actions;->setMood(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Mood;)V
  .line 35
    invoke-static { p1 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 36
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
    goto :L0
  :L3
  .line 32
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Mood;->copy()Lapp/personal/habits/Mind$Mood;
    move-result-object v0
    goto :L2
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
  .registers 8
  .prologue
  .line 21
    array-length v1, p3
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
    aget v2, p3, v0
    invoke-static { p1 }, Lapp/personal/habits/JournalWidgetProvider;->build(Landroid/content/Context;)Landroid/widget/RemoteViews;
    move-result-object v3
    invoke-virtual { p2, v2, v3 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 22
    return-void
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .registers 5

    invoke-static { p1 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V

    return-void
.end method
