.class public Lapp/personal/habits/TodoWidgetService;
.super Landroid/widget/RemoteViewsService;
.source "TodoWidgetService.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/TodoWidgetService$Factory;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 14
    invoke-direct { p0 }, Landroid/widget/RemoteViewsService;-><init>()V
    return-void
.end method

.method static row(Landroid/content/Context;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;Z)Landroid/widget/RemoteViews;
  .registers 13
  .prologue
    const v7, 2130903064
    const v6, 2130903062
    const/4 v1, 0
  .line 23
    invoke-virtual { p1, p2 }, Lapp/personal/habits/Store$Data;->listOf(Lapp/personal/habits/Todo;)Lapp/personal/habits/TodoList;
    move-result-object v2
  .line 24
    new-instance v3, Landroid/widget/RemoteViews;
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const v4, 2130968586
    invoke-direct { v3, v0, v4 }, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
  .line 25
    iget-boolean v0, p2, Lapp/personal/habits/Todo;->flagged:Z
    if-eqz v0, :L10
  .line 26
    new-instance v0, Landroid/text/SpannableString;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "\u2691 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v5, p2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct { v0, v4 }, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
  .line 27
    new-instance v4, Landroid/text/style/ForegroundColorSpan;
    const v5, -0x3c2b01
    invoke-direct { v4, v5 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    const/4 v5, 1
    invoke-virtual { v0, v4, v1, v5, v1 }, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
  .line 28
    invoke-static { v3, v6, v0 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  :L0
  .line 32
    const v4, 2130903042
    const-string v5, "setColorFilter"
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L11
    iget v0, v2, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v0 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L1
    invoke-virtual { v3, v4, v5, v0 }, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V
  .line 33
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 34
    invoke-virtual { p2, p3 }, Lapp/personal/habits/Todo;->overdue(Ljava/time/LocalDate;)Z
    move-result v4
    if-eqz v4, :L2
    const-string v4, "Overdue \u00b7 "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v5, p2, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-static { v5, p3 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 35
    iget v4, p2, Lapp/personal/habits/Todo;->time:I
    if-ltz v4, :L4
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v4
    if-nez v4, :L4
  .line 36
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L3
    const-string v4, " \u00b7 "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
  .line 37
    iget v4, p2, Lapp/personal/habits/Todo;->time:I
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->time(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 39
    iget-object v4, p2, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L6
  .line 40
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L5
    const-string v4, " \u00b7 "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 41
    invoke-virtual { p2 }, Lapp/personal/habits/Todo;->subsDone()I
    move-result v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const/16 v5, 47
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v5, p2, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->size()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " steps"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 43
    if-eqz p4, :L8
  .line 44
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L7
    const-string v4, " \u00b7 "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L7
  .line 45
    iget-object v2, v2, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L8
  .line 47
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v3, v7, v2 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
  .line 48
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L12
    move v0, v1
  :L9
    invoke-virtual { v3, v7, v0 }, Landroid/widget/RemoteViews;->setViewVisibility(II)V
  .line 49
    return-object v3
  :L10
  .line 30
    iget-object v0, p2, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-static { v3, v6, v0 }, Lapp/personal/habits/WidgetWords;->text(Landroid/widget/RemoteViews;ILjava/lang/CharSequence;)V
    goto/16 :L0
  :L11
  .line 32
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    goto/16 :L1
  :L12
  .line 48
    const/16 v0, 8
    goto :L9
.end method

.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
  .registers 6
  .prologue
  .line 17
    new-instance v0, Lapp/personal/habits/TodoWidgetService$Factory;
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetService;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "appWidgetId"
    const/4 v3, 0
  .line 18
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/TodoWidgetService$Factory;-><init>(Landroid/content/Context;I)V
  .line 17
    return-object v0
.end method
