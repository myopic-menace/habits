.class Lapp/personal/habits/HabitsWidgetService$Factory;
.super Ljava/lang/Object;
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;
.source "HabitsWidgetService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/HabitsWidgetService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Factory"
.end annotation

.field private final c:Landroid/content/Context;

.field private env:Lapp/personal/habits/Habit$Env;

.field private final grid:Z

.field private items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Habit;",
      ">;"
    }
  .end annotation
.end field

.field private final mini:Z

.field private today:Ljava/time/LocalDate;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
  .line 50
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 53
    iput-object p1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
  .line 54
    const-string v0, "grid"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    iput-boolean v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->grid:Z
  .line 55
    const-string v0, "mini"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    iput-boolean v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->mini:Z
  .line 56
    return-void
.end method

.method public getCount()I
  .registers 2
  .prologue
  .line 72
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItemId(I)J
  .registers 4
  .prologue
  .line 94
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L1
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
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
  .line 92
    const/4 v0, 0
    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
  .registers 10
  .prologue
    const v7, 2130903063
    const v6, 2130903056
  .line 76
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    if-nez v0, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 89
    return-object v0
  :L2
  .line 77
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 78
    iget-boolean v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->mini:Z
    if-eqz v1, :L3
  .line 79
    new-instance v1, Landroid/widget/RemoteViews;
    iget-object v2, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const v3, 2130968585
    invoke-direct { v1, v2, v3 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
  .line 80
    iget-object v2, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    const/16 v3, 38
    iget-object v4, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-object v5, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    invoke-static { v0, v4, v5 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v4
    invoke-static { v2, v3, v4 }, Lapp/personal/habits/Ring;->bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
    move-result-object v2
    invoke-static { v1, v7, v2 }, Lapp/personal/habits/Widgets;->image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .line 81
    new-instance v2, Landroid/content/Intent;
    invoke-direct { v2 }, Landroid/content/Intent;-><init>()V
    const-string v3, "item_id"
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v2, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v1, v6, v0 }, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V
    move-object v0, v1
  .line 82
    goto :L1
  :L3
  .line 84
    new-instance v2, Landroid/widget/RemoteViews;
    iget-object v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    iget-boolean v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->grid:Z
    if-eqz v1, :L7
    const v1, 2130968582
  :L4
    invoke-direct { v2, v3, v1 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
  .line 85
    iget-object v3, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    iget-boolean v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->grid:Z
    if-eqz v1, :L8
    const/16 v1, 40
  :L5
    iget-object v4, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-object v5, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    invoke-static { v0, v4, v5 }, Lapp/personal/habits/Ring$Look;->of(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Lapp/personal/habits/Ring$Look;
    move-result-object v4
    invoke-static { v3, v1, v4 }, Lapp/personal/habits/Ring;->bitmap(Landroid/content/Context;ILapp/personal/habits/Ring$Look;)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-static { v2, v7, v1 }, Lapp/personal/habits/Widgets;->image(Landroid/widget/RemoteViews;ILandroid/graphics/Bitmap;)V
  .line 86
    const v1, 2130903062
    iget-object v3, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v2, v1, v3 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 87
    iget-boolean v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->grid:Z
    if-nez v1, :L6
    const v1, 2130903048
    iget-object v3, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
    iget-object v4, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
    invoke-static { v0, v3, v4 }, Lapp/personal/habits/HabitsWidgetService;->extra(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v1, v3 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  :L6
  .line 88
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1 }, Landroid/content/Intent;-><init>()V
    const-string v3, "item_id"
    iget-object v0, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v1, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v2, v6, v0 }, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V
    move-object v0, v2
  .line 89
    goto/16 :L1
  :L7
  .line 84
    const v1, 2130968583
    goto :L4
  :L8
  .line 85
    const/16 v1, 32
    goto :L5
.end method

.method public getViewTypeCount()I
  .registers 2
  .prologue
  .line 93
    const/4 v0, 1
    return v0
.end method

.method public hasStableIds()Z
  .registers 2
  .prologue
  .line 95
    const/4 v0, 1
    return v0
.end method

.method public onCreate()V
  .registers 1
  .prologue
  .line 58
    return-void
.end method

.method public onDataSetChanged()V
  .registers 3
  .prologue
  .line 62
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 63
    iget-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->c:Landroid/content/Context;
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 64
    invoke-static { v0 }, Lapp/personal/habits/Actions;->applyLive(Lapp/personal/habits/Store$Data;)V
  .line 65
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->env:Lapp/personal/habits/Habit$Env;
  .line 66
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
  .line 67
    iget-object v1, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->today:Ljava/time/LocalDate;
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitsWidgetService;->todays(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lapp/personal/habits/HabitsWidgetService$Factory;->items:Ljava/util/List;
  .line 68
    return-void
.end method

.method public onDestroy()V
  .registers 1
  .prologue
  .line 70
    return-void
.end method
