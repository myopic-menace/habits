.class final Lapp/personal/habits/Glass;
.super Ljava/lang/Object;
.source "Glass.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/Glass$Panel;,
    Lapp/personal/habits/Glass$Orbs;
  }
.end annotation

.field static ACCENT:I = 0

.field final static ACCENTS:[Ljava/lang/String;

.field final static ACCENT_NAMES:[Ljava/lang/String;

.field final static AURORA:[I

.field final static BG:I = -15986144

.field final static BG_BOTTOM:I = -15986144

.field final static BG_TOP:I = -15986144

.field final static BTN_FILL:I = -787540439

.field final static BTN_STROKE:I = 701755383

.field final static CARD_FILL:I = -1004920000

.field final static CARD_STROKE:I = 701755383

.field final static CHIP_FILL:I = -787540439

.field final static CHIP_STROKE:I = 701755383

.field final static CORAL:I = -1070904

.field final static COUNT:I = -2695445

.field final static FAINT:I = 1727067386

.field final static FLAG:I = -4205825

.field final static HAIR:I = 785641463

.field final static MINT:I = -7938869

.field final static ON_FILL:I = -15260098

.field static ORB2:I = 0

.field static ORB3:I = 0

.field final static OUTLINE:I = -1723640720

.field final static SECOND:I = -3484443

.field final static SUB:I = -4273445

.field final static TEXT:I = -985862

.field final static VIOLET:I = -5004056

.field static accentKey:Ljava/lang/String;

.field private static app:Landroid/content/Context;

.method static constructor <clinit>()V
  .registers 8
  .prologue
    const/4 v7, 4
    const/4 v6, 3
    const/4 v5, 2
    const/4 v4, 1
    const/4 v3, 0
  .line 28
    const v0, -5708558
    sput v0, Lapp/personal/habits/Glass;->ACCENT:I
  .line 30
    const v0, -5004056
    sput v0, Lapp/personal/habits/Glass;->ORB2:I
    const v0, -1070904
    sput v0, Lapp/personal/habits/Glass;->ORB3:I
  .line 31
    const-string v0, "cyan"
    sput-object v0, Lapp/personal/habits/Glass;->accentKey:Ljava/lang/String;
  .line 36
    const/4 v0, 7
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "cyan"
    aput-object v1, v0, v3
    const-string v1, "mint"
    aput-object v1, v0, v4
    const-string v1, "violet"
    aput-object v1, v0, v5
    const-string v1, "coral"
    aput-object v1, v0, v6
    const-string v1, "peri"
    aput-object v1, v0, v7
    const/4 v1, 5
    const-string v2, "mono"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "you"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Glass;->ACCENTS:[Ljava/lang/String;
  .line 37
    const/4 v0, 7
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "Aqua"
    aput-object v1, v0, v3
    const-string v1, "Teal"
    aput-object v1, v0, v4
    const-string v1, "Violet"
    aput-object v1, v0, v5
    const-string v1, "Rose"
    aput-object v1, v0, v6
    const-string v1, "Periwinkle"
    aput-object v1, v0, v7
    const/4 v1, 5
    const-string v2, "Ice"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "Material You"
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/Glass;->ACCENT_NAMES:[Ljava/lang/String;
  .line 142
    sget-object v0, Lapp/personal/habits/Pal;->AURORA:[I
    sput-object v0, Lapp/personal/habits/Glass;->AURORA:[I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 113
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static accentColor(Landroid/content/Context;Ljava/lang/String;)I
  .registers 5
  .prologue
    const v0, -5708558
  .line 40
    const/4 v1, -1
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    sparse-switch v2, :L14
  :L0
    packed-switch v1, :L15
  :L1
  .line 49
    return v0
  :L2
  .line 40
    const-string v2, "mint"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 0
    goto :L0
  :L3
    const-string v2, "violet"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 1
    goto :L0
  :L4
    const-string v2, "coral"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 2
    goto :L0
  :L5
    const-string v2, "peri"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 3
    goto :L0
  :L6
    const-string v2, "mono"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 4
    goto :L0
  :L7
    const-string v2, "you"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v1, 5
    goto :L0
  :L8
  .line 41
    const v0, -7938869
    goto :L1
  :L9
  .line 42
    const v0, -5004056
    goto :L1
  :L10
  .line 43
    const v0, -1070904
    goto :L1
  :L11
  .line 44
    const v0, -4205825
    goto :L1
  :L12
  .line 45
    const v0, -2887689
    goto :L1
  :L13
  .line 47
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 31
    if-lt v1, v2, :L1
    const v0, 17170491
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getColor(I)I
    move-result v0
    goto :L1
  .line 40
  :L14
  .sparse-switch
    -816343937 -> :L3
    119839 -> :L7
    3351650 -> :L2
    3357411 -> :L6
    3437292 -> :L5
    94848049 -> :L4
  .end sparse-switch
  :L15
  .packed-switch 0
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method

.method static synthetic access$000()Landroid/content/Context;
  .registers 1
  .prologue
  .line 18
    sget-object v0, Lapp/personal/habits/Glass;->app:Landroid/content/Context;
    return-object v0
.end method

.method static appTheme()I
  .registers 3
  .prologue
  .line 72
    sget-object v1, Lapp/personal/habits/Glass;->accentKey:Ljava/lang/String;
    const/4 v0, -1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    sparse-switch v2, :L14
  :L0
    packed-switch v0, :L15
  .line 79
    const/high16 v0, 32520
  :L1
    return v0
  :L2
  .line 72
    const-string v2, "mint"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 0
    goto :L0
  :L3
    const-string v2, "violet"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
    goto :L0
  :L4
    const-string v2, "coral"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 2
    goto :L0
  :L5
    const-string v2, "peri"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 3
    goto :L0
  :L6
    const-string v2, "mono"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 4
    goto :L0
  :L7
    const-string v2, "you"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 5
    goto :L0
  :L8
  .line 73
    const v0, 2131230722
    goto :L1
  :L9
  .line 74
    const v0, 2131230725
    goto :L1
  :L10
  .line 75
    const v0, 2131230721
    goto :L1
  :L11
  .line 76
    const v0, 2131230724
    goto :L1
  :L12
  .line 77
    const v0, 2131230723
    goto :L1
  :L13
  .line 78
    const v0, 2131230726
    goto :L1
  .line 72
  :L14
  .sparse-switch
    -816343937 -> :L3
    119839 -> :L7
    3351650 -> :L2
    3357411 -> :L6
    3437292 -> :L5
    94848049 -> :L4
  .end sparse-switch
  :L15
  .packed-switch 0
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method

.method static aurora(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
  .registers 4
  .prologue
  .line 146
    invoke-static { p0, p1 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v0
  .line 147
    new-instance v1, Lapp/personal/habits/Glass$1;
    invoke-direct { v1, v0 }, Lapp/personal/habits/Glass$1;-><init>(F)V
    return-object v1
.end method

.method static background()Landroid/graphics/drawable/Drawable;
  .registers 1
  .prologue
  .line 182
    new-instance v0, Lapp/personal/habits/Glass$Orbs;
    invoke-direct { v0 }, Lapp/personal/habits/Glass$Orbs;-><init>()V
    return-object v0
.end method

.method static bar(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
  .registers 8
  .prologue
  .line 138
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const v1, -787540439
    const v2, 701755383
    const/high16 v3, 16256
    invoke-static { p0, v3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    invoke-static { p0, p1 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method

.method static card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .registers 7
  .prologue
  .line 124
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const v1, -1004920000
    const v2, 701755383
    const/high16 v3, 16256
    invoke-static { p0, v3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    const/high16 v4, 16816
    invoke-static { p0, v4 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method

.method static card(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
  .registers 8
  .prologue
  .line 128
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const v1, -1004920000
    const v2, 701755383
    const/high16 v3, 16256
    invoke-static { p0, v3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    invoke-static { p0, p1 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method

.method static dialogTheme()I
  .registers 3
  .prologue
  .line 84
    sget-object v1, Lapp/personal/habits/Glass;->accentKey:Ljava/lang/String;
    const/4 v0, -1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v2
    sparse-switch v2, :L14
  :L0
    packed-switch v0, :L15
  .line 91
    const v0, 2131230727
  :L1
    return v0
  :L2
  .line 84
    const-string v2, "mint"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 0
    goto :L0
  :L3
    const-string v2, "violet"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
    goto :L0
  :L4
    const-string v2, "coral"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 2
    goto :L0
  :L5
    const-string v2, "peri"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 3
    goto :L0
  :L6
    const-string v2, "mono"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 4
    goto :L0
  :L7
    const-string v2, "you"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 5
    goto :L0
  :L8
  .line 85
    const v0, 2131230729
    goto :L1
  :L9
  .line 86
    const v0, 2131230732
    goto :L1
  :L10
  .line 87
    const v0, 2131230728
    goto :L1
  :L11
  .line 88
    const v0, 2131230731
    goto :L1
  :L12
  .line 89
    const v0, 2131230730
    goto :L1
  :L13
  .line 90
    const v0, 2131230733
    goto :L1
  .line 84
  :L14
  .sparse-switch
    -816343937 -> :L3
    119839 -> :L7
    3351650 -> :L2
    3357411 -> :L6
    3437292 -> :L5
    94848049 -> :L4
  .end sparse-switch
  :L15
  .packed-switch 0
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method

.method private static dpf(Landroid/content/Context;F)F
  .registers 3
  .prologue
  .line 116
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    return v0
.end method

.method static init(Landroid/content/Context;)V
  .registers 8
  .prologue
    const v6, -1070904
    const v5, -3884056
    const v4, -6635557
    const v3, -5004056
  .line 55
    sget-object v0, Lapp/personal/habits/Glass;->app:Landroid/content/Context;
    if-nez v0, :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Glass;->app:Landroid/content/Context;
  :L0
  .line 56
    invoke-static { p0 }, Lapp/personal/habits/Store;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  .line 57
    if-nez v0, :L1
    const-string v0, "cyan"
  :L1
  .line 58
    sput-object v0, Lapp/personal/habits/Glass;->accentKey:Ljava/lang/String;
  .line 59
    invoke-static { p0, v0 }, Lapp/personal/habits/Glass;->accentColor(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    sput v1, Lapp/personal/habits/Glass;->ACCENT:I
  .line 60
    const/4 v1, -1
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v2
    sparse-switch v2, :L15
  :L2
    move v0, v1
  :L3
    packed-switch v0, :L16
  .line 66
    sput v3, Lapp/personal/habits/Glass;->ORB2:I
    sput v6, Lapp/personal/habits/Glass;->ORB3:I
  :L4
  .line 68
    return-void
  :L5
  .line 60
    const-string v2, "mint"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 0
    goto :L3
  :L6
    const-string v2, "violet"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 1
    goto :L3
  :L7
    const-string v2, "coral"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 2
    goto :L3
  :L8
    const-string v2, "peri"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 3
    goto :L3
  :L9
    const-string v2, "mono"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 4
    goto :L3
  :L10
  .line 61
    sput v4, Lapp/personal/habits/Glass;->ORB2:I
    sput v3, Lapp/personal/habits/Glass;->ORB3:I
    goto :L4
  :L11
  .line 62
    const v0, -5708558
    sput v0, Lapp/personal/habits/Glass;->ORB2:I
    sput v6, Lapp/personal/habits/Glass;->ORB3:I
    goto :L4
  :L12
  .line 63
    sput v3, Lapp/personal/habits/Glass;->ORB2:I
    const v0, -4205825
    sput v0, Lapp/personal/habits/Glass;->ORB3:I
    goto :L4
  :L13
  .line 64
    const v0, -7938869
    sput v0, Lapp/personal/habits/Glass;->ORB2:I
    sput v5, Lapp/personal/habits/Glass;->ORB3:I
    goto :L4
  :L14
  .line 65
    sput v4, Lapp/personal/habits/Glass;->ORB2:I
    sput v5, Lapp/personal/habits/Glass;->ORB3:I
    goto :L4
  .line 60
  :L15
  .sparse-switch
    -816343937 -> :L6
    3351650 -> :L5
    3357411 -> :L9
    3437292 -> :L8
    94848049 -> :L7
  .end sparse-switch
  :L16
  .packed-switch 0
    :L10
    :L11
    :L12
    :L13
    :L14
  .end packed-switch
.end method

.method static panel(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
  .registers 8
  .prologue
  .line 133
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const v1, -182836416
    const v2, 869527543
    const/high16 v3, 16256
    invoke-static { p0, v3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    invoke-static { p0, p1 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 1
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method

.method static pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
  .registers 10
  .prologue
  .line 173
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const v1, 1061997773
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    invoke-static { p0, p3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 0
    move v1, p1
    move v2, p2
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method

.method static selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
  .registers 9
  .prologue
  .line 178
    new-instance v0, Lapp/personal/habits/Glass$Panel;
    const/16 v1, 56
    invoke-static { p1, v1 }, Lapp/personal/habits/Pal;->alpha(II)I
    move-result v1
    const/16 v2, 160
    invoke-static { p1, v2 }, Lapp/personal/habits/Pal;->alpha(II)I
    move-result v2
    const/high16 v3, 16256
    invoke-static { p0, v3 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v3
    invoke-static { p0, p2 }, Lapp/personal/habits/Glass;->dpf(Landroid/content/Context;F)F
    move-result v4
    const/4 v5, 0
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/Glass$Panel;-><init>(IIFFZ)V
    return-object v0
.end method
