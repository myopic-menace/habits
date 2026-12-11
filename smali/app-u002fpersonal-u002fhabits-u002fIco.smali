.class final Lapp/personal/habits/Ico;
.super Ljava/lang/Object;
.source "Ico.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Ico$Entry;
  }
.end annotation

.field final static SUGGESTED:[Ljava/lang/String;

.field private static all:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Ico$Entry;",
      ">;"
    }
  .end annotation
.end field

.field private final static ids:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/String;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 26
    const/16 v0, 120
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "droplet"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "glass-full"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "bottle"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "coffee"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "cup"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "pill"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "pills"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "vaccine"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "heart"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "heartbeat"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "run"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "walk"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "bike"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "swimming"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "yoga"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "barbell"
    aput-object v2, v0, v1
    const/16 v1, 16
    const-string v2, "stretching"
    aput-object v2, v0, v1
    const/16 v1, 17
    const-string v2, "treadmill"
    aput-object v2, v0, v1
    const/16 v1, 18
    const-string v2, "trekking"
    aput-object v2, v0, v1
    const/16 v1, 19
    const-string v2, "shoe"
    aput-object v2, v0, v1
    const/16 v1, 20
    const-string v2, "book"
    aput-object v2, v0, v1
    const/16 v1, 21
    const-string v2, "book-2"
    aput-object v2, v0, v1
    const/16 v1, 22
    const-string v2, "notebook"
    aput-object v2, v0, v1
    const/16 v1, 23
    const-string v2, "pencil"
    aput-object v2, v0, v1
    const/16 v1, 24
    const-string v2, "brain"
    aput-object v2, v0, v1
    const/16 v1, 25
    const-string v2, "school"
    aput-object v2, v0, v1
    const/16 v1, 26
    const-string v2, "flask"
    aput-object v2, v0, v1
    const/16 v1, 27
    const-string v2, "atom"
    aput-object v2, v0, v1
    const/16 v1, 28
    const-string v2, "language"
    aput-object v2, v0, v1
    const/16 v1, 29
    const-string v2, "code"
    aput-object v2, v0, v1
    const/16 v1, 30
    const-string v2, "bed"
    aput-object v2, v0, v1
    const/16 v1, 31
    const-string v2, "zzz"
    aput-object v2, v0, v1
    const/16 v1, 32
    const-string v2, "moon"
    aput-object v2, v0, v1
    const/16 v1, 33
    const-string v2, "sun"
    aput-object v2, v0, v1
    const/16 v1, 34
    const-string v2, "alarm"
    aput-object v2, v0, v1
    const/16 v1, 35
    const-string v2, "clock"
    aput-object v2, v0, v1
    const/16 v1, 36
    const-string v2, "hourglass"
    aput-object v2, v0, v1
    const/16 v1, 37
    const-string v2, "stopwatch"
    aput-object v2, v0, v1
    const/16 v1, 38
    const-string v2, "calendar-check"
    aput-object v2, v0, v1
    const/16 v1, 39
    const-string v2, "target"
    aput-object v2, v0, v1
    const/16 v1, 40
    const-string v2, "apple"
    aput-object v2, v0, v1
    const/16 v1, 41
    const-string v2, "carrot"
    aput-object v2, v0, v1
    const/16 v1, 42
    const-string v2, "salad"
    aput-object v2, v0, v1
    const/16 v1, 43
    const-string v2, "leaf"
    aput-object v2, v0, v1
    const/16 v1, 44
    const-string v2, "egg"
    aput-object v2, v0, v1
    const/16 v1, 45
    const-string v2, "milk"
    aput-object v2, v0, v1
    const/16 v1, 46
    const-string v2, "fish"
    aput-object v2, v0, v1
    const/16 v1, 47
    const-string v2, "meat-off"
    aput-object v2, v0, v1
    const/16 v1, 48
    const-string v2, "cookie"
    aput-object v2, v0, v1
    const/16 v1, 49
    const-string v2, "candy-off"
    aput-object v2, v0, v1
    const/16 v1, 50
    const-string v2, "smoking-no"
    aput-object v2, v0, v1
    const/16 v1, 51
    const-string v2, "beer"
    aput-object v2, v0, v1
    const/16 v1, 52
    const-string v2, "device-mobile-off"
    aput-object v2, v0, v1
    const/16 v1, 53
    const-string v2, "device-tv-off"
    aput-object v2, v0, v1
    const/16 v1, 54
    const-string v2, "device-gamepad-2"
    aput-object v2, v0, v1
    const/16 v1, 55
    const-string v2, "phone-off"
    aput-object v2, v0, v1
    const/16 v1, 56
    const-string v2, "mood-smile"
    aput-object v2, v0, v1
    const/16 v1, 57
    const-string v2, "pray"
    aput-object v2, v0, v1
    const/16 v1, 58
    const-string v2, "sparkles"
    aput-object v2, v0, v1
    const/16 v1, 59
    const-string v2, "flame"
    aput-object v2, v0, v1
    const/16 v1, 60
    const-string v2, "dental"
    aput-object v2, v0, v1
    const/16 v1, 61
    const-string v2, "brush"
    aput-object v2, v0, v1
    const/16 v1, 62
    const-string v2, "bath"
    aput-object v2, v0, v1
    const/16 v1, 63
    const-string v2, "wash"
    aput-object v2, v0, v1
    const/16 v1, 64
    const-string v2, "scissors"
    aput-object v2, v0, v1
    const/16 v1, 65
    const-string v2, "spray"
    aput-object v2, v0, v1
    const/16 v1, 66
    const-string v2, "plant"
    aput-object v2, v0, v1
    const/16 v1, 67
    const-string v2, "seedling"
    aput-object v2, v0, v1
    const/16 v1, 68
    const-string v2, "flower"
    aput-object v2, v0, v1
    const/16 v1, 69
    const-string v2, "tree"
    aput-object v2, v0, v1
    const/16 v1, 70
    const-string v2, "cat"
    aput-object v2, v0, v1
    const/16 v1, 71
    const-string v2, "paw"
    aput-object v2, v0, v1
    const/16 v1, 72
    const-string v2, "dog"
    aput-object v2, v0, v1
    const/16 v1, 73
    const-string v2, "home"
    aput-object v2, v0, v1
    const/16 v1, 74
    const-string v2, "bucket"
    aput-object v2, v0, v1
    const/16 v1, 75
    const-string v2, "vacuum-cleaner"
    aput-object v2, v0, v1
    const/16 v1, 76
    const-string v2, "wash-machine"
    aput-object v2, v0, v1
    const/16 v1, 77
    const-string v2, "ironing"
    aput-object v2, v0, v1
    const/16 v1, 78
    const-string v2, "trash"
    aput-object v2, v0, v1
    const/16 v1, 79
    const-string v2, "recycle"
    aput-object v2, v0, v1
    const/16 v1, 80
    const-string v2, "shopping-cart"
    aput-object v2, v0, v1
    const/16 v1, 81
    const-string v2, "basket"
    aput-object v2, v0, v1
    const/16 v1, 82
    const-string v2, "cash"
    aput-object v2, v0, v1
    const/16 v1, 83
    const-string v2, "coin"
    aput-object v2, v0, v1
    const/16 v1, 84
    const-string v2, "pig-money"
    aput-object v2, v0, v1
    const/16 v1, 85
    const-string v2, "wallet"
    aput-object v2, v0, v1
    const/16 v1, 86
    const-string v2, "receipt"
    aput-object v2, v0, v1
    const/16 v1, 87
    const-string v2, "briefcase"
    aput-object v2, v0, v1
    const/16 v1, 88
    const-string v2, "car"
    aput-object v2, v0, v1
    const/16 v1, 89
    const-string v2, "gas-station"
    aput-object v2, v0, v1
    const/16 v1, 90
    const-string v2, "music"
    aput-object v2, v0, v1
    const/16 v1, 91
    const-string v2, "headphones"
    aput-object v2, v0, v1
    const/16 v1, 92
    const-string v2, "microphone"
    aput-object v2, v0, v1
    const/16 v1, 93
    const-string v2, "piano"
    aput-object v2, v0, v1
    const/16 v1, 94
    const-string v2, "palette"
    aput-object v2, v0, v1
    const/16 v1, 95
    const-string v2, "camera"
    aput-object v2, v0, v1
    const/16 v1, 96
    const-string v2, "puzzle"
    aput-object v2, v0, v1
    const/16 v1, 97
    const-string v2, "chess"
    aput-object v2, v0, v1
    const/16 v1, 98
    const-string v2, "device-gamepad"
    aput-object v2, v0, v1
    const/16 v1, 99
    const-string v2, "device-desktop"
    aput-object v2, v0, v1
    const/16 v1, 100
    const-string v2, "military-rank"
    aput-object v2, v0, v1
    const/16 v1, 101
    const-string v2, "medal"
    aput-object v2, v0, v1
    const/16 v1, 102
    const-string v2, "trophy"
    aput-object v2, v0, v1
    const/16 v1, 103
    const-string v2, "star"
    aput-object v2, v0, v1
    const/16 v1, 104
    const-string v2, "flag"
    aput-object v2, v0, v1
    const/16 v1, 105
    const-string v2, "rocket"
    aput-object v2, v0, v1
    const/16 v1, 106
    const-string v2, "shield"
    aput-object v2, v0, v1
    const/16 v1, 107
    const-string v2, "first-aid-kit"
    aput-object v2, v0, v1
    const/16 v1, 108
    const-string v2, "stethoscope"
    aput-object v2, v0, v1
    const/16 v1, 109
    const-string v2, "thermometer"
    aput-object v2, v0, v1
    const/16 v1, 110
    const-string v2, "messages"
    aput-object v2, v0, v1
    const/16 v1, 111
    const-string v2, "phone"
    aput-object v2, v0, v1
    const/16 v1, 112
    const-string v2, "mail"
    aput-object v2, v0, v1
    const/16 v1, 113
    const-string v2, "users"
    aput-object v2, v0, v1
    const/16 v1, 114
    const-string v2, "gift"
    aput-object v2, v0, v1
    const/16 v1, 115
    const-string v2, "plane"
    aput-object v2, v0, v1
    const/16 v1, 116
    const-string v2, "map"
    aput-object v2, v0, v1
    const/16 v1, 117
    const-string v2, "mountain"
    aput-object v2, v0, v1
    const/16 v1, 118
    const-string v2, "tent"
    aput-object v2, v0, v1
    const/16 v1, 119
    const-string v2, "beach"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Ico;->SUGGESTED:[Ljava/lang/String;
  .line 41
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lapp/personal/habits/Ico;->ids:Ljava/util/HashMap;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static declared-synchronized all(Landroid/content/Context;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      ")",
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/Ico$Entry;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L11
  .catchall { :L2 .. :L3 } :L11
  .catch Ljava/lang/Exception; { :L3 .. :L7 } :L8
  .catchall { :L3 .. :L7 } :L11
  .catchall { :L9 .. :L10 } :L11
  .catch Ljava/lang/Exception; { :L12 .. :L15 } :L8
  .catchall { :L12 .. :L15 } :L11
  .registers 11
  .prologue
    const/4 v9, 2
    const/4 v8, 1
  .line 76
    const-class v3, Lapp/personal/habits/Ico;
    monitor-enter v3
  :L0
    sget-object v0, Lapp/personal/habits/Ico;->all:Ljava/util/List;
    if-eqz v0, :L2
    sget-object v0, Lapp/personal/habits/Ico;->all:Ljava/util/List;
  :L1
  .line 92
    monitor-exit v3
    return-object v0
  :L2
  .line 77
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L3
  .line 79
    new-instance v4, Ljava/io/BufferedReader;
    new-instance v1, Ljava/io/InputStreamReader;
  .line 80
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const/high16 v5, 32518
    invoke-virtual { v2, v5 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object v2
    const-string v5, "UTF-8"
    invoke-direct { v1, v2, v5 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v4, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L4
  .line 82
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L14
  .line 83
    const-string v2, "\t"
    const/4 v5, -1
    invoke-virtual { v1, v2, v5 }, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v5
  .line 84
    array-length v1, v5
    if-lt v1, v8, :L4
    const/4 v1, 0
    aget-object v1, v5, v1
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
  .line 85
    new-instance v6, Lapp/personal/habits/Ico$Entry;
    const/4 v1, 0
    aget-object v7, v5, v1
    array-length v1, v5
    if-le v1, v8, :L12
    const/4 v1, 1
    aget-object v1, v5, v1
    move-object v2, v1
  :L5
    array-length v1, v5
    if-le v1, v9, :L13
    const/4 v1, 2
    aget-object v1, v5, v1
  :L6
    invoke-direct { v6, v7, v2, v1 }, Lapp/personal/habits/Ico$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface { v0, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L7
    goto :L4
  :L8
  .line 88
    move-exception v1
  :L9
  .line 91
    sput-object v0, Lapp/personal/habits/Ico;->all:Ljava/util/List;
  :L10
    goto :L1
  :L11
  .line 76
    move-exception v0
    monitor-exit v3
    throw v0
  :L12
  .line 85
    const-string v1, ""
    move-object v2, v1
    goto :L5
  :L13
    const-string v1, ""
    goto :L6
  :L14
  .line 87
    invoke-virtual { v4 }, Ljava/io/BufferedReader;->close()V
  :L15
    goto :L9
.end method

.method static get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
  .registers 5
  .prologue
    const/4 v0, 0
  .line 57
    invoke-static { p0, p1 }, Lapp/personal/habits/Ico;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
  .line 58
    if-nez v1, :L1
  :L0
  .line 63
    return-object v0
  :L1
  .line 59
    invoke-virtual { p0, v1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 60
    if-eqz v1, :L0
  .line 61
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 62
    invoke-virtual { v0, p2 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
    goto :L0
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;)I
  .registers 6
  .prologue
  .line 47
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 53
    return v0
  :L2
  .line 48
    sget-object v0, Lapp/personal/habits/Ico;->ids:Ljava/util/HashMap;
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 49
    if-nez v0, :L3
  .line 50
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "ti_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 45
    const/16 v3, 95
    invoke-virtual { p1, v2, v3 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
  .line 51
    sget-object v1, Lapp/personal/habits/Ico;->ids:Ljava/util/HashMap;
    invoke-virtual { v1, p1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
  .line 53
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L1
.end method

.method static search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 10
  .prologue
  .line 97
    if-nez p1, :L3
    const-string v0, ""
    move-object v1, v0
  :L0
  .line 98
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 99
    new-instance v3, Ljava/util/HashSet;
    invoke-direct { v3 }, Ljava/util/HashSet;-><init>()V
  .line 100
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L8
  .line 101
    sget-object v1, Lapp/personal/habits/Ico;->SUGGESTED:[Ljava/lang/String;
    array-length v4, v1
    const/4 v0, 0
  :L1
    if-ge v0, v4, :L4
    aget-object v5, v1, v0
    invoke-static { p0, v5 }, Lapp/personal/habits/Ico;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v6
    if-eqz v6, :L2
    invoke-virtual { v3, v5 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L2
    invoke-interface { v2, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
  .line 97
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    move-object v1, v0
    goto :L0
  :L4
  .line 102
    invoke-static { p0 }, Lapp/personal/habits/Ico;->all(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Ico$Entry;
    iget-object v4, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L5
    iget-object v0, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L5
  :L6
    move-object v0, v2
  :L7
  .line 114
    return-object v0
  :L8
  .line 105
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 106
    invoke-static { p0 }, Lapp/personal/habits/Ico;->all(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L9
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L12
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Ico$Entry;
  .line 107
    iget-object v6, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-virtual { v6, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :L10
  .line 108
    iget-object v6, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-virtual { v3, v6 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L9
    iget-object v0, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L9
  :L10
  .line 109
    iget-object v6, v0, Lapp/personal/habits/Ico$Entry;->tags:Ljava/lang/String;
    invoke-virtual { v6, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L11
    iget-object v6, v0, Lapp/personal/habits/Ico$Entry;->category:Ljava/lang/String;
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v6, v7 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v6, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :L9
  :L11
  .line 110
    iget-object v6, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-virtual { v3, v6 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L9
    iget-object v0, v0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
    invoke-interface { v4, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L9
  :L12
  .line 113
    invoke-interface { v2, v4 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    move-object v0, v2
  .line 114
    goto :L7
.end method

.method static view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
  .registers 7
  .prologue
  .line 67
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 68
    invoke-static { p0, p1, p2 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 69
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 70
    int-to-float v1, p3
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
  .line 71
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 72
    return-object v0
.end method
