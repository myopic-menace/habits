.class public Lapp/personal/habits/TodayWidgetService;
.super Landroid/widget/RemoteViewsService;
.source "TodayWidgetService.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/TodayWidgetService$Factory;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Landroid/widget/RemoteViewsService;-><init>()V
    return-void
.end method

.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
  .registers 4
  .prologue
  .line 16
    new-instance v0, Lapp/personal/habits/TodayWidgetService$Factory;
    invoke-virtual { p0 }, Lapp/personal/habits/TodayWidgetService;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lapp/personal/habits/TodayWidgetService$Factory;-><init>(Landroid/content/Context;)V
    return-object v0
.end method
