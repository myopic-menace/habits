.class public Lapp/personal/habits/TodoWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "TodoWidgetProvider.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Landroid/appwidget/AppWidgetProvider;-><init>()V
    return-void
.end method

.method public onDeleted(Landroid/content/Context;[I)V
  .registers 9
  .prologue
  .line 18
    invoke-static { p1 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
  .line 19
    array-length v2, p2
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
    aget v3, p2, v0
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "widgetList_"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v1, v3 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 20
    invoke-interface { v1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 21
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 25
    invoke-super { p0, p1, p2 }, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .line 26
    const-string v0, "app.personal.habits.W_DONE_TODO"
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 27
    const-string v0, "item_id"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 28
    if-eqz v0, :L0
  .line 29
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { p1, v0, v1, p2 }, Lapp/personal/habits/Care;->done(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;Landroid/content/Intent;)Ljava/time/LocalDate;
  .line 30
    invoke-static { p1 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 31
    invoke-static { }, Lapp/personal/habits/Store;->flush()V
  :L0
  .line 34
    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
  .registers 8
  .prologue
  .line 12
    array-length v1, p3
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
    aget v2, p3, v0
    invoke-static { p1, v2 }, Lapp/personal/habits/Widgets;->buildTodo(Landroid/content/Context;I)Landroid/widget/RemoteViews;
    move-result-object v3
    invoke-virtual { p2, v2, v3 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 13
    const v0, 2130903060
    invoke-virtual { p2, p3, v0 }, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V
  .line 14
    return-void
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .registers 5

    invoke-static { p1 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V

    return-void
.end method
