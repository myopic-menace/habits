.class Lapp/personal/habits/TodayWidgetService$Factory;
.super Ljava/lang/Object;
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;
.source "TodayWidgetService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/TodayWidgetService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Factory"
.end annotation

.field private final static HABIT:I = 1

.field private final static HEADER:I = 0

.field private final static TODO:I = 2

.field private final c:Landroid/content/Context;

.field private data:Lapp/personal/habits/Store$Data;

.field private env:Lapp/personal/habits/Habit$Env;

.field private final items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field private today:Ljava/time/LocalDate;

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
  .line 25
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 28
    iput-object p1, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
  .line 29
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 60
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItemId(I)J
  .registers 5
  .prologue
  .line 93
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lt p1, v0, :L1
    int-to-long v0, p1
  :L0
  .line 97
    return-wide v0
  :L1
  .line 94
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
  .line 95
    instance-of v1, v0, Lapp/personal/habits/Habit;
    if-eqz v1, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "h"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    check-cast v0, Lapp/personal/habits/Habit;
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    int-to-long v0, v0
    goto :L0
  :L2
  .line 96
    instance-of v1, v0, Lapp/personal/habits/Todo;
    if-eqz v1, :L3
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "t"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    int-to-long v0, v0
    goto :L0
  :L3
  .line 97
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "s"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    int-to-long v0, v0
    goto :L0
.end method

.method public getLoadingView()Landroid/widget/RemoteViews;
  .registers 2
  .prologue
  .line 88
    const/4 v0, 0
    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
  .registers 10
  .prologue
    const v7, 2130903062
  .line 64
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    if-nez v0, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 85
    return-object v0
  :L2
  .line 65
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
  .line 66
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :L3
  .line 67
    new-instance v1, Landroid/widget/RemoteViews;
    iget-object v2, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const v3, 2130968584
    invoke-direct { v1, v2, v3 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
  .line 68
    check-cast v0, Ljava/lang/String;
    invoke-static { v1, v7, v0 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
    move-object v0, v1
  .line 69
    goto :L1
  :L3
  .line 71
    instance-of v1, v0, Lapp/personal/habits/Habit;
    if-eqz v1, :L4
  .line 72
    check-cast v0, Lapp/personal/habits/Habit;
  .line 73
    new-instance v1, Landroid/widget/RemoteViews;
    iget-object v2, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const v3, 2130968583
    invoke-direct { v1, v2, v3 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
  .line 74
    const v2, 2130903063
    iget-object v3, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    const/16 v4, 30
    iget-object v5, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-object v6, p0, Lapp/personal/habits/TodayWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    invoke-static { v0, v5, v6 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v5
    invoke-static { v3, v4, v5 }, Lapp/personal/habits/Ring;->bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
    move-result-object v3
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/Widgets;->image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .line 75
    iget-object v2, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v1, v7, v2 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 76
    const v2, 2130903048
    iget-object v3, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-object v4, p0, Lapp/personal/habits/TodayWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    invoke-static { v0, v3, v4 }, Lapp/personal/habits/HabitsWidgetService;->extra(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 77
    const v2, 2130903056
    new-instance v3, Landroid/content/Intent;
    invoke-direct { v3 }, Landroid/content/Intent;-><init>()V
    const-string v4, "kind"
    const-string v5, "habit"
  .line 78
    invoke-virtual { v3, v4, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v3
    const-string v4, "item_id"
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v3, v4, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 77
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V
    move-object v0, v1
  .line 79
    goto :L1
  :L4
  .line 81
    check-cast v0, Lapp/personal/habits/Todo;
  .line 82
    iget-object v1, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    iget-object v2, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v3, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    const/4 v4, 0
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/TodoWidgetService;->row(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;Z)Landroid/widget/RemoteViews;
    move-result-object v1
  .line 83
    const v2, 2130903044
    new-instance v3, Landroid/content/Intent;
    invoke-direct { v3 }, Landroid/content/Intent;-><init>()V
    const-string v4, "kind"
    const-string v5, "todo"
  .line 84
    invoke-virtual { v3, v4, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v3
    const-string v4, "item_id"
    iget-object v0, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v3, v4, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 83
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V
    move-object v0, v1
  .line 85
    goto/16 :L1
.end method

.method public getViewTypeCount()I
  .registers 2
  .prologue
  .line 89
    const/4 v0, 3
    return v0
.end method

.method public hasStableIds()Z
  .registers 2
  .prologue
  .line 100
    const/4 v0, 1
    return v0
.end method

.method public onCreate()V
  .registers 1
  .prologue
  .line 31
    return-void
.end method

.method public onDataSetChanged()V
  .registers 6
  .prologue
  .line 35
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 36
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
  .line 37
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 38
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
  .line 39
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 40
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 41
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v1, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitsWidgetService;->todays(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v2
  .line 42
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L3
  .line 43
    const/4 v0, 0
  .line 44
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
    move v1, v0
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-object v4, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Habit;->complete(Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L8
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
    goto :L0
  :L2
  .line 45
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Habits  \u00b7  "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "/"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 46
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, v2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  :L3
  .line 48
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 49
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    iget-object v2, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-virtual { v0, v2 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v2
  .line 50
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v4, p0, Lapp/personal/habits/TodayWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    invoke-virtual { v4, v0 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v4
    invoke-virtual { v4 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v4
    if-nez v4, :L4
    iget-object v4, p0, Lapp/personal/habits/TodayWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-virtual { v0, v4 }, Lapp/personal/habits/Todo;->isDue(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L4
    if-eqz v2, :L5
    iget-boolean v4, v0, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v4, :L4
  :L5
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L4
  :L6
  .line 51
    sget-object v0, Lapp/personal/habits/TodoPage;->ORDER:Ljava/util/Comparator;
    invoke-static { v1, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 52
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L7
  .line 53
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Tasks  \u00b7  "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 54
    iget-object v0, p0, Lapp/personal/habits/TodayWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  :L7
  .line 56
    return-void
  :L8
    move v0, v1
    goto/16 :L1
.end method

.method public onDestroy()V
  .registers 1
  .prologue
  .line 58
    return-void
.end method
