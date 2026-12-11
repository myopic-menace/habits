.class Lapp/personal/habits/TodoWidgetService$Factory;
.super Ljava/lang/Object;
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;
.source "TodoWidgetService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/TodoWidgetService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Factory"
.end annotation

.field private final c:Landroid/content/Context;

.field private data:Lapp/personal/habits/Store$Data;

.field private items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Todo;",
      ">;"
    }
  .end annotation
.end field

.field private showList:Z

.field private today:Ljava/time/LocalDate;

.field private final widgetId:I

.method constructor <init>(Landroid/content/Context;I)V
  .registers 4
  .prologue
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
  .line 58
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 61
    iput-object p1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->c:Landroid/content/Context;
  .line 62
    iput p2, p0, Lapp/personal/habits/TodoWidgetService$Factory;->widgetId:I
  .line 63
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 79
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItemId(I)J
  .registers 4
  .prologue
  .line 92
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L1
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v0, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    int-to-long v0, v0
  :L0
    return-wide v0
  :L1
    int-to-long v0, p1
    goto :L0
.end method

.method public getLoadingView()Landroid/widget/RemoteViews;
  .registers 2
  .prologue
  .line 90
    const/4 v0, 0
    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
  .registers 7
  .prologue
  .line 83
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    if-nez v0, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 87
    return-object v0
  :L2
  .line 84
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 85
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->c:Landroid/content/Context;
    iget-object v2, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v3, p0, Lapp/personal/habits/TodoWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-boolean v4, p0, Lapp/personal/habits/TodoWidgetService$Factory;->showList:Z
    invoke-static { v1, v2, v0, v3, v4 }, Lapp/personal/habits/TodoWidgetService;->row(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;Z)Landroid/widget/RemoteViews;
    move-result-object v1
  .line 86
    const v2, 2130903044
    new-instance v3, Landroid/content/Intent;
    invoke-direct { v3 }, Landroid/content/Intent;-><init>()V
    const-string v4, "item_id"
    iget-object v0, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
    invoke-virtual { v3, v4, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V
    move-object v0, v1
  .line 87
    goto :L1
.end method

.method public getViewTypeCount()I
  .registers 2
  .prologue
  .line 91
    const/4 v0, 1
    return v0
.end method

.method public hasStableIds()Z
  .registers 2
  .prologue
  .line 93
    const/4 v0, 1
    return v0
.end method

.method public onCreate()V
  .registers 1
  .prologue
  .line 65
    return-void
.end method

.method public onDataSetChanged()V
  .registers 5
  .prologue
    const/4 v0, 1
  .line 69
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v1 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 70
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v1 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
  .line 71
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 72
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v2, p0, Lapp/personal/habits/TodoWidgetService$Factory;->c:Landroid/content/Context;
    iget v3, p0, Lapp/personal/habits/TodoWidgetService$Factory;->widgetId:I
    invoke-static { v2, v3 }, Lapp/personal/habits/Widgets;->listFor(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Widgets;->validList(Lapp/personal/habits/Store$Data;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 73
    iget-object v2, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v3, p0, Lapp/personal/habits/TodoWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-static { v2, v1, v3 }, Lapp/personal/habits/Widgets;->todoItems(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v2
    iput-object v2, p0, Lapp/personal/habits/TodoWidgetService$Factory;->items:Ljava/util/List;
  .line 74
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "*flagged"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  :L0
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetService$Factory;->data:Lapp/personal/habits/Store$Data;
    iget-object v1, v1, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-le v1, v0, :L2
  :L1
    iput-boolean v0, p0, Lapp/personal/habits/TodoWidgetService$Factory;->showList:Z
  .line 75
    return-void
  :L2
  .line 74
    const/4 v0, 0
    goto :L1
.end method

.method public onDestroy()V
  .registers 1
  .prologue
  .line 77
    return-void
.end method
