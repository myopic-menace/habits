.class public Lapp/personal/habits/HabitsWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "HabitsWidgetProvider.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Landroid/appwidget/AppWidgetProvider;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 19
    invoke-super { p0, p1, p2 }, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .line 20
    const-string v0, "app.personal.habits.W_TAP_HABIT"
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 21
    const-string v0, "item_id"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 22
    if-eqz v0, :L0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { p1, v0, v1 }, Lapp/personal/habits/Actions;->tapHabit(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)Z
    move-result v0
    if-eqz v0, :L0
  .line 23
    invoke-static { p1 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 24
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
  :L0
  .line 27
    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
  .registers 8
  .prologue
  .line 13
    array-length v1, p3
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
    aget v2, p3, v0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-static { p1, v3, v2 }, Lapp/personal/habits/Widgets;->build(Landroid/content/Context;Ljava/lang/Class;I)Landroid/widget/RemoteViews;
    move-result-object v3
    invoke-virtual { p2, v2, v3 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 14
    const v0, 2130903060
    invoke-virtual { p2, p3, v0 }, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V
  .line 15
    return-void
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .registers 5

    invoke-static { p1 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V

    return-void
.end method
