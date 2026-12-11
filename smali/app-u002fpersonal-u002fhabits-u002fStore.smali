.class public final Lapp/personal/habits/Store;
.super Ljava/lang/Object;
.source "Store.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Store$Data;
  }
.end annotation

.field private final static IO:Ljava/util/concurrent/ExecutorService;

.field private final static MAX_LOG:I = 5000

.field private final static OLD_PALETTE:[I

.field private final static OLD_TO_NEW:[I

.field final static PALETTE:[I

.field private final static PREFS:Ljava/lang/String; = "habit_store"

.field private final static V3_PALETTE:[I

.field private static cache:Lapp/personal/habits/Store$Data;

.field private static generation:I

.field private static view:Lapp/personal/habits/Store$Data;

.method static constructor <clinit>()V
  .registers 2
  .prologue
    const/16 v1, 10
  .line 27
    new-array v0, v1, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/Store;->PALETTE:[I
  .line 32
    new-array v0, v1, [I
    fill-array-data v0, :L1
    sput-object v0, Lapp/personal/habits/Store;->V3_PALETTE:[I
  .line 37
    new-array v0, v1, [I
    fill-array-data v0, :L2
    sput-object v0, Lapp/personal/habits/Store;->OLD_PALETTE:[I
  .line 41
    new-array v0, v1, [I
    fill-array-data v0, :L3
    sput-object v0, Lapp/personal/habits/Store;->OLD_TO_NEW:[I
  .line 215
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Store;->IO:Ljava/util/concurrent/ExecutorService;
    return-void
  .line 27
  .line 32
  .line 37
  .line 41
  :L0
  .array-data 4
    -14t -28t -88t -1t
    -24t -92t -77t -1t
    -56t -88t -17t -1t
    -53t -36t -122t -1t
    -1t -46t -65t -1t
    -24t -69t -60t -1t
    -37t -65t -102t -1t
    -9t -17t -45t -1t
    -11t -36t -88t -1t
    -75t -86t -93t -1t
  .end array-data
  :L1
  .array-data 4
    -22t -29t 127t -1t
    -6t -117t -89t -1t
    -128t -118t -1t -1t
    -73t -25t 110t -1t
    77t -45t -4t -1t
    -44t -88t -7t -1t
    -4t -45t 125t -1t
    100t -14t -66t -1t
    116t -70t -3t -1t
    -31t -43t -53t -1t
  .end array-data
  :L2
  .array-data 4
    119t -98t 47t -1t
    -10t -126t 59t -1t
    -10t 92t -117t -1t
    -103t 72t -20t -1t
    68t 68t -17t -1t
    22t 115t -7t -1t
    8t -77t -22t -1t
    -90t -72t 20t -1t
    -117t 116t 100t -1t
    7t 98t -95t -1t
  .end array-data
  :L3
  .array-data 4
    3t 0t 0t 0t
    6t 0t 0t 0t
    1t 0t 0t 0t
    5t 0t 0t 0t
    2t 0t 0t 0t
    8t 0t 0t 0t
    4t 0t 0t 0t
    0t 0t 0t 0t
    9t 0t 0t 0t
    8t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static declared-synchronized accent(Landroid/content/Context;)Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 245
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
    invoke-static { p0 }, Lapp/personal/habits/Store;->ensure(Landroid/content/Context;)V
  .line 246
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  :L1
    monitor-exit v1
    return-object v0
  :L2
  .line 245
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method static synthetic access$000(Landroid/content/SharedPreferences;I)V
  .registers 2
  .prologue
  .line 24
    invoke-static { p0, p1 }, Lapp/personal/habits/Store;->write(Landroid/content/SharedPreferences;I)V
    return-void
.end method

.method private static arr(Ljava/util/Collection;)Lorg/json/JSONArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection",
      "<",
      "Ljava/lang/String;",
      ">;)",
      "Lorg/json/JSONArray;"
    }
  .end annotation
  .registers 4
  .prologue
  .line 416
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 417
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L0
  :L1
  .line 418
    return-object v1
.end method

.method private static date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
  .registers 4
  .prologue
  .line 318
    const-string v0, ""
    invoke-virtual { p0, p1, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 319
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "null"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  :L0
    const/4 v0, 0
  :L1
    return-object v0
  :L2
    invoke-static { v0 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v0
    goto :L1
.end method

.method private static dayFrom(Lorg/json/JSONObject;)Lapp/personal/habits/Mind$Day;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 8
  .prologue
    const/4 v6, 0
    const/4 v5, -1
  .line 444
    new-instance v0, Lapp/personal/habits/Mind$Day;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Day;-><init>()V
  .line 445
    const-string v1, "gratitude"
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
  .line 446
    if-eqz v1, :L0
  .line 447
    new-instance v2, Lapp/personal/habits/Mind$Entry;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$Entry;-><init>()V
    iput-object v2, v0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
  .line 448
    iget-object v2, v0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    const-string v3, "prompt"
    const-string v4, ""
    invoke-virtual { v1, v3, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v2, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 449
    iget-object v2, v0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v2, v2, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    const-string v3, "lines"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    invoke-static { v2, v1 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  :L0
  .line 451
    const-string v1, "evening"
    invoke-virtual { p0, v1, v6 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, v0, Lapp/personal/habits/Mind$Day;->evening:Z
  .line 452
    const-string v1, "breakfast"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
  .line 453
    const-string v1, "lunch"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
  .line 454
    const-string v1, "dinner"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
  .line 455
    const-string v1, "snacks"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
  .line 456
    const-string v1, "drinks"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
  .line 457
    const-string v1, "favMeal"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
  .line 458
    const-string v1, "caffeine"
    invoke-virtual { p0, v1, v5 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->caffeine:I
  .line 459
    const-string v1, "caffeineLast"
    invoke-virtual { p0, v1, v5 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
  .line 460
    const-string v1, "huel"
    invoke-virtual { p0, v1, v5 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->huel:I
  .line 461
    const-string v1, "vegan"
    invoke-virtual { p0, v1, v6 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->vegan:I
  .line 462
    const-string v1, "veganNote"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
  .line 463
    const-string v1, "cooked"
    invoke-virtual { p0, v1, v6 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->cooked:I
  .line 464
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
    const-string v2, "meds"
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 465
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    const-string v2, "moves"
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 466
    const-string v1, "workout"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
  .line 467
    const-string v1, "outside"
    invoke-virtual { p0, v1, v5 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->outside:I
  .line 468
    const-string v1, "sleep"
    invoke-virtual { p0, v1, v6 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->sleep:I
  .line 469
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    const-string v2, "wins"
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 470
    const-string v1, "pleasure"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
  .line 471
    const-string v1, "laughed"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
  .line 472
    const-string v1, "kindTo"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
  .line 473
    const-string v1, "kindBy"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
  .line 474
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
    const-string v2, "people"
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 475
    const-string v1, "goodTalk"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
  .line 476
    const-string v1, "wife"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
  .line 477
    iget-object v1, v0, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
    const-string v2, "learning"
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-static { v1, v2 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 478
    const-string v1, "learnMin"
    invoke-virtual { p0, v1, v5 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v1
    iput v1, v0, Lapp/personal/habits/Mind$Day;->learnMin:I
  .line 479
    const-string v1, "learnNote"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
  .line 480
    const-string v1, "notes"
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
  .line 481
    return-object v0
.end method

.method private static dayJson(Lapp/personal/habits/Mind$Day;)Lorg/json/JSONObject;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 6
  .prologue
  .line 426
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0 }, Lorg/json/JSONObject;-><init>()V
  .line 427
    iget-object v1, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-eqz v1, :L0
    const-string v1, "gratitude"
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
    const-string v3, "prompt"
    iget-object v4, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v4, v4, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v2, v3, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "lines"
    iget-object v4, p0, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    iget-object v4, v4, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-static { v4 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v4
    invoke-virtual { v2, v3, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L0
  .line 428
    const-string v1, "evening"
    iget-boolean v2, p0, Lapp/personal/habits/Mind$Day;->evening:Z
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "breakfast"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
  .line 429
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "lunch"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "dinner"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "snacks"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "drinks"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
  .line 430
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "favMeal"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "caffeine"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->caffeine:I
  .line 431
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "caffeineLast"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->caffeineLast:I
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "huel"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->huel:I
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "vegan"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->vegan:I
  .line 432
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "veganNote"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "cooked"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->cooked:I
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "meds"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->meds:Ljava/util/LinkedHashSet;
  .line 433
    invoke-static { v3 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "moves"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->moves:Ljava/util/LinkedHashSet;
    invoke-static { v3 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "workout"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->workout:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "outside"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->outside:I
  .line 434
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "sleep"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->sleep:I
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "wins"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
  .line 435
    invoke-static { v3 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "pleasure"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "laughed"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "kindTo"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
  .line 436
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "kindBy"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "people"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->people:Ljava/util/LinkedHashSet;
  .line 437
    invoke-static { v3 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "goodTalk"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->goodTalk:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "wife"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->wife:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "learning"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->learning:Ljava/util/LinkedHashSet;
  .line 438
    invoke-static { v3 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "learnMin"
    iget v3, p0, Lapp/personal/habits/Mind$Day;->learnMin:I
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "learnNote"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->learnNote:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "notes"
    iget-object v3, p0, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
  .line 439
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 440
    return-object v0
.end method

.method private static ensure(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 221
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    if-nez v0, :L0
  .line 222
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->readDisk(Landroid/content/SharedPreferences;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
  .line 223
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    iget v0, v0, Lapp/personal/habits/Store$Data;->dayStart:I
    sput v0, Lapp/personal/habits/Clock;->dayStart:I
  :L0
  .line 225
    return-void
.end method

.method private static entriesJson(Lapp/personal/habits/Habit;)Lorg/json/JSONObject;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 8
  .prologue
  .line 485
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  .line 486
    iget-object v0, p0, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 487
    new-instance v4, Lorg/json/JSONArray;
    invoke-direct { v4 }, Lorg/json/JSONArray;-><init>()V
  .line 488
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Entry;
    iget-object v1, v1, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L1
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v4, v1 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L1
  :L2
  .line 489
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-virtual { v1 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    const-string v6, "prompt"
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Entry;
    iget-object v0, v0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    invoke-virtual { v5, v6, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v5, "lines"
    invoke-virtual { v0, v5, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L0
  :L3
  .line 491
    return-object v2
.end method

.method private static fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection",
      "<",
      "Ljava/lang/String;",
      ">;",
      "Lorg/json/JSONArray;",
      ")V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 4
  .prologue
  .line 422
    if-eqz p1, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { p1 }, Lorg/json/JSONArray;->length()I
    move-result v1
    if-ge v0, v1, :L1
    invoke-virtual { p1, v0 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { p0, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 423
    return-void
.end method

.method private static fixUp(Lapp/personal/habits/Store$Data;)V
  .registers 7
  .prologue
    const/4 v5, 0
  .line 303
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    new-instance v1, Lapp/personal/habits/TodoList;
    const-string v2, "default"
    const-string v3, "To-do"
    sget-object v4, Lapp/personal/habits/Store;->PALETTE:[I
    aget v4, v4, v5
    invoke-direct { v1, v2, v3, v4 }, Lapp/personal/habits/TodoList;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 304
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    iget-object v1, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    if-eqz v1, :L2
    iget-object v1, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { p0, v1 }, Lapp/personal/habits/Store$Data;->list(Ljava/lang/String;)Lapp/personal/habits/TodoList;
    move-result-object v1
    if-nez v1, :L1
  :L2
    iget-object v1, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v1, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/TodoList;
    iget-object v1, v1, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    goto :L1
  :L3
  .line 305
    const/16 v0, 480
    iget v1, p0, Lapp/personal/habits/Store$Data;->dayStart:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/Store$Data;->dayStart:I
  :L4
  .line 306
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/16 v1, 5000
    if-le v0, v1, :L5
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0, v5 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :L4
  :L5
  .line 307
    return-void
.end method

.method static flush()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 293
    sget-object v0, Lapp/personal/habits/Store;->IO:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lapp/personal/habits/Store$2;
    invoke-direct { v1 }, Lapp/personal/habits/Store$2;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    move-result-object v0
  .line 296
    const-wide/16 v2, 3
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-interface { v0, v2, v3, v1 }, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
  :L1
  .line 300
    return-void
  :L2
  .line 297
    move-exception v0
    goto :L1
.end method

.method static fromJson(Ljava/lang/String;)Lapp/personal/habits/Store$Data;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L24 .. :L25 } :L30
  .catch Ljava/lang/IllegalArgumentException; { :L87 .. :L88 } :L91
  .registers 19
  .prologue
  .line 495
    new-instance v7, Lorg/json/JSONObject;
    move-object/from16 v0, p0
    invoke-direct { v7, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 496
    const-string v2, "habits"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L0
    const-string v2, "todos"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L1
  :L0
    new-instance v2, Lorg/json/JSONException;
    const-string v3, "Not a Habits backup"
    invoke-direct { v2, v3 }, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V
    throw v2
  :L1
  .line 497
    new-instance v8, Lapp/personal/habits/Store$Data;
    invoke-direct { v8 }, Lapp/personal/habits/Store$Data;-><init>()V
  .line 498
    const-string v2, "v"
    const/4 v3, 2
    invoke-virtual { v7, v2, v3 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v5
  .line 499
    new-instance v6, Ljava/util/HashSet;
    invoke-direct { v6 }, Ljava/util/HashSet;-><init>()V
  .line 500
    const-string v2, "habits"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v9
  .line 501
    const/4 v2, 0
    move v3, v2
  :L2
    invoke-virtual { v9 }, Lorg/json/JSONArray;->length()I
    move-result v2
    if-ge v3, v2, :L22
  .line 502
    invoke-virtual { v9, v3 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v10
  .line 503
    new-instance v11, Lapp/personal/habits/Habit;
    invoke-direct { v11 }, Lapp/personal/habits/Habit;-><init>()V
  .line 504
    const-string v2, "id"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 505
    const-string v2, "name"
    const-string v4, ""
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 506
    const-string v2, "emoji"
    const-string v4, ""
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
  .line 507
    const-string v2, "color"
    sget-object v4, Lapp/personal/habits/Store;->PALETTE:[I
    sget-object v12, Lapp/personal/habits/Store;->PALETTE:[I
    array-length v12, v12
    rem-int v12, v3, v12
    aget v4, v4, v12
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->color:I
  .line 508
    const-string v2, "avoid"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->avoid:Z
  .line 509
    const-string v2, "free"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :L3
    iget-object v2, v11, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v6, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L3
  .line 510
    const-string v2, "sched"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->sched:I
  .line 511
    const-string v2, "dayMask"
    const/16 v4, 127
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->dayMask:I
  .line 512
    const/4 v2, 1
    const-string v4, "perWeek"
    const/4 v12, 3
    invoke-virtual { v10, v4, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->perWeek:I
  .line 513
    const/4 v2, 1
    const-string v4, "perDay"
    const/4 v12, 1
    invoke-virtual { v10, v4, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->perDay:I
  .line 514
    const-string v2, "values"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
  .line 515
    if-nez v2, :L94
    const-string v2, "counts"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    move-object v4, v2
  :L4
  .line 516
    if-eqz v4, :L6
  .line 517
    invoke-virtual { v4 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v12
  :L5
  .line 518
    invoke-interface { v12 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L6
  .line 519
    invoke-interface { v12 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 520
    const-wide/16 v14, 0
    invoke-virtual { v4, v2, v14, v15 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D
    move-result-wide v14
  .line 521
    const-wide/16 v16, 0
    cmpl-double v13, v14, v16
    if-lez v13, :L5
    iget-object v13, v11, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-static { v2 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v14, v15 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v14
    invoke-virtual { v13, v2, v14 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L5
  :L6
  .line 524
    const-string v2, "icon"
    const-string v4, ""
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  .line 525
    const/4 v2, 0
    const-string v4, "limit"
    const/4 v12, 0
    invoke-virtual { v10, v4, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->limit:I
  .line 526
    const-string v2, "kind"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->kind:I
  .line 527
    const-string v2, "goal"
    const-wide/high16 v12, 16368
    invoke-virtual { v10, v2, v12, v13 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D
    move-result-wide v12
    iput-wide v12, v11, Lapp/personal/habits/Habit;->goal:D
  .line 528
    iget-wide v12, v11, Lapp/personal/habits/Habit;->goal:D
    const-wide/16 v14, 0
    cmpl-double v2, v12, v14
    if-gtz v2, :L7
    const-wide/high16 v12, 16368
    iput-wide v12, v11, Lapp/personal/habits/Habit;->goal:D
  :L7
  .line 529
    const-string v2, "unit"
    const-string v4, ""
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  .line 530
    const-string v2, "step"
    const-wide/high16 v12, 16368
    invoke-virtual { v10, v2, v12, v13 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D
    move-result-wide v12
    iput-wide v12, v11, Lapp/personal/habits/Habit;->step:D
  .line 531
    iget-wide v12, v11, Lapp/personal/habits/Habit;->step:D
    const-wide/16 v14, 0
    cmpl-double v2, v12, v14
    if-gtz v2, :L8
    const-wide/high16 v12, 16368
    iput-wide v12, v11, Lapp/personal/habits/Habit;->step:D
  :L8
  .line 532
    const-string v2, "tod"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->tod:I
  .line 533
    const/4 v2, 0
    const-string v4, "nag"
    const/4 v12, 0
    invoke-virtual { v10, v4, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->nag:I
  .line 534
    const-string v2, "timerStart"
    const-wide/16 v12, 0
    invoke-virtual { v10, v2, v12, v13 }, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J
    move-result-wide v12
    iput-wide v12, v11, Lapp/personal/habits/Habit;->timerStart:J
  .line 535
    const-string v2, "journal"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->journal:Z
  .line 536
    const/4 v2, 1
    const/16 v4, 10
    const-string v12, "lines"
    const/4 v13, 3
    invoke-virtual { v10, v12, v13 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v12
    invoke-static { v4, v12 }, Ljava/lang/Math;->min(II)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->lines:I
  .line 537
    const-string v2, "pack"
    const-string v4, ""
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
  .line 538
    const-string v2, "gentle"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->gentle:Z
  .line 539
    const-string v2, "essential"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->essential:Z
  .line 540
    const-string v2, "breath"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->breath:Z
  .line 541
    const/4 v2, 0
    const-string v4, "pattern"
    const/4 v12, 0
    invoke-virtual { v10, v4, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->pattern:I
  .line 542
    const-string v2, "drill"
    const/4 v4, 0
    invoke-virtual { v10, v2, v4 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v2
    iput-boolean v2, v11, Lapp/personal/habits/Habit;->drill:Z
  .line 543
    const/4 v2, 0
    const/4 v4, 2
    const-string v12, "dice"
    const/4 v13, 0
    invoke-virtual { v10, v12, v13 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v12
    invoke-static { v4, v12 }, Ljava/lang/Math;->min(II)I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->dice:I
  .line 544
    const-string v2, "entries"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v12
  .line 545
    if-eqz v12, :L12
  .line 546
    invoke-virtual { v12 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v13
  :L9
  .line 547
    invoke-interface { v13 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L12
  .line 548
    invoke-interface { v13 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 549
    invoke-virtual { v12, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v4
  .line 550
    new-instance v14, Lapp/personal/habits/Mind$Entry;
    invoke-direct { v14 }, Lapp/personal/habits/Mind$Entry;-><init>()V
  .line 551
    const-string v15, "prompt"
    const-string v16, ""
    move-object/from16 v0, v16
    invoke-virtual { v4, v15, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v15
    iput-object v15, v14, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 552
    const-string v15, "lines"
    invoke-virtual { v4, v15 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v15
  .line 553
    if-eqz v15, :L11
    const/4 v4, 0
  :L10
    invoke-virtual { v15 }, Lorg/json/JSONArray;->length()I
    move-result v16
    move/from16 v0, v16
    if-ge v4, v0, :L11
    iget-object v0, v14, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    move-object/from16 v16, v0
    const-string v17, ""
    move-object/from16 v0, v17
    invoke-virtual { v15, v4, v0 }, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v17
    invoke-virtual/range { v16 .. v17 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto :L10
  :L11
  .line 554
    iget-object v4, v11, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-static { v2 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v4, v2, v14 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L9
  :L12
  .line 557
    iget v2, v11, Lapp/personal/habits/Habit;->color:I
    invoke-static { v2, v5 }, Lapp/personal/habits/Store;->upgradeColor(II)I
    move-result v2
    iput v2, v11, Lapp/personal/habits/Habit;->color:I
  .line 558
    const/4 v2, 3
    if-ge v5, v2, :L13
  .line 560
    iget-boolean v2, v11, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v2, :L13
  .line 561
    iget-object v2, v11, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v2 }, Ljava/util/TreeMap;->clear()V
  .line 562
    const/4 v2, 1
    iput v2, v11, Lapp/personal/habits/Habit;->perDay:I
  :L13
  .line 565
    iget-boolean v2, v11, Lapp/personal/habits/Habit;->avoid:Z
    if-eqz v2, :L14
  .line 566
    const/4 v2, 0
    iput v2, v11, Lapp/personal/habits/Habit;->kind:I
  .line 567
    const/4 v2, 0
    iput v2, v11, Lapp/personal/habits/Habit;->sched:I
  :L14
  .line 569
    const-string v2, "skips"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v4
  .line 570
    if-eqz v4, :L16
    const/4 v2, 0
  :L15
    invoke-virtual { v4 }, Lorg/json/JSONArray;->length()I
    move-result v12
    if-ge v2, v12, :L16
    iget-object v12, v11, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v4, v2 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v13
    invoke-static { v13 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v13
    invoke-virtual { v12, v13 }, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L15
  :L16
  .line 571
    const-string v2, "reminders"
    invoke-virtual { v10, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v4
  .line 572
    if-eqz v4, :L18
    const/4 v2, 0
  :L17
    invoke-virtual { v4 }, Lorg/json/JSONArray;->length()I
    move-result v12
    if-ge v2, v12, :L18
    iget-object v12, v11, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v4, v2 }, Lorg/json/JSONArray;->getInt(I)I
    move-result v13
    invoke-static { v13 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-virtual { v12, v13 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L17
  :L18
  .line 573
    const-string v2, "created"
    invoke-static { v10, v2 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v2
    iput-object v2, v11, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
  .line 574
    iget-object v2, v11, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    if-nez v2, :L20
    iget-object v2, v11, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v2 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v2
    if-eqz v2, :L21
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
  :L19
    iput-object v2, v11, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
  :L20
  .line 575
    iget-object v2, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v2, v11 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 501
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto/16 :L2
  :L21
  .line 574
    iget-object v2, v11, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v2 }, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/time/LocalDate;
    goto :L19
  :L22
  .line 577
    const-string v2, "todos"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v4
  .line 578
    const/4 v2, 0
  :L23
    invoke-virtual { v4 }, Lorg/json/JSONArray;->length()I
    move-result v3
    if-ge v2, v3, :L34
  .line 579
    invoke-virtual { v4, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v9
  .line 580
    new-instance v10, Lapp/personal/habits/Todo;
    invoke-direct { v10 }, Lapp/personal/habits/Todo;-><init>()V
  .line 581
    const-string v3, "id"
    invoke-virtual { v9, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 582
    const-string v3, "listId"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 583
    const-string v3, "title"
    const-string v11, ""
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 584
    const-string v3, "notes"
    const-string v11, ""
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
  :L24
  .line 586
    const-string v3, "repeat"
    const-string v11, "NONE"
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lapp/personal/habits/Repeat;->valueOf(Ljava/lang/String;)Lapp/personal/habits/Repeat;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  :L25
  .line 590
    const/4 v3, 1
    const-string v11, "every"
    const/4 v12, 1
    invoke-virtual { v9, v11, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v11
    invoke-static { v3, v11 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->every:I
  .line 591
    const-string v3, "dayMask"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->dayMask:I
  .line 592
    const-string v3, "monthDays"
    const-wide/16 v12, 0
    invoke-virtual { v9, v3, v12, v13 }, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J
    move-result-wide v12
    iput-wide v12, v10, Lapp/personal/habits/Todo;->monthDays:J
  .line 593
    const-string v3, "fromCompletion"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->fromCompletion:Z
  .line 594
    const-string v3, "due"
    invoke-static { v9, v3 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 595
    const-string v3, "time"
    const/4 v11, -1
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->time:I
  .line 596
    const-string v3, "lastDone"
    invoke-static { v9, v3 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 597
    const-string v3, "doneCount"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->doneCount:I
  .line 598
    const-string v3, "snoozeUntil"
    const-wide/16 v12, 0
    invoke-virtual { v9, v3, v12, v13 }, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J
    move-result-wide v12
    iput-wide v12, v10, Lapp/personal/habits/Todo;->snoozeUntil:J
  .line 599
    const/4 v3, 0
    const-string v11, "nag"
    const/4 v12, 0
    invoke-virtual { v9, v11, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v11
    invoke-static { v3, v11 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->nag:I
  .line 600
    const-string v3, "checked"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->checked:Z
  .line 601
    const-string v3, "flagged"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->flagged:Z
  .line 602
    const-string v3, "order"
    add-int/lit8 v11, v2, 1
    int-to-long v12, v11
    invoke-virtual { v9, v3, v12, v13 }, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J
    move-result-wide v12
    iput-wide v12, v10, Lapp/personal/habits/Todo;->order:J
  .line 603
    const-string v3, "quest"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->quest:Z
  .line 604
    const/4 v3, 0
    const-string v11, "todayCount"
    const/4 v12, 0
    invoke-virtual { v9, v11, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v11
    invoke-static { v3, v11 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->todayCount:I
  .line 605
    const-string v3, "roll"
    const/4 v11, 0
    invoke-virtual { v9, v3, v11 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v3
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->roll:Z
  .line 606
    const/4 v3, 0
    const/4 v11, 2
    const-string v12, "dice"
    const/4 v13, 0
    invoke-virtual { v9, v12, v13 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v12
    invoke-static { v11, v12 }, Ljava/lang/Math;->min(II)I
    move-result v11
    invoke-static { v3, v11 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v10, Lapp/personal/habits/Todo;->dice:I
  .line 608
    const/4 v3, 4
    if-ge v5, v3, :L28
    const-string v3, "roll"
    invoke-virtual { v9, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L28
    iget-object v3, v10, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v11, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-eq v3, v11, :L26
    iget-object v3, v10, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v11, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    if-ne v3, v11, :L31
    iget v3, v10, Lapp/personal/habits/Todo;->every:I
    const/4 v11, 2
    if-gt v3, v11, :L31
  :L26
    const/4 v3, 1
  :L27
    iput-boolean v3, v10, Lapp/personal/habits/Todo;->roll:Z
  :L28
  .line 609
    const-string v3, "subtasks"
    invoke-virtual { v9, v3 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v9
  .line 610
    if-eqz v9, :L32
  .line 611
    const/4 v3, 0
  :L29
    invoke-virtual { v9 }, Lorg/json/JSONArray;->length()I
    move-result v11
    if-ge v3, v11, :L32
  .line 612
    invoke-virtual { v9, v3 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v11
  .line 613
    iget-object v12, v10, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    new-instance v13, Lapp/personal/habits/Todo$Sub;
    const-string v14, "text"
    const-string v15, ""
    invoke-virtual { v11, v14, v15 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v14
    const-string v15, "done"
    const/16 v16, 0
    move/from16 v0, v16
    invoke-virtual { v11, v15, v0 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v11
    invoke-direct { v13, v14, v11 }, Lapp/personal/habits/Todo$Sub;-><init>(Ljava/lang/String;Z)V
    invoke-virtual { v12, v13 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 611
    add-int/lit8 v3, v3, 1
    goto :L29
  :L30
  .line 587
    move-exception v3
  .line 588
    sget-object v3, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v3, v10, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    goto/16 :L25
  :L31
  .line 608
    const/4 v3, 0
    goto :L27
  :L32
  .line 616
    iget-object v3, v10, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-nez v3, :L33
    iget-object v3, v10, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
    sget-object v9, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-eq v3, v9, :L33
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
    iput-object v3, v10, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  :L33
  .line 617
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3, v10 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 578
    add-int/lit8 v2, v2, 1
    goto/16 :L23
  :L34
  .line 619
    const-string v2, "lists"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 620
    if-eqz v3, :L36
  .line 621
    const/4 v2, 0
  :L35
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L36
  .line 622
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 623
    new-instance v9, Lapp/personal/habits/TodoList;
    const-string v10, "id"
    invoke-virtual { v4, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const-string v11, "name"
    const-string v12, "List"
    invoke-virtual { v4, v11, v12 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    const-string v12, "color"
    sget-object v13, Lapp/personal/habits/Store;->PALETTE:[I
    const/4 v14, 0
    aget v13, v13, v14
    invoke-virtual { v4, v12, v13 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v12
    invoke-direct { v9, v10, v11, v12 }, Lapp/personal/habits/TodoList;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
  .line 624
    iget v10, v9, Lapp/personal/habits/TodoList;->color:I
    invoke-static { v10, v5 }, Lapp/personal/habits/Store;->upgradeColor(II)I
    move-result v10
    iput v10, v9, Lapp/personal/habits/TodoList;->color:I
  .line 625
    const-string v10, "type"
    const/4 v11, 0
    invoke-virtual { v4, v10, v11 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v10
    iput v10, v9, Lapp/personal/habits/TodoList;->type:I
  .line 626
    const-string v10, "sort"
    const/4 v11, 0
    invoke-virtual { v4, v10, v11 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    iput v4, v9, Lapp/personal/habits/TodoList;->sort:I
  .line 627
    iget-object v4, v8, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v4, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 621
    add-int/lit8 v2, v2, 1
    goto :L35
  :L36
  .line 631
    const-string v3, "default"
  .line 632
    iget-object v2, v8, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L37
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L93
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/TodoList;
    invoke-virtual { v2 }, Lapp/personal/habits/TodoList;->checklist()Z
    move-result v5
    if-nez v5, :L37
    iget-object v2, v2, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    move-object v4, v2
  :L38
  .line 633
    new-instance v2, Ljava/util/ArrayList;
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-direct { v2, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L39
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L42
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
  .line 634
    iget-object v3, v2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-virtual { v6, v3 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L39
  .line 635
    new-instance v9, Lapp/personal/habits/Todo;
    invoke-direct { v9 }, Lapp/personal/habits/Todo;-><init>()V
  .line 636
    iget-object v3, v2, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iput-object v3, v9, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 637
    iput-object v4, v9, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
  .line 638
    iget-object v3, v2, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    iput-object v3, v9, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  .line 639
    const/4 v3, 1
    iput-boolean v3, v9, Lapp/personal/habits/Todo;->quest:Z
  .line 640
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    add-int/lit8 v3, v3, 1
    int-to-long v10, v3
    iput-wide v10, v9, Lapp/personal/habits/Todo;->order:J
  .line 641
    iget-object v3, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v3
    if-nez v3, :L41
  .line 642
    iget-object v3, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->lastKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/time/LocalDate;
    iput-object v3, v9, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
  .line 643
    const/4 v10, 1
    iget-object v3, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->lastEntry()Ljava/util/Map$Entry;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Double;
    invoke-virtual { v3 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v12
    invoke-static { v12, v13 }, Ljava/lang/Math;->round(D)J
    move-result-wide v12
    long-to-int v3, v12
    invoke-static { v10, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v9, Lapp/personal/habits/Todo;->todayCount:I
  .line 644
    iget-object v3, v2, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v10
  :L40
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L41
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Double;
    invoke-virtual { v3 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v12
    iget v3, v9, Lapp/personal/habits/Todo;->doneCount:I
    const/4 v11, 1
    invoke-static { v12, v13 }, Ljava/lang/Math;->round(D)J
    move-result-wide v12
    long-to-int v12, v12
    invoke-static { v11, v12 }, Ljava/lang/Math;->max(II)I
    move-result v11
    add-int/2addr v3, v11
    iput v3, v9, Lapp/personal/habits/Todo;->doneCount:I
    goto :L40
  :L41
  .line 646
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v3, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 647
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto/16 :L39
  :L42
  .line 649
    const-string v2, "moods"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v4
  .line 650
    if-eqz v4, :L46
  .line 651
    invoke-virtual { v4 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v5
  :L43
  .line 652
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L46
  .line 653
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 654
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v6
  .line 655
    new-instance v9, Lapp/personal/habits/Mind$Mood;
    invoke-direct { v9 }, Lapp/personal/habits/Mind$Mood;-><init>()V
  .line 656
    const/4 v3, 1
    const/4 v10, 5
    const-string v11, "score"
    const/4 v12, 3
    invoke-virtual { v6, v11, v12 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v11
    invoke-static { v10, v11 }, Ljava/lang/Math;->min(II)I
    move-result v10
    invoke-static { v3, v10 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, v9, Lapp/personal/habits/Mind$Mood;->score:I
  .line 657
    const-string v3, "tags"
    invoke-virtual { v6, v3 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v10
  .line 658
    if-eqz v10, :L45
    const/4 v3, 0
  :L44
    invoke-virtual { v10 }, Lorg/json/JSONArray;->length()I
    move-result v11
    if-ge v3, v11, :L45
    iget-object v11, v9, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v10, v3 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v11, v12 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L44
  :L45
  .line 659
    const-string v3, "note"
    const-string v10, ""
    invoke-virtual { v6, v3, v10 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v9, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
  .line 660
    iget-object v3, v9, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    const-string v10, "auto"
    invoke-virtual { v6, v10 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v6
    invoke-static { v3, v6 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 661
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-static { v2 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v3, v2, v9 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L43
  :L46
  .line 664
    const-string v2, "moodTags"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 665
    if-eqz v3, :L48
    const/4 v2, 0
  :L47
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L48
    iget-object v4, v8, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L47
  :L48
  .line 666
    const-string v2, "wins"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 667
    if-eqz v3, :L51
  .line 668
    const/4 v2, 0
  :L49
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L51
  .line 669
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 670
    new-instance v5, Lapp/personal/habits/Mind$Win;
    invoke-direct { v5 }, Lapp/personal/habits/Mind$Win;-><init>()V
  .line 671
    const-string v6, "id"
    invoke-static { }, Lapp/personal/habits/Store;->newId()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v4, v6, v9 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    iput-object v6, v5, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
  .line 672
    const-string v6, "date"
    invoke-static { v4, v6 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v6
    iput-object v6, v5, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
  .line 673
    iget-object v6, v5, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    if-nez v6, :L50
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v6
    iput-object v6, v5, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
  :L50
  .line 674
    const-string v6, "text"
    const-string v9, ""
    invoke-virtual { v4, v6, v9 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    iput-object v4, v5, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
  .line 675
    iget-object v4, v8, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 668
    add-int/lit8 v2, v2, 1
    goto :L49
  :L51
  .line 678
    const-string v2, "journal"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
  .line 679
    if-eqz v3, :L53
  .line 680
    invoke-virtual { v3 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v4
  :L52
  .line 681
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L53
  .line 682
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 683
    iget-object v5, v8, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-static { v2 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v6
    invoke-virtual { v3, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/Store;->dayFrom(Lorg/json/JSONObject;)Lapp/personal/habits/Mind$Day;
    move-result-object v2
    invoke-virtual { v5, v6, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L52
  :L53
  .line 686
    const-string v2, "chips"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
  .line 687
    if-eqz v3, :L55
  .line 688
    invoke-virtual { v3 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v4
  :L54
  .line 689
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L55
  .line 690
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 691
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 692
    invoke-virtual { v3, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v6
    invoke-static { v5, v6 }, Lapp/personal/habits/Store;->fill(Ljava/util/Collection;Lorg/json/JSONArray;)V
  .line 693
    iget-object v6, v8, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-virtual { v6, v2, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L54
  :L55
  .line 696
    const-string v2, "morningAt"
    const/4 v3, -1
    invoke-virtual { v7, v2, v3 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v8, Lapp/personal/habits/Store$Data;->morningAt:I
  .line 697
    const-string v2, "eveningAt"
    const/4 v3, -1
    invoke-virtual { v7, v2, v3 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, v8, Lapp/personal/habits/Store$Data;->eveningAt:I
  .line 699
    new-instance v2, Ljava/util/ArrayList;
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-direct { v2, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L56
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L76
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lapp/personal/habits/Habit;
  .line 700
    iget-boolean v3, v2, Lapp/personal/habits/Habit;->journal:Z
    if-eqz v3, :L56
    iget-object v3, v2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    const-string v4, "gratitude"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L57
    iget-object v3, v2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    const-string v4, "evening"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L56
  :L57
  .line 701
    iget-object v3, v2, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
    const-string v4, "gratitude"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
  .line 702
    iget-object v3, v2, Lapp/personal/habits/Habit;->entries:Ljava/util/TreeMap;
    invoke-virtual { v3 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v11
  :L58
    invoke-interface { v11 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L73
    invoke-interface { v11 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 703
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/time/LocalDate;
    invoke-virtual { v8, v4 }, Lapp/personal/habits/Store$Data;->day(Ljava/time/LocalDate;)Lapp/personal/habits/Mind$Day;
    move-result-object v12
  .line 704
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lapp/personal/habits/Mind$Entry;
  .line 705
    if-eqz v10, :L59
  .line 706
    iget-object v4, v12, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    if-nez v4, :L58
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Entry;->copy()Lapp/personal/habits/Mind$Entry;
    move-result-object v3
    iput-object v3, v12, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
    goto :L58
  :L59
  .line 708
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-lez v4, :L68
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    const/4 v5, 0
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    move-object v5, v4
  :L60
  .line 709
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v6, 1
    if-le v4, v6, :L69
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    const/4 v6, 1
    invoke-virtual { v4, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    move-object v6, v4
  :L61
  .line 710
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v13, 2
    if-le v4, v13, :L70
    iget-object v4, v3, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    const/4 v13, 2
    invoke-virtual { v4, v13 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
  :L62
  .line 711
    invoke-virtual { v5 }, Ljava/lang/String;->isEmpty()Z
    move-result v13
    if-nez v13, :L63
    iget-object v13, v12, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v13, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L63
  .line 712
    new-instance v13, Ljava/lang/StringBuilder;
    iget-object v5, v12, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
    invoke-direct { v13, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 713
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-nez v5, :L65
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v5
    if-lez v5, :L71
    const-string v5, "\n"
  :L64
    invoke-virtual { v13, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v14, "Let go: "
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L65
  .line 714
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-nez v5, :L67
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->length()I
    move-result v5
    if-lez v5, :L72
    const-string v5, "\n"
  :L66
    invoke-virtual { v13, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "Tomorrow: "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L67
  .line 715
    invoke-virtual { v13 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    iput-object v4, v12, Lapp/personal/habits/Mind$Day;->notes:Ljava/lang/String;
  .line 716
    invoke-virtual { v3 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v3
    if-nez v3, :L58
    const/4 v3, 1
    iput-boolean v3, v12, Lapp/personal/habits/Mind$Day;->evening:Z
    goto/16 :L58
  :L68
  .line 708
    const-string v4, ""
    move-object v5, v4
    goto/16 :L60
  :L69
  .line 709
    const-string v4, ""
    move-object v6, v4
    goto :L61
  :L70
  .line 710
    const-string v4, ""
    goto :L62
  :L71
  .line 713
    const-string v5, ""
    goto :L64
  :L72
  .line 714
    const-string v5, ""
    goto :L66
  :L73
  .line 719
    iget-object v3, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v3
    if-nez v3, :L75
  .line 720
    if-eqz v10, :L74
    iget v3, v8, Lapp/personal/habits/Store$Data;->morningAt:I
    if-gez v3, :L74
    iget-object v3, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    iput v3, v8, Lapp/personal/habits/Store$Data;->morningAt:I
  :L74
  .line 721
    if-nez v10, :L75
    iget v3, v8, Lapp/personal/habits/Store$Data;->eveningAt:I
    if-gez v3, :L75
    iget-object v3, v2, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    const/4 v4, 0
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    iput v3, v8, Lapp/personal/habits/Store$Data;->eveningAt:I
  :L75
  .line 723
    iget-object v3, v8, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto/16 :L56
  :L76
  .line 725
    const-string v2, "drills"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v5
  .line 726
    if-eqz v5, :L81
  .line 727
    const/4 v2, 0
  :L77
    invoke-virtual { v5 }, Lorg/json/JSONArray;->length()I
    move-result v3
    if-ge v2, v3, :L81
  .line 728
    invoke-virtual { v5, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v3
  .line 729
    const-string v4, "from"
    invoke-static { v3, v4 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v4
    const-string v6, "to"
    invoke-static { v3, v6 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v3
  .line 730
    if-eqz v4, :L80
    iget-object v6, v8, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    const/4 v9, 2
    new-array v9, v9, [Ljava/time/LocalDate;
    const/4 v10, 0
    aput-object v4, v9, v10
    const/4 v10, 1
    if-eqz v3, :L78
    invoke-virtual { v3, v4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v11
    if-eqz v11, :L79
  :L78
    move-object v3, v4
  :L79
    aput-object v3, v9, v10
    invoke-virtual { v6, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L80
  .line 727
    add-int/lit8 v2, v2, 1
    goto :L77
  :L81
  .line 733
    const-string v2, "log"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 734
    if-eqz v3, :L84
  .line 735
    const/4 v2, 0
  :L82
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L84
  .line 736
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 737
    const-string v5, "d"
    invoke-static { v4, v5 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v5
  .line 738
    if-eqz v5, :L83
    iget-object v6, v8, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    new-instance v9, Lapp/personal/habits/Mind$Done;
    const-string v10, "t"
    const-string v11, ""
    invoke-virtual { v4, v10, v11 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const-string v11, "l"
    const-string v12, ""
    invoke-virtual { v4, v11, v12 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v9, v5, v10, v4 }, Lapp/personal/habits/Mind$Done;-><init>(Ljava/time/LocalDate;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v6, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L83
  .line 735
    add-int/lit8 v2, v2, 1
    goto :L82
  :L84
  .line 741
    const-string v2, "lowDays"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 742
    if-eqz v3, :L86
    const/4 v2, 0
  :L85
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L86
    iget-object v4, v8, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L85
  :L86
  .line 743
    const-string v2, "settings"
    invoke-virtual { v7, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
  .line 744
    if-eqz v2, :L92
  :L87
  .line 746
    const-string v3, "weekStart"
    const-string v4, "SUNDAY"
    invoke-virtual { v2, v3, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/time/DayOfWeek;->valueOf(Ljava/lang/String;)Ljava/time/DayOfWeek;
    move-result-object v3
    iput-object v3, v8, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
  :L88
  .line 750
    const-string v3, "accent"
    const-string v4, "cyan"
    invoke-virtual { v2, v3, v4 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iput-object v3, v8, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  .line 751
    const-string v3, "dayStart"
    const/16 v4, 180
    invoke-virtual { v2, v3, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v3
    iput v3, v8, Lapp/personal/habits/Store$Data;->dayStart:I
  .line 752
    const-string v3, "vacations"
    invoke-virtual { v2, v3 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
  .line 753
    if-eqz v3, :L92
  .line 754
    const/4 v2, 0
  :L89
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v2, v4, :L92
  .line 755
    invoke-virtual { v3, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
  .line 756
    const-string v5, "from"
    invoke-static { v4, v5 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v5
  .line 757
    if-eqz v5, :L90
    iget-object v6, v8, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    const/4 v7, 2
    new-array v7, v7, [Ljava/time/LocalDate;
    const/4 v9, 0
    aput-object v5, v7, v9
    const/4 v5, 1
    const-string v9, "to"
    invoke-static { v4, v9 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v4
    aput-object v4, v7, v5
    invoke-virtual { v6, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L90
  .line 754
    add-int/lit8 v2, v2, 1
    goto :L89
  :L91
  .line 747
    move-exception v3
  .line 748
    sget-object v3, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    iput-object v3, v8, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    goto :L88
  :L92
  .line 761
    return-object v8
  :L93
    move-object v4, v3
    goto/16 :L38
  :L94
    move-object v4, v2
    goto/16 :L4
.end method

.method public static declared-synchronized load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 229
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
    invoke-static { p0 }, Lapp/personal/habits/Store;->ensure(Landroid/content/Context;)V
  .line 230
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->copy()Lapp/personal/habits/Store$Data;
  :L1
    move-result-object v0
    monitor-exit v1
    return-object v0
  :L2
  .line 229
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method private static migrateV1(Landroid/content/SharedPreferences;)Lapp/personal/habits/Store$Data;
  .catch Ljava/lang/Exception; { :L0 .. :L7 } :L8
  .catch Ljava/lang/Exception; { :L9 .. :L11 } :L17
  .catch Ljava/lang/IllegalArgumentException; { :L11 .. :L12 } :L15
  .catch Ljava/lang/Exception; { :L11 .. :L12 } :L17
  .catch Ljava/lang/Exception; { :L13 .. :L16 } :L17
  .registers 13
  .prologue
    const/4 v0, 0
  .line 766
    new-instance v3, Lapp/personal/habits/Store$Data;
    invoke-direct { v3 }, Lapp/personal/habits/Store$Data;-><init>()V
  :L0
  .line 768
    new-instance v4, Lorg/json/JSONArray;
    const-string v1, "habits"
    const-string v2, "[]"
    invoke-interface { p0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v4, v1 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    move v2, v0
  :L1
  .line 769
    invoke-virtual { v4 }, Lorg/json/JSONArray;->length()I
    move-result v1
    if-ge v2, v1, :L9
  .line 770
    invoke-virtual { v4, v2 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v1
  .line 771
    new-instance v5, Lapp/personal/habits/Habit;
    invoke-direct { v5 }, Lapp/personal/habits/Habit;-><init>()V
  .line 772
    const-string v6, "id"
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    iput-object v6, v5, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 773
    const-string v6, "name"
    const-string v7, ""
    invoke-virtual { v1, v6, v7 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    iput-object v6, v5, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
  .line 774
    const-string v6, "avoid"
    const/4 v7, 0
    invoke-virtual { v1, v6, v7 }, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v6
    iput-boolean v6, v5, Lapp/personal/habits/Habit;->avoid:Z
  .line 775
    sget-object v6, Lapp/personal/habits/Store;->PALETTE:[I
    sget-object v7, Lapp/personal/habits/Store;->PALETTE:[I
    array-length v7, v7
    rem-int v7, v2, v7
    aget v6, v6, v7
    iput v6, v5, Lapp/personal/habits/Habit;->color:I
  .line 776
    const-string v6, "done"
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v6
  .line 777
    if-eqz v6, :L3
    iget-boolean v1, v5, Lapp/personal/habits/Habit;->avoid:Z
    if-nez v1, :L3
    move v1, v0
  :L2
  .line 778
    invoke-virtual { v6 }, Lorg/json/JSONArray;->length()I
    move-result v7
    if-ge v1, v7, :L3
    iget-object v7, v5, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v6, v1 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v8
    const-wide/high16 v10, 16368
    invoke-static { v10, v11 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v9
    invoke-virtual { v7, v8, v9 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 779
    const/4 v1, 0
  .line 780
    if-eqz v6, :L4
    invoke-virtual { v6 }, Lorg/json/JSONArray;->length()I
    move-result v7
    if-lez v7, :L4
    const/4 v1, 0
    invoke-virtual { v6, v1 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v1
  :L4
  .line 781
    if-eqz v1, :L6
  :L5
    iput-object v1, v5, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
  .line 782
    iget-object v1, v3, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v1, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 769
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L1
  :L6
  .line 781
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
  :L7
    move-result-object v1
    goto :L5
  :L8
  .line 784
    move-exception v1
  :L9
  .line 788
    new-instance v1, Lorg/json/JSONArray;
    const-string v2, "todos"
    const-string v4, "[]"
    invoke-interface { p0, v2, v4 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
  :L10
  .line 789
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v2
    if-ge v0, v2, :L18
  .line 790
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v2
  .line 791
    new-instance v4, Lapp/personal/habits/Todo;
    invoke-direct { v4 }, Lapp/personal/habits/Todo;-><init>()V
  .line 792
    const-string v5, "id"
    invoke-virtual { v2, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    iput-object v5, v4, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 793
    const-string v5, "title"
    const-string v6, ""
    invoke-virtual { v2, v5, v6 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    iput-object v5, v4, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
  :L11
  .line 795
    const-string v5, "repeat"
    const-string v6, "NONE"
    invoke-virtual { v2, v5, v6 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Lapp/personal/habits/Repeat;->valueOf(Ljava/lang/String;)Lapp/personal/habits/Repeat;
    move-result-object v5
    iput-object v5, v4, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  :L12
  .line 799
    const/4 v5, 1
  :L13
    const-string v6, "every"
    const/4 v7, 1
    invoke-virtual { v2, v6, v7 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v6
    invoke-static { v5, v6 }, Ljava/lang/Math;->max(II)I
    move-result v5
    iput v5, v4, Lapp/personal/habits/Todo;->every:I
  .line 800
    const-string v5, "due"
    invoke-static { v2, v5 }, Lapp/personal/habits/Store;->date(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/time/LocalDate;
    move-result-object v2
    iput-object v2, v4, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  .line 801
    iget-object v2, v4, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-nez v2, :L14
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    iput-object v2, v4, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
  :L14
  .line 802
    iget-object v2, v3, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v2, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 789
    add-int/lit8 v0, v0, 1
    goto :L10
  :L15
  .line 796
    move-exception v5
  .line 797
    sget-object v5, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    iput-object v5, v4, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  :L16
    goto :L12
  :L17
  .line 804
    move-exception v0
  :L18
  .line 807
    return-object v3
.end method

.method static newId()Ljava/lang/String;
  .registers 1
  .prologue
  .line 205
    invoke-static { }, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
  .registers 4
  .prologue
  .line 209
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "habit_store"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method private static readDisk(Landroid/content/SharedPreferences;)Lapp/personal/habits/Store$Data;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L4
  .registers 3
  .prologue
    const/4 v0, 0
  .line 250
    const-string v1, "data"
    invoke-interface { p0, v1, v0 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 252
    if-eqz v1, :L2
  :L0
  .line 254
    invoke-static { v1 }, Lapp/personal/habits/Store;->fromJson(Ljava/lang/String;)Lapp/personal/habits/Store$Data;
  :L1
    move-result-object v0
  :L2
  .line 259
    if-nez v0, :L3
    invoke-static { p0 }, Lapp/personal/habits/Store;->migrateV1(Landroid/content/SharedPreferences;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  :L3
  .line 260
    invoke-static { v0 }, Lapp/personal/habits/Store;->fixUp(Lapp/personal/habits/Store$Data;)V
  .line 261
    return-object v0
  :L4
  .line 255
    move-exception v1
    goto :L2
.end method

.method public static declared-synchronized save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 7
  .prologue
  .line 266
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
    invoke-virtual { p1 }, Lapp/personal/habits/Store$Data;->copy()Lapp/personal/habits/Store$Data;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
  .line 267
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    invoke-static { v0 }, Lapp/personal/habits/Store;->fixUp(Lapp/personal/habits/Store$Data;)V
  .line 268
    const/4 v0, 0
    sput-object v0, Lapp/personal/habits/Store;->view:Lapp/personal/habits/Store$Data;
  .line 269
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    iget v0, v0, Lapp/personal/habits/Store$Data;->dayStart:I
    sput v0, Lapp/personal/habits/Clock;->dayStart:I
  .line 270
    sget v0, Lapp/personal/habits/Store;->generation:I
    add-int/lit8 v0, v0, 1
    sput v0, Lapp/personal/habits/Store;->generation:I
  .line 271
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
  .line 272
    sget-object v3, Lapp/personal/habits/Store;->IO:Ljava/util/concurrent/ExecutorService;
    new-instance v4, Lapp/personal/habits/Store$1;
    invoke-direct { v4, v2, v0 }, Lapp/personal/habits/Store$1;-><init>(Landroid/content/SharedPreferences;I)V
    invoke-interface { v3, v4 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L1
  .line 275
    monitor-exit v1
    return-void
  :L2
  .line 266
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method private static str(Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 314
    if-nez p0, :L1
    const/4 v0, 0
  :L0
    return-object v0
  :L1
    invoke-virtual { p0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method static toJson(Lapp/personal/habits/Store$Data;)Lorg/json/JSONObject;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 14
  .prologue
    const/4 v12, 0
    const/4 v11, 1
  .line 323
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3 }, Lorg/json/JSONObject;-><init>()V
  .line 324
    const-string v0, "v"
    const/4 v1, 4
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  .line 325
    new-instance v4, Lorg/json/JSONArray;
    invoke-direct { v4 }, Lorg/json/JSONArray;-><init>()V
  .line 326
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L0
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
  .line 327
    new-instance v6, Lorg/json/JSONObject;
    invoke-direct { v6 }, Lorg/json/JSONObject;-><init>()V
  .line 328
    iget-object v1, v0, Lapp/personal/habits/Habit;->values:Ljava/util/TreeMap;
    invoke-virtual { v1 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L1
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/time/LocalDate;
    invoke-virtual { v2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Double;
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v8
    invoke-virtual { v6, v2, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    goto :L1
  :L2
  .line 329
    new-instance v2, Lorg/json/JSONArray;
    invoke-direct { v2 }, Lorg/json/JSONArray;-><init>()V
  .line 330
    iget-object v1, v0, Lapp/personal/habits/Habit;->skips:Ljava/util/TreeSet;
    invoke-virtual { v1 }, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L3
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-virtual { v1 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L3
  :L4
  .line 331
    new-instance v7, Lorg/json/JSONArray;
    invoke-direct { v7 }, Lorg/json/JSONArray;-><init>()V
  .line 332
    iget-object v1, v0, Lapp/personal/habits/Habit;->reminders:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v8
  :L5
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v7, v1 }, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    goto :L5
  :L6
  .line 333
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
    const-string v8, "id"
    iget-object v9, v0, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
  .line 334
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "name"
    iget-object v9, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "emoji"
    iget-object v9, v0, Lapp/personal/habits/Habit;->emoji:Ljava/lang/String;
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "color"
    iget v9, v0, Lapp/personal/habits/Habit;->color:I
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "avoid"
    iget-boolean v9, v0, Lapp/personal/habits/Habit;->avoid:Z
  .line 335
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "sched"
    iget v9, v0, Lapp/personal/habits/Habit;->sched:I
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "dayMask"
    iget v9, v0, Lapp/personal/habits/Habit;->dayMask:I
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "perWeek"
    iget v9, v0, Lapp/personal/habits/Habit;->perWeek:I
  .line 336
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "perDay"
    iget v9, v0, Lapp/personal/habits/Habit;->perDay:I
    invoke-virtual { v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v8, "values"
    invoke-virtual { v1, v8, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v6, "skips"
  .line 337
    invoke-virtual { v1, v6, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "reminders"
    invoke-virtual { v1, v2, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "created"
    iget-object v6, v0, Lapp/personal/habits/Habit;->created:Ljava/time/LocalDate;
    invoke-static { v6 }, Lapp/personal/habits/Store;->str(Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "icon"
    iget-object v6, v0, Lapp/personal/habits/Habit;->icon:Ljava/lang/String;
  .line 338
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "limit"
    iget v6, v0, Lapp/personal/habits/Habit;->limit:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "kind"
    iget v6, v0, Lapp/personal/habits/Habit;->kind:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "goal"
    iget-wide v6, v0, Lapp/personal/habits/Habit;->goal:D
    invoke-virtual { v1, v2, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "unit"
    iget-object v6, v0, Lapp/personal/habits/Habit;->unit:Ljava/lang/String;
  .line 339
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "step"
    iget-wide v6, v0, Lapp/personal/habits/Habit;->step:D
    invoke-virtual { v1, v2, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "tod"
    iget v6, v0, Lapp/personal/habits/Habit;->tod:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "nag"
    iget v6, v0, Lapp/personal/habits/Habit;->nag:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "timerStart"
    iget-wide v6, v0, Lapp/personal/habits/Habit;->timerStart:J
  .line 340
    invoke-virtual { v1, v2, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "journal"
    iget-boolean v6, v0, Lapp/personal/habits/Habit;->journal:Z
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "lines"
    iget v6, v0, Lapp/personal/habits/Habit;->lines:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "pack"
    iget-object v6, v0, Lapp/personal/habits/Habit;->pack:Ljava/lang/String;
  .line 341
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "gentle"
    iget-boolean v6, v0, Lapp/personal/habits/Habit;->gentle:Z
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "essential"
    iget-boolean v6, v0, Lapp/personal/habits/Habit;->essential:Z
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "breath"
    iget-boolean v6, v0, Lapp/personal/habits/Habit;->breath:Z
  .line 342
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "pattern"
    iget v6, v0, Lapp/personal/habits/Habit;->pattern:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "drill"
    iget-boolean v6, v0, Lapp/personal/habits/Habit;->drill:Z
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "dice"
    iget v6, v0, Lapp/personal/habits/Habit;->dice:I
    invoke-virtual { v1, v2, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "entries"
  .line 343
    invoke-static { v0 }, Lapp/personal/habits/Store;->entriesJson(Lapp/personal/habits/Habit;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
  .line 333
    invoke-virtual { v4, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto/16 :L0
  :L7
  .line 345
    const-string v0, "habits"
    invoke-virtual { v3, v0, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 346
    new-instance v2, Lorg/json/JSONArray;
    invoke-direct { v2 }, Lorg/json/JSONArray;-><init>()V
  .line 347
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L8
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L14
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 348
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
    const-string v5, "id"
    iget-object v6, v0, Lapp/personal/habits/Todo;->id:Ljava/lang/String;
  .line 349
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "listId"
    iget-object v6, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "title"
    iget-object v6, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "notes"
    iget-object v6, v0, Lapp/personal/habits/Todo;->notes:Ljava/lang/String;
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "repeat"
    iget-object v6, v0, Lapp/personal/habits/Todo;->repeat:Lapp/personal/habits/Repeat;
  .line 350
    invoke-virtual { v6 }, Lapp/personal/habits/Repeat;->name()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "every"
    iget v6, v0, Lapp/personal/habits/Todo;->every:I
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "dayMask"
    iget v6, v0, Lapp/personal/habits/Todo;->dayMask:I
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "monthDays"
    iget-wide v6, v0, Lapp/personal/habits/Todo;->monthDays:J
  .line 351
    invoke-virtual { v1, v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "fromCompletion"
    iget-boolean v6, v0, Lapp/personal/habits/Todo;->fromCompletion:Z
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "time"
    iget v6, v0, Lapp/personal/habits/Todo;->time:I
  .line 352
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "doneCount"
    iget v6, v0, Lapp/personal/habits/Todo;->doneCount:I
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "snoozeUntil"
    iget-wide v6, v0, Lapp/personal/habits/Todo;->snoozeUntil:J
    invoke-virtual { v1, v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "nag"
    iget v6, v0, Lapp/personal/habits/Todo;->nag:I
  .line 353
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "checked"
    iget-boolean v6, v0, Lapp/personal/habits/Todo;->checked:Z
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "flagged"
    iget-boolean v6, v0, Lapp/personal/habits/Todo;->flagged:Z
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "order"
    iget-wide v6, v0, Lapp/personal/habits/Todo;->order:J
    invoke-virtual { v1, v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "quest"
    iget-boolean v6, v0, Lapp/personal/habits/Todo;->quest:Z
  .line 354
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "todayCount"
    iget v6, v0, Lapp/personal/habits/Todo;->todayCount:I
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "roll"
    iget-boolean v6, v0, Lapp/personal/habits/Todo;->roll:Z
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    const-string v5, "dice"
    iget v6, v0, Lapp/personal/habits/Todo;->dice:I
    invoke-virtual { v1, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v5
  .line 355
    iget-object v1, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-nez v1, :L11
  .line 356
    new-instance v6, Lorg/json/JSONArray;
    invoke-direct { v6 }, Lorg/json/JSONArray;-><init>()V
  .line 357
    iget-object v1, v0, Lapp/personal/habits/Todo;->subtasks:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L9
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L10
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Todo$Sub;
    new-instance v8, Lorg/json/JSONObject;
    invoke-direct { v8 }, Lorg/json/JSONObject;-><init>()V
    const-string v9, "text"
    iget-object v10, v1, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    invoke-virtual { v8, v9, v10 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v8
    const-string v9, "done"
    iget-boolean v1, v1, Lapp/personal/habits/Todo$Sub;->done:Z
    invoke-virtual { v8, v9, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v1
    invoke-virtual { v6, v1 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L9
  :L10
  .line 358
    const-string v1, "subtasks"
    invoke-virtual { v5, v1, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L11
  .line 360
    iget-object v1, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    if-eqz v1, :L12
    const-string v1, "due"
    iget-object v6, v0, Lapp/personal/habits/Todo;->due:Ljava/time/LocalDate;
    invoke-virtual { v6 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v1, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L12
  .line 361
    iget-object v1, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    if-eqz v1, :L13
    const-string v1, "lastDone"
    iget-object v0, v0, Lapp/personal/habits/Todo;->lastDone:Ljava/time/LocalDate;
    invoke-virtual { v0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v1, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L13
  .line 362
    invoke-virtual { v2, v5 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto/16 :L8
  :L14
  .line 364
    const-string v0, "todos"
    invoke-virtual { v3, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 365
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 366
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lists:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L15
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L16
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/TodoList;
  .line 367
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct { v4 }, Lorg/json/JSONObject;-><init>()V
    const-string v5, "id"
    iget-object v6, v0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    invoke-virtual { v4, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v4
    const-string v5, "name"
    iget-object v6, v0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    invoke-virtual { v4, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v4
    const-string v5, "color"
    iget v6, v0, Lapp/personal/habits/TodoList;->color:I
    invoke-virtual { v4, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v4
    const-string v5, "type"
    iget v6, v0, Lapp/personal/habits/TodoList;->type:I
    invoke-virtual { v4, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v4
    const-string v5, "sort"
    iget v0, v0, Lapp/personal/habits/TodoList;->sort:I
    invoke-virtual { v4, v5, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L15
  :L16
  .line 368
    const-string v0, "lists"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 369
    new-instance v4, Lorg/json/JSONArray;
    invoke-direct { v4 }, Lorg/json/JSONArray;-><init>()V
  .line 370
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->vacations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L17
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L19
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
  .line 371
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
    const-string v5, "from"
    aget-object v6, v0, v12
    invoke-virtual { v6 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v2, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
  .line 372
    aget-object v5, v0, v11
    if-eqz v5, :L18
    const-string v5, "to"
    aget-object v0, v0, v11
    invoke-virtual { v0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v5, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L18
  .line 373
    invoke-virtual { v4, v2 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L17
  :L19
  .line 375
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
  .line 376
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moods:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L20
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L23
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 377
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Mood;
  .line 378
    new-instance v7, Lorg/json/JSONArray;
    invoke-direct { v7 }, Lorg/json/JSONArray;-><init>()V
  .line 379
    iget-object v2, v1, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v2 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v8
  :L21
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L22
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-virtual { v7, v2 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L21
  :L22
  .line 380
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
    const-string v8, "score"
    iget v9, v1, Lapp/personal/habits/Mind$Mood;->score:I
    invoke-virtual { v2, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v2
    const-string v8, "tags"
    invoke-virtual { v2, v8, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v7, "note"
    iget-object v8, v1, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    invoke-virtual { v2, v7, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v7, "auto"
    iget-object v1, v1, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
  .line 381
    invoke-static { v1 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v1
    invoke-virtual { v2, v7, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
  .line 380
    invoke-virtual { v5, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L20
  :L23
  .line 383
    const-string v0, "moods"
    invoke-virtual { v3, v0, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 384
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 385
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->moodTags:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L24
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L25
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L24
  :L25
  .line 386
    const-string v0, "moodTags"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 387
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 388
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L26
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L27
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Win;
  .line 389
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    const-string v6, "id"
    iget-object v7, v0, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "date"
    iget-object v7, v0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    invoke-static { v7 }, Lapp/personal/habits/Store;->str(Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "text"
    iget-object v0, v0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    invoke-virtual { v5, v6, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L26
  :L27
  .line 390
    const-string v0, "wins"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 391
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 392
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0 }, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L28
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L29
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    invoke-virtual { v0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L28
  :L29
  .line 393
    const-string v0, "lowDays"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 394
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  .line 395
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L30
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L31
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 396
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    invoke-virtual { v1 }, Lapp/personal/habits/Mind$Day;->isEmpty()Z
    move-result v1
    if-nez v1, :L30
  .line 397
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/time/LocalDate;
    invoke-virtual { v1 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
    invoke-static { v0 }, Lapp/personal/habits/Store;->dayJson(Lapp/personal/habits/Mind$Day;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L30
  :L31
  .line 399
    const-string v0, "journal"
    invoke-virtual { v3, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 400
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  .line 401
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->chips:Ljava/util/TreeMap;
    invoke-virtual { v0 }, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L32
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L33
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lapp/personal/habits/Store;->arr(Ljava/util/Collection;)Lorg/json/JSONArray;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :L32
  :L33
  .line 402
    const-string v0, "chips"
    invoke-virtual { v3, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 403
    const-string v0, "morningAt"
    iget v1, p0, Lapp/personal/habits/Store$Data;->morningAt:I
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "eveningAt"
    iget v2, p0, Lapp/personal/habits/Store$Data;->eveningAt:I
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  .line 404
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 405
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->drills:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L34
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L35
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/time/LocalDate;
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    const-string v6, "from"
    aget-object v7, v0, v12
    invoke-virtual { v7 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "to"
    aget-object v0, v0, v11
    invoke-virtual { v0 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v6, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L34
  :L35
  .line 406
    const-string v0, "drills"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 407
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  .line 408
    iget-object v0, p0, Lapp/personal/habits/Store$Data;->log:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L36
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L37
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Done;
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    const-string v6, "d"
    iget-object v7, v0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
    invoke-virtual { v7 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "t"
    iget-object v7, v0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "l"
    iget-object v0, v0, Lapp/personal/habits/Mind$Done;->list:Ljava/lang/String;
    invoke-virtual { v5, v6, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :L36
  :L37
  .line 409
    const-string v0, "log"
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 410
    const-string v0, "settings"
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
    const-string v2, "weekStart"
    iget-object v5, p0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    invoke-virtual { v5 }, Ljava/time/DayOfWeek;->name()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v2, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "vacations"
    invoke-virtual { v1, v2, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "accent"
    iget-object v4, p0, Lapp/personal/habits/Store$Data;->accent:Ljava/lang/String;
  .line 411
    invoke-virtual { v1, v2, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "dayStart"
    iget v4, p0, Lapp/personal/habits/Store$Data;->dayStart:I
    invoke-virtual { v1, v2, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v1
  .line 410
    invoke-virtual { v3, v0, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 412
    return-object v3
.end method

.method static upgradeColor(II)I
  .registers 6
  .prologue
    const/4 v1, 0
  .line 45
    const/4 v0, 3
    if-ge p1, v0, :L6
    move v0, v1
  :L0
  .line 46
    sget-object v2, Lapp/personal/habits/Store;->OLD_PALETTE:[I
    array-length v2, v2
    if-ge v0, v2, :L6
    sget-object v2, Lapp/personal/habits/Store;->OLD_PALETTE:[I
    aget v2, v2, v0
    if-ne v2, p0, :L4
    sget-object v2, Lapp/personal/habits/Store;->V3_PALETTE:[I
    sget-object v3, Lapp/personal/habits/Store;->OLD_TO_NEW:[I
    aget v0, v3, v0
    aget p0, v2, v0
    move v0, p0
  :L1
  .line 48
    const/4 v2, 4
    if-ge p1, v2, :L3
  :L2
  .line 49
    sget-object v2, Lapp/personal/habits/Store;->V3_PALETTE:[I
    array-length v2, v2
    if-ge v1, v2, :L3
    sget-object v2, Lapp/personal/habits/Store;->V3_PALETTE:[I
    aget v2, v2, v1
    if-ne v2, v0, :L5
    sget-object v0, Lapp/personal/habits/Store;->PALETTE:[I
    aget v0, v0, v1
  :L3
  .line 51
    return v0
  :L4
  .line 46
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
  .line 49
    add-int/lit8 v1, v1, 1
    goto :L2
  :L6
    move v0, p0
    goto :L1
.end method

.method public static declared-synchronized view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
  .catchall { :L0 .. :L2 } :L3
  .registers 3
  .prologue
  .line 238
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
    invoke-static { p0 }, Lapp/personal/habits/Store;->ensure(Landroid/content/Context;)V
  .line 239
    sget-object v0, Lapp/personal/habits/Store;->view:Lapp/personal/habits/Store$Data;
    if-nez v0, :L1
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
    invoke-virtual { v0 }, Lapp/personal/habits/Store$Data;->copy()Lapp/personal/habits/Store$Data;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Store;->view:Lapp/personal/habits/Store$Data;
  :L1
  .line 240
    sget-object v0, Lapp/personal/habits/Store;->view:Lapp/personal/habits/Store$Data;
  :L2
    monitor-exit v1
    return-object v0
  :L3
  .line 238
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method private static write(Landroid/content/SharedPreferences;I)V
  .catchall { :L0 .. :L3 } :L6
  .catch Lorg/json/JSONException; { :L3 .. :L4 } :L5
  .catchall { :L7 .. :L8 } :L6
  .registers 5
  .prologue
  .line 279
    const-class v1, Lapp/personal/habits/Store;
    monitor-enter v1
  :L0
  .line 280
    sget v0, Lapp/personal/habits/Store;->generation:I
    if-eq p1, v0, :L2
    monitor-exit v1
  :L1
  .line 288
    return-void
  :L2
  .line 281
    sget-object v0, Lapp/personal/habits/Store;->cache:Lapp/personal/habits/Store$Data;
  .line 282
    monitor-exit v1
  :L3
  .line 284
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "data"
    invoke-static { v0 }, Lapp/personal/habits/Store;->toJson(Lapp/personal/habits/Store$Data;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v0 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  :L4
    goto :L1
  :L5
  .line 285
    move-exception v0
    goto :L1
  :L6
  .line 282
    move-exception v0
  :L7
    monitor-exit v1
  :L8
    throw v0
.end method
