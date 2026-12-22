.class final Lapp/personal/habits/Shortcuts;
.super Ljava/lang/Object;
.source "Shortcuts.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static icon(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/graphics/drawable/Icon;
  .registers 15
  .prologue
    const/4 v10, 1
    const/4 v1, 0
    const v9, 1050253722
    const/high16 v8, 16384
  .line 21
    const/high16 v0, 17112
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
  .line 22
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v6, v6, v0 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v7
  .line 23
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0, v7 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 24
    new-instance v5, Landroid/graphics/Paint;
    invoke-direct { v5, v10 }, Landroid/graphics/Paint;-><init>(I)V
  .line 25
    const v2, -0xf2ead7
    invoke-virtual { v5, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 26
    int-to-float v3, v6
    int-to-float v4, v6
    move v2, v1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 27
    const/16 v1, 48
    invoke-static { p2, v1 }, Lapp/personal/habits/Ring;->alpha(II)I
    move-result v1
    invoke-virtual { v5, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 28
    int-to-float v1, v6
    div-float/2addr v1, v8
    int-to-float v2, v6
    div-float/2addr v2, v8
    int-to-float v3, v6
    mul-float/2addr v3, v9
    invoke-virtual { v0, v1, v2, v3, v5 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 29
    if-eqz p3, :L1
    invoke-virtual { p3 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 30
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1, v10 }, Landroid/graphics/Paint;-><init>(I)V
  .line 31
    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 32
    int-to-float v2, v6
    mul-float/2addr v2, v9
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 33
    invoke-virtual { v1 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v2
  .line 34
    int-to-float v3, v6
    div-float/2addr v3, v8
    int-to-float v4, v6
    div-float/2addr v4, v8
    iget v5, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F
    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F
    add-float/2addr v2, v5
    div-float/2addr v2, v8
    sub-float v2, v4, v2
    invoke-virtual { v0, p3, v3, v2, v1 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  :L0
  .line 43
    invoke-static { v7 }, Landroid/graphics/drawable/Icon;->createWithAdaptiveBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;
    move-result-object v0
    return-object v0
  :L1
  .line 36
    invoke-static { p2 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v1
    invoke-static { p0, p1, v1 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 37
    if-eqz v1, :L0
  .line 38
    int-to-float v2, v6
    mul-float/2addr v2, v9
    float-to-int v2, v2
    sub-int v3, v6, v2
    div-int/lit8 v3, v3, 2
  .line 39
    add-int v4, v3, v2
    add-int/2addr v2, v3
    invoke-virtual { v1, v3, v3, v4, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 40
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    goto :L0
.end method

.method private static intent(Landroid/content/Context;)Landroid/content/Intent;
  .registers 3
  .prologue
  .line 47
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.VIEW"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-class v1, Lapp/personal/habits/MainActivity;
    invoke-virtual { v0, p0, v1 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
    move-result-object v0
    const/high16 v1, 1024
  .line 48
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
  .line 47
    return-object v0
.end method

.method static update(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L0 .. :L13 } :L5
  .registers 15
  .prologue
    const/4 v6, 2
    const/4 v3, 0
    const/4 v13, 1
  :L0
  .line 53
    const-class v0, Landroid/content/pm/ShortcutManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/pm/ShortcutManager;
  .line 54
    if-nez v0, :L2
  :L1
  .line 81
    return-void
  :L2
  .line 55
    const/4 v1, 4
    invoke-virtual { v0 }, Landroid/content/pm/ShortcutManager;->getMaxShortcutCountPerActivity()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v7
  .line 56
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8 }, Ljava/util/ArrayList;-><init>()V
  .line 57
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;
    const-string v2, "quick_add"
    invoke-direct { v1, p0, v2 }, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const-string v2, "Add task"
  .line 58
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const-string v2, "Add a task"
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const-string v2, "checklist"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v5, 0
  .line 59
    invoke-static { p0, v2, v4, v5 }, Lapp/personal/habits/Shortcuts;->icon(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/graphics/drawable/Icon;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
  .line 60
    invoke-static { p0 }, Lapp/personal/habits/Shortcuts;->intent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v2
    const-string v4, "quick"
    const/4 v5, 1
    invoke-virtual { v2, v4, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setRank(I)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;
    move-result-object v1
  .line 57
    invoke-interface { v8, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 61
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;
    const-string v2, "new_habit"
    invoke-direct { v1, p0, v2 }, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const-string v2, "New habit"
  .line 62
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const-string v2, "Add a habit"
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const-string v2, "flame"
    const v4, -0x1b3f0c
    const/4 v5, 0
  .line 63
    invoke-static { p0, v2, v4, v5 }, Lapp/personal/habits/Shortcuts;->icon(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/graphics/drawable/Icon;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
  .line 64
    invoke-static { p0 }, Lapp/personal/habits/Shortcuts;->intent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v2
    const-string v4, "add"
    const-string v5, "habit"
    invoke-virtual { v2, v4, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setRank(I)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;
    move-result-object v1
  .line 61
    invoke-interface { v8, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 65
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 66
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v9
  .line 68
    iget-object v1, v1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v10
    move v5, v6
  :L3
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Habit;
  .line 69
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v2
    if-lt v2, v7, :L6
  :L4
  .line 77
    invoke-virtual { v0, v8 }, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z
    goto/16 :L1
  :L5
  .line 78
    move-exception v0
    goto/16 :L1
  :L6
  .line 70
    iget-boolean v2, v1, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v2, :L3
    invoke-virtual { v1, v9 }, Lapp/personal/habits/Habit;->scheduled(Ljava/time/LocalDate;)Z
    move-result v2
    if-eqz v2, :L3
  .line 71
    iget v2, v1, Lapp/personal/habits/Habit;->kind:I
    if-ne v2, v6, :L10
    const-string v2, "Time "
  :L7
  .line 72
    new-instance v4, Landroid/content/pm/ShortcutInfo$Builder;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v12, "habit_"
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    iget-object v12, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-direct { v4, p0, v11 }, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    iget-object v11, v1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 73
    invoke-virtual { v4, v11 }, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v4
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v11, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v11, v1, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v2, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v4, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v11
  .line 74
    iget-object v2, v1, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L12
    const-string v2, "circle-check"
    move-object v4, v2
  :L8
    iget v12, v1, Lapp/personal/habits/Habit;->color:I
    iget-object v2, v1, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L14
    iget-object v2, v1, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
  :L9
    invoke-static { p0, v4, v12, v2 }, Lapp/personal/habits/Shortcuts;->icon(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/graphics/drawable/Icon;
    move-result-object v2
    invoke-virtual { v11, v2 }, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v2
  .line 75
    invoke-static { p0 }, Lapp/personal/habits/Shortcuts;->intent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v4
    const-string v11, "checkin"
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v4, v11, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v2
    add-int/lit8 v1, v5, 1
    invoke-virtual { v2, v5 }, Landroid/content/pm/ShortcutInfo$Builder;->setRank(I)Landroid/content/pm/ShortcutInfo$Builder;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;
    move-result-object v2
  .line 72
    invoke-interface { v8, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move v5, v1
  .line 76
    goto/16 :L3
  :L10
  .line 71
    iget v2, v1, Lapp/personal/habits/Habit;->kind:I
    if-ne v2, v13, :L11
    const-string v2, "Log "
    goto :L7
  :L11
    const-string v2, "Check in "
    goto :L7
  :L12
  .line 74
    iget-object v2, v1, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  :L13
    move-object v4, v2
    goto :L8
  :L14
    move-object v2, v3
    goto :L9
.end method
