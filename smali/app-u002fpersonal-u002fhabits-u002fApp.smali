.class public Lapp/personal/habits/App;
.super Landroid/app/Application;
.source "App.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 6
    invoke-direct { p0 }, Landroid/app/Application;-><init>()V
    return-void
.end method

.method public onCreate()V
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 9
    invoke-super { p0 }, Landroid/app/Application;->onCreate()V
  :L0
  .line 11
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  :L1
  .line 15
    return-void
  :L2
  .line 12
    move-exception v0
    goto :L1
.end method
