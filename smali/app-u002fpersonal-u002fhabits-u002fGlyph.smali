.class final Lapp/personal/habits/Glyph;
.super Ljava/lang/Object;
.source "Glyph.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Glyph$Span;,
    Lapp/personal/habits/Glyph$Text;
  }
.end annotation

.field final static BELL:Ljava/lang/String; = "\ue002"

.field final static CHECK:Ljava/lang/String; = "\ue00b"

.field final static DICE:Ljava/lang/String; = "\ue00c"

.field private final static FIRST:C = '\ue001'

.field final static FLAG:Ljava/lang/String; = "\ue004"

.field final static FLAME:Ljava/lang/String; = "\ue001"

.field private final static ICONS:[Ljava/lang/String;

.field final static MOON:Ljava/lang/String; = "\ue008"

.field final static PAUSE:Ljava/lang/String; = "\ue00d"

.field final static PENCIL:Ljava/lang/String; = "\ue00e"

.field final static PLAY:Ljava/lang/String; = "\ue006"

.field final static REPEAT:Ljava/lang/String; = "\ue003"

.field final static STAR:Ljava/lang/String; = "\ue009"

.field final static SUN:Ljava/lang/String; = "\ue007"

.field final static SWORD:Ljava/lang/String; = "\ue005"

.field final static WARN:Ljava/lang/String; = "\ue00a"

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 23
    const/16 v0, 14
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "flame"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "bell"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "repeat"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "flag"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "sword"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "player-play"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "sun"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "moon"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "star"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "alert-triangle"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "check"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "dice-5"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "player-pause"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "pencil"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Glyph;->ICONS:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static has(Ljava/lang/CharSequence;)Z
  .registers 4
  .prologue
    const/4 v1, 0
  .line 32
    if-nez p0, :L1
  :L0
  .line 34
    return v1
  :L1
    move v0, v1
  :L2
  .line 33
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v0, v2, :L0
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lapp/personal/habits/Glyph;->marker(C)Z
    move-result v2
    if-eqz v2, :L3
    const/4 v1, 1
    goto :L0
  :L3
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method private static marker(C)Z
  .registers 3
  .prologue
    const v1, 57345
  .line 28
    if-lt p0, v1, :L1
    sget-object v0, Lapp/personal/habits/Glyph;->ICONS:[Ljava/lang/String;
    array-length v0, v0
    add-int/2addr v0, v1
    if-ge p0, v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static plain(Ljava/lang/CharSequence;)Ljava/lang/String;
  .registers 5
  .prologue
  .line 39
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 40
    const/4 v0, 0
  :L0
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v0, v2, :L3
  .line 41
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
  .line 42
    invoke-static { v2 }, Lapp/personal/habits/Glyph;->marker(C)Z
    move-result v3
    if-eqz v3, :L2
  .line 43
    add-int/lit8 v2, v0, 1
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ge v2, v3, :L1
    add-int/lit8 v2, v0, 1
    invoke-interface { p0, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    const/16 v3, 32
    if-ne v2, v3, :L1
    add-int/lit8 v0, v0, 1
  :L1
  .line 40
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 46
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L1
  :L3
  .line 48
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static rich(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 8
  .prologue
  .line 53
    new-instance v2, Landroid/text/SpannableStringBuilder;
    invoke-direct { v2, p1 }, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V
  .line 54
    const/4 v0, 0
    move v1, v0
  :L0
    invoke-virtual { v2 }, Landroid/text/SpannableStringBuilder;->length()I
    move-result v0
    if-ge v1, v0, :L4
  .line 55
    invoke-virtual { v2, v1 }, Landroid/text/SpannableStringBuilder;->charAt(I)C
    move-result v0
  .line 56
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->marker(C)Z
    move-result v3
    if-nez v3, :L2
  :L1
  .line 54
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 57
    new-instance v3, Lapp/personal/habits/Glyph$Span;
    sget-object v4, Lapp/personal/habits/Glyph;->ICONS:[Ljava/lang/String;
    const v5, 57345
    sub-int/2addr v0, v5
    aget-object v0, v4, v0
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/Glyph$Span;-><init>(Landroid/content/Context;Ljava/lang/String;)V
  .line 58
    add-int/lit8 v0, v1, 1
    const-class v4, Landroid/text/style/ForegroundColorSpan;
    invoke-virtual { v2, v1, v0, v4 }, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/text/style/ForegroundColorSpan;
  .line 59
    array-length v4, v0
    if-lez v4, :L3
  .line 60
    const/4 v4, 1
    iput-boolean v4, v3, Lapp/personal/habits/Glyph$Span;->fixed:Z
  .line 61
    array-length v4, v0
    add-int/lit8 v4, v4, -1
    aget-object v0, v0, v4
    invoke-virtual { v0 }, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I
    move-result v0
    iput v0, v3, Lapp/personal/habits/Glyph$Span;->color:I
  :L3
  .line 63
    add-int/lit8 v0, v1, 1
    const/16 v4, 33
    invoke-virtual { v2, v3, v1, v0, v4 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    goto :L1
  :L4
  .line 65
    return-object v2
.end method
