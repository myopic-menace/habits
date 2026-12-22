.class public Lapp/personal/habits/TodoWidgetConfigActivity;
.super Landroid/app/Activity;
.source "TodoWidgetConfigActivity.java"

.field private widgetId:I

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
  .line 16
    const/4 v0, 0
    iput v0, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    return-void
.end method

.method static synthetic access$000(Lapp/personal/habits/TodoWidgetConfigActivity;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0, p1 }, Lapp/personal/habits/TodoWidgetConfigActivity;->choose(Ljava/lang/String;)V
    return-void
.end method

.method private choose(Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 83
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "widgetList_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 84
    invoke-static { p0 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
  .line 85
    iget v1, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    iget v2, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    invoke-static { p0, v2 }, Lapp/personal/habits/Widgets;->buildTodo(Landroid/content/Context;I)Landroid/widget/RemoteViews;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
  .line 86
    const/4 v1, 1
    new-array v1, v1, [I
    const/4 v2, 0
    iget v3, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    aput v3, v1, v2
    const v2, 2130903060
    invoke-virtual { v0, v1, v2 }, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V
  .line 87
    const/4 v0, -1
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1 }, Landroid/content/Intent;-><init>()V
    const-string v2, "appWidgetId"
    iget v3, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lapp/personal/habits/TodoWidgetConfigActivity;->setResult(ILandroid/content/Intent;)V
  .line 88
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->finish()V
  .line 89
    return-void
.end method

.method private option(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Landroid/view/View;
  .registers 13
  .prologue
    const/high16 v5, 16800
    const/high16 v3, 16784
    const/high16 v4, 16768
    const/4 v2, 0
  .line 67
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 68
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v6, v0, v1, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 69
    if-eqz p4, :L2
    invoke-static { p0, p3, v5 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 70
    invoke-static { p3 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
    const/16 v1, 22
    invoke-static { p0, p5, v0, v1 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 71
    const/high16 v0, 16776
    const v1, -0xb0906
    const/4 v3, 1
    invoke-static { p0, p1, v0, v1, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 72
    const/high16 v1, 16736
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v1, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 73
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 74
    if-eqz p4, :L1
    const-string v0, "check"
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v3, 20
    invoke-static { p0, v0, v1, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L1
  .line 75
    const/4 v0, -1
    const/4 v1, -2
    const/high16 v3, 16672
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    move v3, v2
    move v4, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 76
    new-instance v0, Lapp/personal/habits/TodoWidgetConfigActivity$2;
    invoke-direct { v0, p0, p2 }, Lapp/personal/habits/TodoWidgetConfigActivity$2;-><init>(Lapp/personal/habits/TodoWidgetConfigActivity;Ljava/lang/String;)V
    invoke-static { v6, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 79
    return-object v6
  :L2
  .line 69
    invoke-static { p0, v5 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 13
  .prologue
    const/high16 v10, 16864
    const/high16 v5, 16800
    const/4 v4, 0
  .line 20
    invoke-static { p0 }, Lapp/personal/habits/Glass;->init(Landroid/content/Context;)V
  .line 21
    invoke-static { }, Lapp/personal/habits/Glass;->appTheme()I
    move-result v0
    invoke-virtual { p0, v0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->setTheme(I)V
  .line 22
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 23
    invoke-virtual { p0, v4 }, Lapp/personal/habits/TodoWidgetConfigActivity;->setResult(I)V
  .line 24
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
  .line 25
    if-eqz v0, :L0
    const-string v1, "appWidgetId"
    invoke-virtual { v0, v1, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
  :L0
  .line 26
    iget v0, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    if-nez v0, :L2
  .line 27
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->finish()V
  :L1
  .line 64
    return-void
  :L2
  .line 30
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-static { }, Lapp/personal/habits/Glass;->background()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 31
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V
  .line 32
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 33
    invoke-virtual { p0 }, Lapp/personal/habits/TodoWidgetConfigActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 34
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v6
  .line 35
    iget v0, p0, Lapp/personal/habits/TodoWidgetConfigActivity;->widgetId:I
    invoke-static { p0, v0 }, Lapp/personal/habits/Widgets;->listFor(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v7
  .line 37
    new-instance v8, Landroid/widget/ScrollView;
    invoke-direct { v8, p0 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 38
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v9
  .line 39
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v9, v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 40
    invoke-virtual { v8, v9 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 41
    const-string v0, "TO-DO WIDGET"
    const/high16 v1, 16696
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v3, 1
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 42
    const v1, 1034147594
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 43
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 44
    const-string v0, "Which list should it show?"
    const v1, -0xb0906
    invoke-static { p0, v0, v10, v1, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 45
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 46
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 47
    const-string v0, "Task lists show what's due today or overdue. Checklists show what's left to get. Long-press the widget later to change this."
    const/high16 v1, 16736
    const v2, -0x342c18
    invoke-static { p0, v0, v1, v2, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 49
    const/4 v1, 0
    const v2, 1066611507
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 50
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v4, v1, v4, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 51
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 52
    const-string v1, "All task lists"
    const-string v2, ""
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v7 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    const-string v5, "list-check"
    move-object v0, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/TodoWidgetConfigActivity;->option(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 53
    const-string v1, "Flagged"
    const-string v2, "*flagged"
    const v3, -0x3c2b01
    const-string v0, "*flagged"
    invoke-virtual { v0, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    const-string v5, "flag"
    move-object v0, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/TodoWidgetConfigActivity;->option(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 54
    iget-object v0, v6, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L3
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
  .line 55
    iget-object v1, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    iget-object v2, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget v3, v0, Lapp/personal/habits/TodoList;->color:I
    iget-object v4, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v4, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    invoke-virtual { v0 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v0
    if-eqz v0, :L5
    const-string v5, "shopping-cart"
  :L4
    move-object v0, p0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/TodoWidgetConfigActivity;->option(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L3
  :L5
    const-string v5, "checklist"
    goto :L4
  :L6
  .line 56
    new-instance v0, Lapp/personal/habits/TodoWidgetConfigActivity$1;
    invoke-direct { v0, p0 }, Lapp/personal/habits/TodoWidgetConfigActivity$1;-><init>(Lapp/personal/habits/TodoWidgetConfigActivity;)V
    invoke-virtual { v8, v0 }, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
  .line 63
    invoke-virtual { p0, v8 }, Lapp/personal/habits/TodoWidgetConfigActivity;->setContentView(Landroid/view/View;)V
    goto/16 :L1
.end method
