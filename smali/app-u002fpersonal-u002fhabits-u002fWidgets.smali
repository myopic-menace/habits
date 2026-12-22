.class final Lapp/personal/habits/Widgets;
.super Ljava/lang/Object;
.source "Widgets.java"

.field final static ACTION_DONE_TODO:Ljava/lang/String; = "app.personal.habits.W_DONE_TODO"

.field final static ACTION_TAP_HABIT:Ljava/lang/String; = "app.personal.habits.W_TAP_HABIT"

.field final static ACTION_TODAY:Ljava/lang/String; = "app.personal.habits.W_TODAY"

.field final static EXTRA_ID:Ljava/lang/String; = "item_id"

.field final static EXTRA_KIND:Ljava/lang/String; = "kind"

.field final static MODE_FULL:Ljava/lang/String; = "full"

.field final static MODE_MINI:Ljava/lang/String; = "mini"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static adapter(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/Class;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Landroid/widget/RemoteViews;",
      "Ljava/lang/Class",
      "<*>;I",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 8
  .prologue
    const v2, 2130903060
  .line 91
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0, p0, p2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "appWidgetId"
  .line 92
    invoke-virtual { v0, v1, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "mode"
  .line 93
    invoke-virtual { v0, v1, p4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 94
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->toUri(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
  .line 95
    invoke-virtual { p1, v2, v0 }, Landroid/widget/RemoteViews;->setRemoteAdapter(ILandroid/content/Intent;)V
  .line 96
    const v0, 2130903046
    invoke-virtual { p1, v2, v0 }, Landroid/widget/RemoteViews;->setEmptyView(II)V
  .line 97
    return-void
.end method

.method static build(Landroid/content/Context;Ljava/lang/Class;I)Landroid/widget/RemoteViews;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/Class",
      "<*>;I)",
      "Landroid/widget/RemoteViews;"
    }
  .end annotation
  .registers 4
  .prologue
  .line 54
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 55
    const-class v0, Lapp/personal/habits/TodoWidgetProvider;
    if-ne p1, v0, :L1
    invoke-static { p0, p2 }, Lapp/personal/habits/Widgets;->buildTodo(Landroid/content/Context;I)Landroid/widget/RemoteViews;
    move-result-object v0
  :L0
  .line 57
    return-object v0
  :L1
  .line 56
    const-class v0, Lapp/personal/habits/TodayWidgetProvider;
    if-ne p1, v0, :L2
    invoke-static { p0, p2 }, Lapp/personal/habits/Widgets;->buildToday(Landroid/content/Context;I)Landroid/widget/RemoteViews;
    move-result-object v0
    goto :L0
  :L2
  .line 57
    const-class v0, Lapp/personal/habits/HabitsGridWidgetProvider;
    if-ne p1, v0, :L4
    const/4 v0, 1
  :L3
    invoke-static { p0, p2, v0 }, Lapp/personal/habits/Widgets;->buildHabits(Landroid/content/Context;IZ)Landroid/widget/RemoteViews;
    move-result-object v0
    goto :L0
  :L4
    const/4 v0, 0
    goto :L3
.end method

.method static buildHabits(Landroid/content/Context;IZ)Landroid/widget/RemoteViews;
  .registers 16

    invoke-static/range { p0 .. p1 }, Lapp/personal/habits/Dusk;->widgetId(Landroid/content/Context;I)V
  .prologue
    const v12, 2130903060
    const/4 v11, 0
    const/4 v5, 1
    const/4 v2, 0
  .line 140
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 141
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v6
  .line 142
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v4
  .line 144
    iget-object v0, v6, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v1, v2
    move v3, v2
  :L0
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 145
    invoke-static { v6, v0, v4 }, Lapp/personal/habits/Widgets;->showInWidget(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
    move-result v8
    if-eqz v8, :L0
  .line 146
    add-int/lit8 v3, v3, 1
  .line 147
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L15
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
  .line 148
    goto :L0
  :L2
  .line 149
    if-eqz p2, :L9
    const-class v0, Lapp/personal/habits/HabitsGridWidgetProvider;
  :L3
  .line 150
    invoke-static { p0, v5, v11, v11 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v7
  .line 152
    new-instance v8, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v9
    if-eqz p2, :L10
    const v4, 2130968580
  :L4
    invoke-direct { v8, v9, v4 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v8 .. v8 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 153
    const-string v9, "Habits"
    if-nez v3, :L11
    const-string v4, ""
  :L5
    sget v10, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v8, v9, v4, v10 }, Lapp/personal/habits/Widgets;->tintHeader(Landroid/widget/RemoteViews;Ljava/lang/String;Ljava/lang/String;I)V
  .line 154
    const-class v9, Lapp/personal/habits/HabitsWidgetService;
    if-eqz p2, :L13
    const-string v4, "grid"
  :L6
    invoke-static { p0, v8, v9, p1, v4 }, Lapp/personal/habits/Widgets;->adapter(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/Class;ILjava/lang/String;)V
  .line 155
    invoke-static { v6 }, Lapp/personal/habits/Widgets;->needsApp(Lapp/personal/habits/Store$Data;)Z
    move-result v4
  .line 156
    const-string v6, "app.personal.habits.W_TAP_HABIT"
    invoke-static { p0, v0, v6, v4 }, Lapp/personal/habits/Widgets;->template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/app/PendingIntent;
    move-result-object v6
    invoke-virtual { v8, v12, v6 }, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V
  .line 157
    const v6, 2130903067
    invoke-virtual { v8, v6, v7 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 158
    const/high16 v6, 32515
    const-string v9, "habit"
    invoke-static { p0, v5, v9, v11 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v9
    invoke-virtual { v8, v6, v9 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 160
    new-instance v6, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v9
    const v10, 2130968588
    invoke-direct { v6, v9, v10 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v6 .. v6 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 161
    const-class v9, Lapp/personal/habits/HabitsWidgetService;
    const-string v10, "mini"
    invoke-static { p0, v6, v9, p1, v10 }, Lapp/personal/habits/Widgets;->adapter(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/Class;ILjava/lang/String;)V
  .line 162
    const-string v9, "app.personal.habits.W_TAP_HABIT"
    invoke-static { p0, v0, v9, v4 }, Lapp/personal/habits/Widgets;->template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/app/PendingIntent;
    move-result-object v0
    invoke-virtual { v6, v12, v0 }, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V
  .line 164
    if-nez v3, :L14
    const/4 v0, 0
  :L7
  .line 165
    if-lez v3, :L8
    if-ne v1, v3, :L8
    move v2, v5
  :L8
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "/"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v0, v2, v1, v7 }, Lapp/personal/habits/Widgets;->tiny(Landroid/content/Context;FZLjava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
    move-result-object v0
  .line 166
    invoke-static { v0, v6, v8 }, Lapp/personal/habits/Widgets;->responsive(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)Landroid/widget/RemoteViews;
    move-result-object v0
    return-object v0
  :L9
  .line 149
    const-class v0, Lapp/personal/habits/HabitsWidgetProvider;
    goto/16 :L3
  :L10
  .line 152
    const v4, 2130968581
    goto :L4
  :L11
  .line 153
    if-ne v1, v3, :L12
    const-string v4, "all done"
    goto :L5
  :L12
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v10, "/"
    invoke-virtual { v4, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    goto/16 :L5
  :L13
  .line 154
    const-string v4, "list"
    goto/16 :L6
  :L14
  .line 164
    int-to-float v0, v1
    int-to-float v4, v3
    div-float/2addr v0, v4
    goto :L7
  :L15
    move v0, v1
    goto/16 :L1
.end method

.method static buildToday(Landroid/content/Context;I)Landroid/widget/RemoteViews;
  .registers 15

    invoke-static/range { p0 .. p1 }, Lapp/personal/habits/Dusk;->widgetId(Landroid/content/Context;I)V
  .prologue
    const/4 v12, 0
    const/4 v9, 1
    const/4 v8, 0
  .line 234
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 235
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
  .line 236
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
  .line 238
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v1, v8
    move v2, v8
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 239
    invoke-static { v3, v0, v5 }, Lapp/personal/habits/Widgets;->showInWidget(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
    move-result v6
    if-eqz v6, :L0
  .line 240
    add-int/lit8 v2, v2, 1
  .line 241
    invoke-virtual { v0, v5 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L28
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
  .line 242
    goto :L0
  :L2
  .line 243
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0, v5 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v6
  .line 244
    iget-object v0, v3, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v4, v8
  :L3
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    invoke-virtual { v3, v0 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v10
    invoke-virtual { v10 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v10
    if-nez v10, :L27
    invoke-virtual { v0, v5 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v10
    if-eqz v10, :L27
    if-eqz v6, :L4
    iget-boolean v0, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v0, :L27
  :L4
    add-int/lit8 v4, v4, 1
    move v0, v4
  :L5
    move v4, v0
    goto :L3
  :L6
  .line 245
    sub-int v0, v2, v1
    add-int v10, v0, v4
  .line 246
    invoke-static { p0, v8, v12, v12 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v7
  .line 248
    new-instance v11, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const v5, 2130968591
    invoke-direct { v11, v0, v5 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v11 .. v11 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 249
    const-string v5, "Today"
    if-nez v10, :L17
    const-string v0, ""
  :L7
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v11, v5, v0, v6 }, Lapp/personal/habits/Widgets;->tintHeader(Landroid/widget/RemoteViews;Ljava/lang/String;Ljava/lang/String;I)V
  .line 250
    const-class v0, Lapp/personal/habits/TodayWidgetService;
    const-string v5, "full"
    invoke-static { p0, v11, v0, p1, v5 }, Lapp/personal/habits/Widgets;->adapter(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/Class;ILjava/lang/String;)V
  .line 251
    const v0, 2130903060
    const-class v5, Lapp/personal/habits/TodayWidgetProvider;
    const-string v6, "app.personal.habits.W_TODAY"
    invoke-static { v3 }, Lapp/personal/habits/Widgets;->needsApp(Lapp/personal/habits/Store$Data;)Z
    move-result v3
    invoke-static { p0, v5, v6, v3 }, Lapp/personal/habits/Widgets;->template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/app/PendingIntent;
    move-result-object v3
    invoke-virtual { v11, v0, v3 }, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V
  .line 252
    const v0, 2130903067
    invoke-virtual { v11, v0, v7 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 253
    const/high16 v0, 32515
    const-string v3, "quick"
    invoke-static { p0, v8, v3, v12 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
    invoke-virtual { v11, v0, v3 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 255
    if-nez v2, :L19
    if-nez v4, :L18
    move v0, v9
  :L8
    int-to-float v3, v0
  :L9
  .line 256
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    if-lez v2, :L20
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " habits"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L10
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    if-lez v2, :L21
    if-lez v4, :L21
    const-string v0, " \u00b7 "
  :L11
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 257
    if-lez v4, :L23
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    if-ne v4, v9, :L22
    const-string v0, " task"
  :L12
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L13
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
  .line 258
    const-string v1, "Today"
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    if-nez v10, :L24
    move v4, v9
  :L14
    if-nez v10, :L25
    const-string v5, "All done"
  :L15
    move-object v0, p0
    invoke-static/range { v0 .. v7 }, Lapp/personal/habits/Widgets;->summary(Landroid/content/Context;Ljava/lang/String;IFZLjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
    move-result-object v0
  .line 260
    if-nez v10, :L26
  :L16
    invoke-static { v10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { p0, v3, v9, v1, v7 }, Lapp/personal/habits/Widgets;->tiny(Landroid/content/Context;FZLjava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
    move-result-object v1
  .line 261
    invoke-static { v1, v0, v11 }, Lapp/personal/habits/Widgets;->responsive(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)Landroid/widget/RemoteViews;
    move-result-object v0
    return-object v0
  :L17
  .line 249
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, " left"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L7
  :L18
    move v0, v8
  .line 255
    goto/16 :L8
  :L19
    int-to-float v0, v1
    int-to-float v3, v2
    div-float v3, v0, v3
    goto/16 :L9
  :L20
  .line 256
    const-string v0, ""
    goto :L10
  :L21
    const-string v0, ""
    goto :L11
  :L22
  .line 257
    const-string v0, " tasks"
    goto :L12
  :L23
    const-string v0, ""
    goto :L13
  :L24
    move v4, v8
  .line 258
    goto :L14
  :L25
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, " left"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    goto :L15
  :L26
    move v9, v8
  .line 260
    goto :L16
  :L27
    move v0, v4
    goto/16 :L5
  :L28
    move v0, v1
    goto/16 :L1
.end method

.method static buildTodo(Landroid/content/Context;I)Landroid/widget/RemoteViews;
  .registers 15

    invoke-static/range { p0 .. p1 }, Lapp/personal/habits/Dusk;->widgetId(Landroid/content/Context;I)V
  .prologue
  .line 199
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 200
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 201
    invoke-static { p0, p1 }, Lapp/personal/habits/Widgets;->listFor(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lapp/personal/habits/Widgets;->validList(Lapp/personal/habits/Store$Data;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 202
    const-string v0, "*flagged"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
  .line 203
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    if-eqz v5, :L10
  :L0
    const/4 v0, 0
    move-object v3, v0
  :L1
  .line 204
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
  .line 205
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->todoItems(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v6
  .line 206
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v8
  .line 207
    if-eqz v5, :L11
    const-string v1, "Flagged"
  :L2
  .line 208
    if-eqz v5, :L13
    const v2, -0x3c2b01
  :L3
  .line 209
    if-nez v3, :L16
    if-eqz v5, :L15
    const-string v4, "*flagged"
  :L4
  .line 210
    const/4 v7, 2
    if-nez v4, :L17
    const/4 v0, 0
  :L5
    invoke-static { p0, v7, v0, v4 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v7
  .line 212
    new-instance v9, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const v10, 2130968592
    invoke-direct { v9, v0, v10 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v9 .. v9 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 213
    if-nez v8, :L18
    const-string v0, ""
  :L6
    invoke-static { v9, v1, v0, v2 }, Lapp/personal/habits/Widgets;->tintHeader(Landroid/widget/RemoteViews;Ljava/lang/String;Ljava/lang/String;I)V
  .line 214
    const-class v0, Lapp/personal/habits/TodoWidgetService;
    const-string v10, "full"
    invoke-static { p0, v9, v0, p1, v10 }, Lapp/personal/habits/Widgets;->adapter(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/Class;ILjava/lang/String;)V
  .line 215
    const v0, 2130903060
    const-class v10, Lapp/personal/habits/TodoWidgetProvider;
    const-string v11, "app.personal.habits.W_DONE_TODO"
    invoke-static { p0, v10, v11 }, Lapp/personal/habits/Widgets;->template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v10
    invoke-virtual { v9, v0, v10 }, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V
  .line 216
    const v0, 2130903067
    invoke-virtual { v9, v0, v7 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 217
    const/high16 v10, 32515
    const/4 v11, 2
    const-string v12, "todo"
    if-eqz v5, :L20
    const/4 v0, 0
  :L7
    invoke-static { p0, v11, v12, v0 }, Lapp/personal/habits/Widgets;->open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    invoke-virtual { v9, v10, v0 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 219
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10 }, Ljava/lang/StringBuilder;-><init>()V
  .line 220
    const/4 v0, 0
    move v4, v0
  :L8
    const/4 v0, 3
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v5
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(II)I
    move-result v0
    if-ge v4, v0, :L21
  .line 221
    if-lez v4, :L9
    const-string v0, ", "
    invoke-virtual { v10, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L9
  .line 222
    invoke-interface { v6, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v10, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 220
    add-int/lit8 v0, v4, 1
    move v4, v0
    goto :L8
  :L10
  .line 203
    invoke-virtual { v1, v2 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    move-object v3, v0
    goto/16 :L1
  :L11
  .line 207
    if-nez v3, :L12
    const-string v1, "To-do"
    goto/16 :L2
  :L12
    iget-object v1, v3, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    goto/16 :L2
  :L13
  .line 208
    if-nez v3, :L14
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    goto/16 :L3
  :L14
    iget v0, v3, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v2
    goto/16 :L3
  :L15
  .line 209
    const/4 v4, 0
    goto/16 :L4
  :L16
    iget-object v4, v3, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    goto/16 :L4
  :L17
  .line 210
    const-string v0, "show"
    goto/16 :L5
  :L18
  .line 213
    if-eqz v3, :L19
    invoke-virtual { v3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L19
    invoke-static { v8 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L6
  :L19
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v10, " due"
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto/16 :L6
  :L20
    move-object v0, v4
  .line 217
    goto :L7
  :L21
  .line 224
    if-nez v8, :L26
    const-string v5, "All caught up"
  :L22
  .line 226
    if-nez v8, :L30
    const/high16 v3, 16256
  :L23
    if-nez v8, :L31
    const/4 v4, 1
  :L24
    invoke-virtual { v10 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    move-object v0, p0
    invoke-static/range { v0 .. v7 }, Lapp/personal/habits/Widgets;->summary(Landroid/content/Context;Ljava/lang/String;IFZLjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
    move-result-object v1
  .line 227
    const/4 v2, 0
    if-nez v8, :L32
    const/4 v0, 1
  :L25
    invoke-static { v8 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { p0, v2, v0, v3, v7 }, Lapp/personal/habits/Widgets;->tiny(Landroid/content/Context;FZLjava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
    move-result-object v0
  .line 228
    invoke-static { v0, v1, v9 }, Lapp/personal/habits/Widgets;->responsive(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)Landroid/widget/RemoteViews;
    move-result-object v0
    return-object v0
  :L26
  .line 224
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    if-eqz v3, :L29
    invoke-virtual { v3 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L29
    const/4 v0, 1
    if-ne v8, v0, :L28
    const-string v0, " item"
  :L27
  .line 225
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    goto :L22
  :L28
  .line 224
    const-string v0, " items"
    goto :L27
  :L29
  .line 225
    const-string v0, " due"
    goto :L27
  :L30
  .line 226
    const/4 v3, 0
    goto :L23
  :L31
    const/4 v4, 0
    goto :L24
  :L32
  .line 227
    const/4 v0, 0
    goto :L25
.end method

.method static image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .registers 4
  .prologue
  .line 77
    invoke-static { p2 }, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Landroid/widget/RemoteViews;->setImageViewIcon(ILandroid/graphics/drawable/Icon;)V
  .line 78
    return-void
.end method

.method static listFor(Landroid/content/Context;I)Ljava/lang/String;
  .registers 5
  .prologue
  .line 172
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "widgetList_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, ""
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static needsApp(Lapp/personal/habits/Store$Data;)Z
  .registers 4
  .prologue
  .line 66
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-boolean v2, v0, Lapp/personal/habits/Habit;->journal:Z
    if-nez v2, :L1
    iget-boolean v2, v0, Lapp/personal/habits/Habit;->breath:Z
    if-eqz v2, :L0
    iget v0, v0, Lapp/personal/habits/Habit;->kind:I
    const/4 v2, 2
    if-ne v0, v2, :L0
  :L1
    const/4 v0, 1
  :L2
  .line 67
    return v0
  :L3
    const/4 v0, 0
    goto :L2
.end method

.method private static open(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
  .registers 7
  .prologue
  .line 285
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "tab"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 5120
  .line 286
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 287
    const-string v1, "quick"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    const-string v1, "quick"
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
  :L0
  .line 289
    if-eqz p3, :L1
    const-string v1, "list"
    invoke-virtual { v0, v1, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
  :L1
  .line 290
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "open"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
  .line 291
    const/high16 v2, 3072
    invoke-static { p0, v1, v0, v2 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
  :L2
  .line 288
    const-string v1, "habit"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    const-string v1, "todo"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  :L3
    const-string v1, "add"
    invoke-virtual { v0, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    goto :L0
.end method

.method private static refresh(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Landroid/appwidget/AppWidgetManager;",
      "Ljava/lang/Class",
      "<*>;)V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 47
    new-instance v0, Landroid/content/ComponentName;
    invoke-direct { v0, p0, p2 }, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p1, v0 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I
    move-result-object v1
  .line 48
    if-eqz v1, :L0
    array-length v0, v1
    if-nez v0, :L1
  :L0
  .line 51
    return-void
  :L1
  .line 49
    array-length v2, v1
    const/4 v0, 0
  :L2
    if-ge v0, v2, :L3
    aget v3, v1, v0
    invoke-static { p0, p2, v3 }, Lapp/personal/habits/Widgets;->build(Landroid/content/Context;Ljava/lang/Class;I)Landroid/widget/RemoteViews;
    move-result-object v4
    invoke-virtual { p1, v3, v4 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 50
    const v0, 2130903060
    invoke-virtual { p1, v1, v0 }, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V
    goto :L0
.end method

.method static refreshAll(Landroid/content/Context;)V
  .registers 8
  .prologue
  .line 35
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
  .line 36
    invoke-static { v1 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 37
    invoke-static { v1 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v2
  .line 38
    const-class v0, Lapp/personal/habits/HabitsWidgetProvider;
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->refresh(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;Ljava/lang/Class;)V
  .line 39
    const-class v0, Lapp/personal/habits/HabitsGridWidgetProvider;
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->refresh(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;Ljava/lang/Class;)V
  .line 40
    const-class v0, Lapp/personal/habits/TodoWidgetProvider;
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->refresh(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;Ljava/lang/Class;)V
  .line 41
    const-class v0, Lapp/personal/habits/TodayWidgetProvider;
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->refresh(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;Ljava/lang/Class;)V
  .line 42
    new-instance v0, Landroid/content/ComponentName;
    const-class v3, Lapp/personal/habits/JournalWidgetProvider;
    invoke-direct { v0, v1, v3 }, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { v2, v0 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I
    move-result-object v3
  .line 43
    if-eqz v3, :L1
    array-length v4, v3
    const/4 v0, 0
  :L0
    if-ge v0, v4, :L1
    aget v5, v3, v0
    invoke-static { v1 }, Lapp/personal/habits/JournalWidgetProvider;->build(Landroid/content/Context;)Landroid/widget/RemoteViews;
    move-result-object v6
    invoke-virtual { v2, v5, v6 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 44
    return-void
.end method

.method private static responsive(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)Landroid/widget/RemoteViews;
  .registers 7
  .prologue
    const/high16 v2, 16928
  .line 82
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 31
    if-ge v0, v1, :L1
  :L0
  .line 87
    return-object p2
  :L1
  .line 83
    new-instance v0, Landroid/util/ArrayMap;
    invoke-direct { v0 }, Landroid/util/ArrayMap;-><init>()V
  .line 84
    new-instance v1, Landroid/util/SizeF;
    invoke-direct { v1, v2, v2 }, Landroid/util/SizeF;-><init>(FF)V
    invoke-interface { v0, v1, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 85
    new-instance v1, Landroid/util/SizeF;
    const/high16 v2, 17116
    const/high16 v3, 17008
    invoke-direct { v1, v2, v3 }, Landroid/util/SizeF;-><init>(FF)V
    invoke-interface { v0, v1, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 86
    new-instance v1, Landroid/util/SizeF;
    const/high16 v2, 17174
    const/high16 v3, 17154
    invoke-direct { v1, v2, v3 }, Landroid/util/SizeF;-><init>(FF)V
    invoke-interface { v0, v1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 87
    new-instance p2, Landroid/widget/RemoteViews;
    invoke-direct { p2, v0 }, Landroid/widget/RemoteViews;-><init>(Ljava/util/Map;)V
    goto :L0
.end method

.method static showInWidget(Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
  .registers 3
  .prologue
  .line 71
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v0
    return v0
.end method

.method static showInWidget(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
  .registers 4
  .prologue
  .line 61
    invoke-static { p1, p2 }, Lapp/personal/habits/Widgets;->showInWidget(Lapp/personal/habits/Habit;Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L2
    iget-boolean v0, p1, Lapp/personal/habits/Habit;->essential:Z
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0, p2 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method static showTodo(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/lang/String;Ljava/time/LocalDate;)Z
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 177
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v2
  .line 178
    const-string v3, "*flagged"
    invoke-virtual { v3, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    iget-boolean v3, p1, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v3, :L1
    iget-boolean v3, p1, Lapp/personal/habits/Todo;->checked:Z
    if-nez v3, :L1
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v2
    if-nez v2, :L0
    invoke-virtual { p1, p3 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 181
    return v0
  :L1
    move v0, v1
  .line 178
    goto :L0
  :L2
  .line 179
    invoke-virtual { p2 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L3
    iget-object v3, v2, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { p2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L3
    move v0, v1
    goto :L0
  :L3
  .line 180
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v2
    if-eqz v2, :L5
    iget-boolean v2, p1, Lapp/personal/habits/Todo;->checked:Z
    if-nez v2, :L4
    invoke-virtual { p2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L0
  :L4
    move v0, v1
    goto :L0
  :L5
  .line 181
    invoke-virtual { p1, p3 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v0
    goto :L0
.end method

.method private static summary(Landroid/content/Context;Ljava/lang/String;IFZLjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
  .registers 14
  .prologue
    const v5, 2130903067
    const v4, 2130903043
  .line 123
    new-instance v1, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const v2, 2130968589
    invoke-direct { v1, v0, v2 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v1 .. v1 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 124
    invoke-static { p2 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v0
  .line 125
    iput p3, v0, Lapp/personal/habits/Ring$Look;->progress:F
  .line 126
    iput-boolean p4, v0, Lapp/personal/habits/Ring$Look;->done:Z
  .line 127
    const v2, 2130903063
    const/16 v3, 44
    invoke-static { p0, v3, v0 }, Lapp/personal/habits/Ring;->bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-static { v1, v2, v0 }, Lapp/personal/habits/Widgets;->image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .line 128
    invoke-static { v1, v5, p1 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 129
    invoke-static { v1, v5, p2 }, Lapp/personal/habits/WidgetWords;->color(Landroid/widget/RemoteViews;II)V
  .line 130
    const v0, 2130903041
    invoke-static { v1, v0, p5 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 131
    invoke-static { v1, v4, p6 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 132
    if-eqz p6, :L0
    invoke-virtual { p6 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/16 v0, 8
  :L1
    invoke-virtual { v1, v4, v0 }, Landroid/widget/RemoteViews;->setViewVisibility(II)V
  .line 133
    const v0, 2130903065
    invoke-virtual { v1, v0, p7 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 134
    return-object v1
  :L2
  .line 132
    const/4 v0, 0
    goto :L1
.end method

.method private static template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/app/PendingIntent;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/Class",
      "<*>;",
      "Ljava/lang/String;",
      ")",
      "Landroid/app/PendingIntent;"
    }
  .end annotation
  .registers 6
  .prologue
  .line 278
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0, p0, p1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { v0, p2 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 279
    invoke-virtual { p2 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/high16 v2, 2560
    invoke-static { p0, v1, v0, v2 }, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

.method private static template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/app/PendingIntent;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/Class",
      "<*>;",
      "Ljava/lang/String;",
      "Z)",
      "Landroid/app/PendingIntent;"
    }
  .end annotation
  .registers 7
  .prologue
  .line 268
    if-eqz p3, :L1
  .line 269
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lapp/personal/habits/TapActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { v0, p2 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 4097
  .line 270
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 271
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "tap"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/high16 v2, 2560
    invoke-static { p0, v1, v0, v2 }, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
  :L0
  .line 274
    return-object v0
  :L1
    invoke-static { p0, p1, p2 }, Lapp/personal/habits/Widgets;->template(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    goto :L0
.end method

.method private static tintHeader(Landroid/widget/RemoteViews;Ljava/lang/String;Ljava/lang/String;I)V
  .registers 7
  .prologue
    const v0, 2130903067
  .line 101
    invoke-static { p0, v0, p1 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 102
    invoke-static { p0, v0, p3 }, Lapp/personal/habits/WidgetWords;->color(Landroid/widget/RemoteViews;II)V
  .line 103
    const v0, 2130903045
    invoke-static { p0, v0, p2 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 104
    const v0, 2130903055
    const-string v1, "setColorFilter"
    invoke-virtual { p0, v0, v1, p3 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 105
    const/high16 v0, 32515
    const-string v1, "setColorFilter"
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { p0, v0, v1, v2 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 106
    return-void
.end method

.method private static tiny(Landroid/content/Context;FZLjava/lang/String;Landroid/app/PendingIntent;)Landroid/widget/RemoteViews;
  .registers 9
  .prologue
  .line 110
    new-instance v0, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const v2, 2130968590
    invoke-direct { v0, v1, v2 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    invoke-static/range { v0 .. v0 }, Lapp/personal/habits/Dusk;->widget(Landroid/widget/RemoteViews;)V
  .line 111
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v1 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v1
  .line 112
    iput p1, v1, Lapp/personal/habits/Ring$Look;->progress:F
  .line 113
    iput-boolean p2, v1, Lapp/personal/habits/Ring$Look;->done:Z
  .line 114
    const v2, 2130903063
    const/16 v3, 56
    invoke-static { p0, v3, v1 }, Lapp/personal/habits/Ring;->bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-static { v0, v2, v1 }, Lapp/personal/habits/Widgets;->image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .line 115
    const v1, 2130903041
    if-eqz p2, :L0
    const-string p3, ""
  :L0
    invoke-static { v0, v1, p3 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 116
    const v1, 2130903066
    invoke-virtual { v0, v1, p4 }, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
  .line 117
    return-object v0
.end method

.method static todoItems(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lapp/personal/habits/Store$Data;",
      "Ljava/lang/String;",
      "Ljava/time/LocalDate;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;"
    }
  .end annotation
  .registers 8
  .prologue
  .line 191
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "*flagged"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  :L0
    const/4 v0, 0
    move-object v1, v0
  :L1
  .line 192
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 193
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    invoke-static { p0, v0, p1, p2 }, Lapp/personal/habits/Widgets;->showTodo(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/lang/String;Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L2
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 191
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    move-object v1, v0
    goto :L1
  :L4
  .line 194
    if-eqz v1, :L6
    invoke-virtual { v1 }, Lapp/personal/habits/TodoList;->manual()Z
    move-result v0
    if-eqz v0, :L6
    sget-object v0, Lapp/personal/habits/TodoPage;->MANUAL:Ljava/util/Comparator;
  :L5
    invoke-static { v2, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 195
    return-object v2
  :L6
  .line 194
    sget-object v0, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    goto :L5
.end method

.method static validList(Lapp/personal/habits/Store$Data;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .prologue
  .line 186
    const-string v0, "*flagged"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 187
    return-object p1
  :L1
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0, p1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v0
    if-nez v0, :L0
  :L2
    const-string p1, ""
    goto :L0
.end method
