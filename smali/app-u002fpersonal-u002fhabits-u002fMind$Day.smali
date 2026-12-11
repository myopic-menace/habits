.class public final Lapp/personal/habits/Mind$Day;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Day"
.end annotation

.field public breakfast:Ljava/lang/String;

.field public caffeine:I

.field public caffeineLast:I

.field public cooked:I

.field public dinner:Ljava/lang/String;

.field public drinks:Ljava/lang/String;

.field public evening:Z

.field public favMeal:Ljava/lang/String;

.field public goodTalk:Ljava/lang/String;

.field public gratitude:Lapp/personal/habits/Mind$Entry;

.field public huel:I

.field public kindBy:Ljava/lang/String;

.field public kindTo:Ljava/lang/String;

.field public laughed:Ljava/lang/String;

.field public learnMin:I

.field public learnNote:Ljava/lang/String;

.field public final learning:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public lunch:Ljava/lang/String;

.field public final meds:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final moves:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public notes:Ljava/lang/String;

.field public outside:I

.field public final people:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public pleasure:Ljava/lang/String;

.field public sleep:I

.field public snacks:Ljava/lang/String;

.field public vegan:I

.field public veganNote:Ljava/lang/String;

.field public wife:Ljava/lang/String;

.field public final wins:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public workout:Ljava/lang/String;

.method public constructor <init>()V
  .registers 3
  .prologue
    const/4 v1, -1
  .line 328
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 334
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
  .line 336
    iput v1, p0, Lapp/personal/habits/Mind$Day;->caffeine:I
    iput v1, p0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    iput v1, p0, Lapp/personal/habits/Mind$Day;->huel:I
  .line 339
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
  .line 342
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
  .line 343
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
  .line 344
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
  .line 346
    iput v1, p0, Lapp/personal/habits/Mind$Day;->outside:I
  .line 350
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
  .line 351
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
  .line 353
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
  .line 354
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
  .line 356
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
  .line 357
    iput v1, p0, Lapp/personal/habits/Mind$Day;->learnMin:I
  .line 358
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
  .line 360
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    return-void
.end method

.method public copy()Lapp/personal/habits/Mind$Day;
  .registers 4
  .prologue
  .line 363
    new-instance v1, Lapp/personal/habits/Mind$Day;
    invoke-direct { v1 }, Lapp/personal/habits/Mind$Day;-><init>()V
  .line 364
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
  .line 365
    iget-boolean v0, p0, Lapp/personal/habits/Mind$Day;->evening:Z
    iput-boolean v0, v1, Lapp/personal/habits/Mind$Day;->evening:Z
  .line 366
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
  .line 367
    iget v0, p0, Lapp/personal/habits/Mind$Day;->caffeine:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->caffeine:I
    iget v0, p0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    iget v0, p0, Lapp/personal/habits/Mind$Day;->huel:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->huel:I
  .line 368
    iget v0, p0, Lapp/personal/habits/Mind$Day;->vegan:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->vegan:I
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    iget v0, p0, Lapp/personal/habits/Mind$Day;->cooked:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->cooked:I
  .line 369
    iget-object v0, v1, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    iget-object v0, v1, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    iget v0, p0, Lapp/personal/habits/Mind$Day;->outside:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->outside:I
    iget v0, p0, Lapp/personal/habits/Mind$Day;->sleep:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->sleep:I
  .line 370
    iget-object v0, v1, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    iget-object v2, p0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
  .line 371
    iget-object v0, v1, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
  .line 372
    iget-object v0, v1, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    iget v0, p0, Lapp/personal/habits/Mind$Day;->learnMin:I
    iput v0, v1, Lapp/personal/habits/Mind$Day;->learnMin:I
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
  .line 373
    return-object v1
  :L1
  .line 364
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->copy()Lapp/personal/habits/Mind$Entry;
    move-result-object v0
    goto/16 :L0
.end method

.method public eveningFilled()I
  .registers 6
  .prologue
    const/4 v2, 0
  .line 389
  .line 390
    const/16 v0, 15
    new-array v3, v0, [Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    aput-object v0, v3, v2
    const/4 v0, 1
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 2
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 3
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 4
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 5
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 6
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    aput-object v1, v3, v0
    const/4 v0, 7
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 8
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 9
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 10
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 11
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 12
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 13
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    aput-object v1, v3, v0
    const/16 v0, 14
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    aput-object v1, v3, v0
    array-length v4, v3
    move v1, v2
    move v0, v2
  :L0
    if-ge v1, v4, :L2
    aget-object v2, v3, v1
  .line 391
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L1
    add-int/lit8 v0, v0, 1
  :L1
  .line 390
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 392
    iget v1, p0, Lapp/personal/habits/Mind$Day;->caffeine:I
    if-ltz v1, :L3
    add-int/lit8 v0, v0, 1
  :L3
  .line 393
    iget v1, p0, Lapp/personal/habits/Mind$Day;->huel:I
    if-ltz v1, :L4
    add-int/lit8 v0, v0, 1
  :L4
  .line 394
    iget v1, p0, Lapp/personal/habits/Mind$Day;->vegan:I
    if-lez v1, :L5
    add-int/lit8 v0, v0, 1
  :L5
  .line 395
    iget v1, p0, Lapp/personal/habits/Mind$Day;->cooked:I
    if-lez v1, :L6
    add-int/lit8 v0, v0, 1
  :L6
  .line 396
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L7
    add-int/lit8 v0, v0, 1
  :L7
  .line 397
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L8
    add-int/lit8 v0, v0, 1
  :L8
  .line 398
    iget v1, p0, Lapp/personal/habits/Mind$Day;->outside:I
    if-ltz v1, :L9
    add-int/lit8 v0, v0, 1
  :L9
  .line 399
    iget v1, p0, Lapp/personal/habits/Mind$Day;->sleep:I
    if-lez v1, :L10
    add-int/lit8 v0, v0, 1
  :L10
  .line 400
    invoke-virtual { p0 }, Lapp/personal/habits/Mind$Day;->winList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L11
    add-int/lit8 v0, v0, 1
  :L11
  .line 401
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L12
    add-int/lit8 v0, v0, 1
  :L12
  .line 402
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    invoke-virtual { v1 }, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L13
    add-int/lit8 v0, v0, 1
  :L13
  .line 403
    return v0
.end method

.method public isEmpty()Z
  .registers 2
  .prologue
  .line 407
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
    iget-boolean v0, p0, Lapp/personal/habits/Mind$Day;->evening:Z
    if-nez v0, :L2
    invoke-virtual { p0 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v0
    if-nez v0, :L2
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public morningDone()Z
  .registers 3
  .prologue
  .line 377
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v0
    const/4 v1, 3
    if-lt v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public winList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 5
  .prologue
  .line 382
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 383
    iget-object v0, p0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 384
    return-object v1
.end method
