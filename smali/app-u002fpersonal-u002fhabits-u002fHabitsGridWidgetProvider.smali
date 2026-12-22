.class public Lapp/personal/habits/HabitsGridWidgetProvider;
.super Lapp/personal/habits/HabitsWidgetProvider;
.source "HabitsGridWidgetProvider.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 4
    invoke-direct { p0 }, Lapp/personal/habits/HabitsWidgetProvider;-><init>()V
    return-void
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .registers 5

    invoke-static { p1 }, Lapp/personal/habits/Widgets;->refreshAll(Landroid/content/Context;)V

    return-void
.end method
