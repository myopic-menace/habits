.class final Lapp/personal/habits/GlowArt;
.super Ljava/lang/Object;
.source "GlowArt.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/GlowArt$Ribbon;
  }
.end annotation

.field private final static BAND:[I

.field private final static BAND_STOPS:[F

.field final static BASE:I = -15986144

.field private final static BLUR:[F

.field final static CAP_FROM:F = 64.0F

.field final static CAP_FULL:F = 92.0F

.field private final static COS:F = 0.0F

.field final static MAX_LUM:D = 0.0D

.field private final static OPACITY:[F

.field private final static PATHS:[[F

.field private final static RIB:[I

.field private final static RIB_STOPS:[F

.field private final static SIGMA:F = 70.0F

.field private final static SIN:F

.field private final static WIDTH:[F

.method static constructor <clinit>()V
  .registers 9
  .prologue
    const/4 v8, 5
    const-wide/high16 v6, -16364
    const/16 v5, 12
    const/4 v4, 4
  .line 93
    const v0, -5708558
    invoke-static { v0 }, Lapp/personal/habits/GlowArt;->lumOf(I)D
    move-result-wide v0
    const v2, -2695445
    invoke-static { v2 }, Lapp/personal/habits/GlowArt;->lumOf(I)D
    move-result-wide v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v0
    const-wide v2, 4619679907765970534L
    div-double/2addr v0, v2
    const-wide v2, 4574769187679083276L
    add-double/2addr v0, v2
    const-wide v2, 4587366580439587226L
    sub-double/2addr v0, v2
    sput-wide v0, Lapp/personal/habits/GlowArt;->MAX_LUM:D
  .line 121
    new-array v0, v8, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/GlowArt;->BAND:[I
  .line 122
    new-array v0, v8, [F
    fill-array-data v0, :L1
    sput-object v0, Lapp/personal/habits/GlowArt;->BAND_STOPS:[F
  .line 123
    invoke-static { v6, v7 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    double-to-float v0, v0
    sput v0, Lapp/personal/habits/GlowArt;->COS:F
    invoke-static { v6, v7 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    double-to-float v0, v0
    sput v0, Lapp/personal/habits/GlowArt;->SIN:F
  .line 171
    new-array v0, v4, [I
    fill-array-data v0, :L2
    sput-object v0, Lapp/personal/habits/GlowArt;->RIB:[I
  .line 172
    new-array v0, v4, [F
    fill-array-data v0, :L3
    sput-object v0, Lapp/personal/habits/GlowArt;->RIB_STOPS:[F
  .line 174
    new-array v0, v4, [[F
    const/4 v1, 0
    new-array v2, v5, [F
    fill-array-data v2, :L4
    aput-object v2, v0, v1
    const/4 v1, 1
    new-array v2, v5, [F
    fill-array-data v2, :L5
    aput-object v2, v0, v1
    const/4 v1, 2
    new-array v2, v5, [F
    fill-array-data v2, :L6
    aput-object v2, v0, v1
    const/4 v1, 3
    new-array v2, v5, [F
    fill-array-data v2, :L7
    aput-object v2, v0, v1
    sput-object v0, Lapp/personal/habits/GlowArt;->PATHS:[[F
  .line 179
    new-array v0, v4, [F
    fill-array-data v0, :L8
    sput-object v0, Lapp/personal/habits/GlowArt;->WIDTH:[F
    new-array v0, v4, [F
    fill-array-data v0, :L9
    sput-object v0, Lapp/personal/habits/GlowArt;->BLUR:[F
    new-array v0, v4, [F
    fill-array-data v0, :L10
    sput-object v0, Lapp/personal/habits/GlowArt;->OPACITY:[F
    return-void
  .line 121
  .line 122
  .line 171
  .line 172
  .line 174
  .line 179
  :L0
  .array-data 4
    -52t -29t 111t 0t
    -6t -39t -109t 0t
    -1t -56t -77t 0t
    -18t -109t -88t 0t
    -60t -102t -11t 0t
  .end array-data
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 62t
    0t 0t 0t 63t
    0t 0t 64t 63t
    0t 0t -128t 63t
  .end array-data
  :L2
  .array-data 4
    -48t -32t 95t 0t
    -6t -45t -113t 0t
    -16t -116t -97t 0t
    -32t 125t -57t 0t
  .end array-data
  :L3
  .array-data 4
    0t 0t 0t 0t
    102t 102t -26t 62t
    0t 0t 64t 63t
    0t 0t -128t 63t
  .end array-data
  :L4
  .array-data 4
    0t 0t 32t 66t
    0t 0t 102t 67t
    0t 0t -36t 66t
    0t 0t 22t 67t
    0t 0t 22t 67t
    0t 0t 42t 67t
    0t 0t 72t 67t
    0t 0t -66t 66t
    0t 0t -121t 67t
    0t 0t -96t 65t
    0t 0t -96t 67t
    0t 0t 32t -63t
  .end array-data
  :L5
  .array-data 4
    0t 0t -76t 66t
    0t 0t 112t 67t
    0t 0t 22t 67t
    0t 0t 47t 67t
    0t 0t 62t 67t
    0t 0t 57t 67t
    0t 0t 107t 67t
    0t 0t -26t 66t
    0t 0t -111t 67t
    0t 0t 52t 66t
    0t 0t -91t 67t
    0t 0t -56t 65t
  .end array-data
  :L6
  .array-data 4
    0t 0t 112t 66t
    0t 0t 94t 67t
    0t 0t -6t 66t
    0t 0t 22t 67t
    0t 0t 32t 67t
    0t 0t 37t 67t
    0t 0t 80t 67t
    0t 0t -72t 66t
    0t 0t -120t 67t
    0t 0t -112t 65t
    0t 0t -96t 67t
    0t 0t 64t -63t
  .end array-data
  :L7
  .array-data 4
    0t 0t -56t 66t
    0t 0t 108t 67t
    0t 0t 30t 67t
    0t 0t 42t 67t
    0t 0t 68t 67t
    0t 0t 52t 67t
    0t 0t 112t 67t
    0t 0t -32t 66t
    0t 0t -110t 67t
    0t 0t 32t 66t
    0t 0t -91t 67t
    0t 0t -96t 65t
  .end array-data
  :L8
  .array-data 4
    0t 0t 56t 66t
    0t 0t -48t 65t
    -51t -52t -52t 63t
    -102t -103t -103t 63t
  .end array-data
  :L9
  .array-data 4
    0t 0t -128t 65t
    0t 0t -128t 65t
    0t 0t 0t 64t
    0t 0t 0t 64t
  .end array-data
  :L10
  .array-data 4
    -102t -103t 89t 63t
    -102t -103t 25t 63t
    -51t -52t 12t 63t
    -51t -52t -52t 62t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static band(FFFF[F)F
  .registers 13
  .prologue
    const/high16 v7, 17036
    const/high16 v6, 16256
  .line 127
    const/high16 v0, 16128
    mul-float/2addr v0, p2
    sub-float v0, p0, v0
    const v1, 1055286886
    mul-float/2addr v1, p3
    sub-float v1, p1, v1
  .line 128
    sget v2, Lapp/personal/habits/GlowArt;->COS:F
    mul-float/2addr v2, v0
    sget v3, Lapp/personal/habits/GlowArt;->SIN:F
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    neg-float v0, v0
    sget v3, Lapp/personal/habits/GlowArt;->SIN:F
    mul-float/2addr v0, v3
    sget v3, Lapp/personal/habits/GlowArt;->COS:F
    mul-float/2addr v1, v3
    add-float/2addr v0, v1
  .line 129
    const v1, 1061997773
    mul-float/2addr v1, p2
    const v3, 1041865114
    mul-float/2addr v3, p3
  .line 130
    div-float v4, v2, v1
    div-float v5, v2, v1
    mul-float/2addr v4, v5
    sub-float v4, v6, v4
  .line 131
    const v5, 1028443341
    invoke-static { v5, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    float-to-double v4, v4
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    double-to-float v4, v4
    mul-float/2addr v3, v4
  .line 132
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-static { v0, v3, v7 }, Lapp/personal/habits/GlowArt;->cover(FFF)F
    move-result v0
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v3, v1, v7 }, Lapp/personal/habits/GlowArt;->cover(FFF)F
    move-result v3
  .line 133
    const/4 v4, 0
    add-float/2addr v2, v1
    const/high16 v5, 16384
    mul-float/2addr v1, v5
    div-float v1, v2, v1
    invoke-static { v6, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { v4, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 134
    sget-object v2, Lapp/personal/habits/GlowArt;->BAND:[I
    sget-object v4, Lapp/personal/habits/GlowArt;->BAND_STOPS:[F
    invoke-static { v2, v4, v1, p4 }, Lapp/personal/habits/GlowArt;->grad([I[FF[F)V
  .line 135
    mul-float/2addr v0, v3
    return v0
.end method

.method static brightest([I)I
  .registers 10
  .prologue
    const/4 v0, 0
  .line 300
    aget v5, p0, v0
  .line 301
    invoke-static { v5 }, Lapp/personal/habits/GlowArt;->lum(I)D
    move-result-wide v2
  .line 302
    array-length v7, p0
    move v6, v0
  :L0
    if-ge v6, v7, :L2
    aget v4, p0, v6
  .line 303
    invoke-static { v4 }, Lapp/personal/habits/GlowArt;->lum(I)D
    move-result-wide v0
  .line 304
    cmpl-double v8, v0, v2
    if-lez v8, :L3
  :L1
  .line 302
    add-int/lit8 v6, v6, 1
    move-wide v2, v0
    move v5, v4
    goto :L0
  :L2
  .line 306
    return v5
  :L3
    move-wide v0, v2
    move v4, v5
    goto :L1
.end method

.method private static ch(II)F
  .registers 4
  .prologue
  .line 112
    shr-int v0, p0, p1
    and-int/lit16 v0, v0, 255
    int-to-float v0, v0
    const/high16 v1, 17279
    div-float/2addr v0, v1
    return v0
.end method

.method static color(FFFF[Lapp/personal/habits/GlowArt$Ribbon;[Lapp/personal/habits/GlowArt$Ribbon;[F[[F)V
  .registers 34
  .prologue
  .line 48
    const v4, -15788506
    const/16 v5, 16
    invoke-static { v4, v5 }, Lapp/personal/habits/GlowArt;->ch(II)F
    move-result v4
    const v5, -15788506
    const/16 v6, 8
    invoke-static { v5, v6 }, Lapp/personal/habits/GlowArt;->ch(II)F
    move-result v5
    const v6, -15788506
    const/4 v7, 0
    invoke-static { v6, v7 }, Lapp/personal/habits/GlowArt;->ch(II)F
    move-result v6
  .line 50
    sub-float v7, p0, p2
    sub-float v8, p1, p3
    const v9, 1060320051
    mul-float v9, v9, p2
    const v10, 1053609165
    mul-float v10, v10, p3
    invoke-static { v7, v8, v9, v10 }, Lapp/personal/habits/GlowArt;->radial(FFFF)F
    move-result v7
    const v8, 1050253722
    mul-float/2addr v7, v8
  .line 51
    const v8, 1053082821
    sub-float/2addr v8, v4
    mul-float/2addr v8, v7
    add-float/2addr v4, v8
    const v8, 1049924757
    sub-float/2addr v8, v5
    mul-float/2addr v8, v7
    add-float/2addr v5, v8
    const v8, 1057392263
    sub-float/2addr v8, v6
    mul-float/2addr v7, v8
    add-float/2addr v6, v7
  .line 52
    const v7, 1060320051
    mul-float v7, v7, p2
    const v8, 1053609165
    mul-float v8, v8, p3
    move/from16 v0, p0
    move/from16 v1, p1
    invoke-static { v0, v1, v7, v8 }, Lapp/personal/habits/GlowArt;->radial(FFFF)F
    move-result v7
    const v8, 1050253722
    mul-float/2addr v7, v8
  .line 53
    const v8, 1049661585
    sub-float/2addr v8, v4
    mul-float/2addr v8, v7
    add-float/2addr v4, v8
    const v8, 1056240885
    sub-float/2addr v8, v5
    mul-float/2addr v8, v7
    add-float/2addr v5, v8
    const v8, 1057787021
    sub-float/2addr v8, v6
    mul-float/2addr v7, v8
    add-float/2addr v6, v7
  .line 55
    const/4 v7, 0
    aget-object v7, p7, v7
  .line 56
    move/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    invoke-static { v0, v1, v2, v3, v7 }, Lapp/personal/habits/GlowArt;->band(FFFF[F)F
    move-result v8
    const/high16 v9, 16000
    mul-float/2addr v8, v9
  .line 57
    const/4 v9, 0
    aget v9, v7, v9
    mul-float/2addr v9, v8
    const/high16 v10, 16256
    sub-float/2addr v10, v4
    mul-float/2addr v9, v10
    add-float v13, v4, v9
    const/4 v4, 1
    aget v4, v7, v4
    mul-float/2addr v4, v8
    const/high16 v9, 16256
    sub-float/2addr v9, v5
    mul-float/2addr v4, v9
    add-float v14, v5, v4
    const/4 v4, 2
    aget v4, v7, v4
    mul-float/2addr v4, v8
    const/high16 v5, 16256
    sub-float/2addr v5, v6
    mul-float/2addr v4, v5
    add-float v15, v6, v4
  .line 59
    const/4 v4, 1
    aget-object v8, p7, v4
  .line 60
    const/4 v12, 0
    const/4 v11, 0
    const/4 v10, 0
  .line 61
    const v7, 1057803469
    const/4 v4, 2
    aget-object v9, p7, v4
    move-object/from16 v4, p4
    move/from16 v5, p0
    move/from16 v6, p1
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/GlowArt;->layer([Lapp/personal/habits/GlowArt$Ribbon;FFF[F[F)Z
    move-result v4
    if-eqz v4, :L0
    const/4 v4, 0
    aget v6, v8, v4
    const/4 v4, 1
    aget v5, v8, v4
    const/4 v4, 2
    aget v4, v8, v4
    move v10, v4
    move v11, v5
    move v12, v6
  :L0
  .line 62
    const v7, 1055286886
    const/4 v4, 2
    aget-object v9, p7, v4
    move-object/from16 v4, p5
    move/from16 v5, p0
    move/from16 v6, p1
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/GlowArt;->layer([Lapp/personal/habits/GlowArt$Ribbon;FFF[F[F)Z
    move-result v4
    if-eqz v4, :L1
  .line 63
    const/4 v4, 0
    aget v4, v8, v4
    const/high16 v5, 16256
    sub-float/2addr v5, v12
    mul-float/2addr v4, v5
    add-float/2addr v12, v4
    const/4 v4, 1
    aget v4, v8, v4
    const/high16 v5, 16256
    sub-float/2addr v5, v11
    mul-float/2addr v4, v5
    add-float/2addr v11, v4
    const/4 v4, 2
    aget v4, v8, v4
    const/high16 v5, 16256
    sub-float/2addr v5, v10
    mul-float/2addr v4, v5
    add-float/2addr v10, v4
  :L1
  .line 67
    const/high16 v6, 16256
  .line 68
    const/high16 v4, 17024
    cmpg-float v4, p1, v4
    if-gtz v4, :L6
    const/4 v4, 0
  :L2
  .line 69
    const/4 v5, 0
    cmpl-float v5, v4, v5
    if-lez v5, :L9
    const/4 v5, 0
    cmpl-float v5, v12, v5
    if-gtz v5, :L3
    const/4 v5, 0
    cmpl-float v5, v11, v5
    if-gtz v5, :L3
    const/4 v5, 0
    cmpl-float v5, v10, v5
    if-lez v5, :L9
  :L3
  .line 70
    invoke-static { v13, v14, v15 }, Lapp/personal/habits/GlowArt;->lumF(FFF)D
    move-result-wide v8
    const/high16 v5, 16256
    sub-float/2addr v5, v13
    mul-float/2addr v5, v12
    add-float/2addr v5, v13
    const/high16 v7, 16256
    sub-float/2addr v7, v14
    mul-float/2addr v7, v11
    add-float/2addr v7, v14
    const/high16 v16, 16256
    sub-float v16, v16, v15
    mul-float v16, v16, v10
    add-float v16, v16, v15
    move/from16 v0, v16
    invoke-static { v5, v7, v0 }, Lapp/personal/habits/GlowArt;->lumF(FFF)D
    move-result-wide v16
  .line 71
    cmpl-double v5, v16, v8
    if-lez v5, :L9
  .line 73
    const-wide/16 v18, 0
    sget-wide v20, Lapp/personal/habits/GlowArt;->MAX_LUM:D
    sub-double v20, v20, v8
    invoke-static/range { v18 .. v21 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v18
  .line 74
    const-wide/high16 v20, 16368
    sub-double v22, v16, v8
    move-wide/from16 v0, v22
    neg-double v0, v0
    move-wide/from16 v22, v0
    const-wide v24, 4517329193108106637L
    move-wide/from16 v0, v24
    move-wide/from16 v2, v18
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v24
    div-double v22, v22, v24
    invoke-static/range { v22 .. v23 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v22
    sub-double v20, v20, v22
    mul-double v18, v18, v20
    add-double v8, v8, v18
  .line 75
    sub-double v8, v8, v16
    float-to-double v4, v4
    mul-double/2addr v4, v8
    add-double v8, v16, v4
  .line 76
    cmpg-double v4, v8, v16
    if-gez v4, :L9
  .line 77
    const/4 v6, 0
    const/high16 v4, 16256
  .line 78
    const/4 v5, 0
    move v7, v5
  :L4
    const/16 v5, 14
    if-ge v7, v5, :L9
  .line 79
    add-float v5, v6, v4
    const/high16 v16, 16384
    div-float v5, v5, v16
  .line 80
    mul-float v16, v5, v12
    const/high16 v17, 16256
    sub-float v17, v17, v13
    mul-float v16, v16, v17
    add-float v16, v16, v13
    mul-float v17, v5, v11
    const/high16 v18, 16256
    sub-float v18, v18, v14
    mul-float v17, v17, v18
    add-float v17, v17, v14
    mul-float v18, v5, v10
    const/high16 v19, 16256
    sub-float v19, v19, v15
    mul-float v18, v18, v19
    add-float v18, v18, v15
    invoke-static/range { v16 .. v18 }, Lapp/personal/habits/GlowArt;->lumF(FFF)D
    move-result-wide v16
  .line 81
    cmpl-double v16, v16, v8
    if-lez v16, :L8
    move v4, v5
  :L5
  .line 78
    add-int/lit8 v5, v7, 1
    move v7, v5
    goto :L4
  :L6
  .line 68
    const/high16 v4, 17080
    cmpl-float v4, p1, v4
    if-ltz v4, :L7
    const/high16 v4, 16256
    goto/16 :L2
  :L7
    const/high16 v4, 17024
    sub-float v4, p1, v4
    const/high16 v5, 16864
    div-float/2addr v4, v5
    invoke-static { v4 }, Lapp/personal/habits/GlowArt;->smooth(F)F
    move-result v4
    goto/16 :L2
  :L8
    move v6, v5
  .line 81
    goto :L5
  :L9
  .line 87
    const/4 v4, 0
    mul-float v5, v6, v12
    const/high16 v7, 16256
    sub-float/2addr v7, v13
    mul-float/2addr v5, v7
    add-float/2addr v5, v13
    aput v5, p6, v4
    const/4 v4, 1
    mul-float v5, v6, v11
    const/high16 v7, 16256
    sub-float/2addr v7, v14
    mul-float/2addr v5, v7
    add-float/2addr v5, v14
    aput v5, p6, v4
    const/4 v4, 2
    mul-float v5, v6, v10
    const/high16 v6, 16256
    sub-float/2addr v6, v15
    mul-float/2addr v5, v6
    add-float/2addr v5, v15
    aput v5, p6, v4
  .line 88
    return-void
.end method

.method static contrast(II)D
  .registers 10
  .prologue
    const-wide v6, 4587366580439587226L
  .line 282
    invoke-static { p0 }, Lapp/personal/habits/GlowArt;->lum(I)D
    move-result-wide v0
    invoke-static { p1 }, Lapp/personal/habits/GlowArt;->lum(I)D
    move-result-wide v2
  .line 283
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v4
    add-double/2addr v4, v6
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v0
    add-double/2addr v0, v6
    div-double v0, v4, v0
    return-wide v0
.end method

.method static cover(FFF)F
  .registers 5
  .prologue
  .line 140
    sub-float v0, p1, p0
    div-float/2addr v0, p2
    invoke-static { v0 }, Lapp/personal/habits/GlowArt;->phi(F)F
    move-result v0
    neg-float v1, p1
    sub-float/2addr v1, p0
    div-float/2addr v1, p2
    invoke-static { v1 }, Lapp/personal/habits/GlowArt;->phi(F)F
    move-result v1
    sub-float/2addr v0, v1
    return v0
.end method

.method private static dist([FFF)F
  .registers 13
  .prologue
    const/4 v3, 0
  .line 257
    const v1, 2139095039
  .line 258
    const/4 v0, 0
  :L0
    add-int/lit8 v2, v0, 3
    array-length v4, p0
    if-ge v2, v4, :L3
  .line 259
    aget v4, p0, v0
    add-int/lit8 v2, v0, 1
    aget v5, p0, v2
    add-int/lit8 v2, v0, 2
    aget v2, p0, v2
    add-int/lit8 v6, v0, 3
    aget v6, p0, v6
  .line 260
    sub-float v7, v2, v4
    sub-float/2addr v6, v5
  .line 261
    mul-float v2, v7, v7
    mul-float v8, v6, v6
    add-float/2addr v2, v8
  .line 262
    cmpl-float v8, v2, v3
    if-nez v8, :L2
    move v2, v3
  :L1
  .line 263
    const/high16 v8, 16256
    invoke-static { v8, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v3, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 264
    mul-float/2addr v7, v2
    add-float/2addr v4, v7
    sub-float/2addr v4, p1
    mul-float/2addr v2, v6
    add-float/2addr v2, v5
    sub-float/2addr v2, p2
  .line 265
    mul-float/2addr v4, v4
    mul-float/2addr v2, v2
    add-float/2addr v2, v4
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 258
    add-int/lit8 v0, v0, 2
    goto :L0
  :L2
  .line 262
    sub-float v8, p1, v4
    mul-float/2addr v8, v7
    sub-float v9, p2, v5
    mul-float/2addr v9, v6
    add-float/2addr v8, v9
    div-float v2, v8, v2
    goto :L1
  :L3
  .line 267
    float-to-double v0, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method private static erf(F)F
  .registers 7
  .prologue
    const/high16 v1, 16256
  .line 149
    const/4 v0, 0
    cmpg-float v0, p0, v0
    if-gez v0, :L1
    const/high16 v0, -16512
  :L0
  .line 150
    invoke-static { p0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 151
    const v3, 1051179525
    mul-float/2addr v3, v2
    add-float/2addr v3, v1
    div-float v3, v1, v3
  .line 152
    const v4, 1065868322
    mul-float/2addr v4, v3
    const v5, 1069154531
    sub-float/2addr v4, v5
    mul-float/2addr v4, v3
    const v5, 1068888291
    add-float/2addr v4, v5
    mul-float/2addr v4, v3
    const v5, 1049733518
    sub-float/2addr v4, v5
    mul-float/2addr v4, v3
    const v5, 1048738054
    add-float/2addr v4, v5
    mul-float/2addr v3, v4
    neg-float v4, v2
    mul-float/2addr v2, v4
    float-to-double v4, v2
  .line 153
    invoke-static { v4, v5 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v4
    double-to-float v2, v4
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
  .line 154
    mul-float/2addr v0, v1
    return v0
  :L1
    move v0, v1
  .line 149
    goto :L0
.end method

.method private static grad([I[FF[F)V
  .registers 11
  .prologue
    const/4 v1, 0
    const/high16 v6, 17279
  .line 158
    move v0, v1
  :L0
  .line 159
    array-length v2, p1
    add-int/lit8 v2, v2, -2
    if-ge v0, v2, :L1
    add-int/lit8 v2, v0, 1
    aget v2, p1, v2
    cmpl-float v2, p2, v2
    if-lez v2, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 160
    aget v2, p1, v0
    sub-float v2, p2, v2
    add-int/lit8 v3, v0, 1
    aget v3, p1, v3
    aget v4, p1, v0
    sub-float/2addr v3, v4
    div-float/2addr v2, v3
  .line 161
    const/4 v3, 0
    const/high16 v4, 16256
    invoke-static { v4, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v3, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  :L2
  .line 162
    const/4 v3, 3
    if-ge v1, v3, :L3
  .line 163
    mul-int/lit8 v3, v1, 8
    rsub-int/lit8 v3, v3, 16
  .line 164
    aget v4, p0, v0
    shr-int/2addr v4, v3
    and-int/lit16 v4, v4, 255
    int-to-float v4, v4
    div-float/2addr v4, v6
    add-int/lit8 v5, v0, 1
    aget v5, p0, v5
    shr-int v3, v5, v3
    and-int/lit16 v3, v3, 255
    int-to-float v3, v3
    div-float/2addr v3, v6
  .line 165
    sub-float/2addr v3, v4
    mul-float/2addr v3, v2
    add-float/2addr v3, v4
    aput v3, p3, v1
  .line 162
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 167
    return-void
.end method

.method private static layer([Lapp/personal/habits/GlowArt$Ribbon;FFF[F[F)Z
  .registers 20
  .prologue
  .line 234
    const/4 v6, 0
    const/4 v5, 0
    const/4 v4, 0
    const/4 v3, 0
  .line 235
    const/4 v2, 0
  .line 236
    array-length v8, p0
    const/4 v1, 0
    move v7, v1
  :L0
    if-ge v7, v8, :L5
    aget-object v9, p0, v7
  .line 237
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->l:F
    cmpg-float v1, p1, v1
    if-ltz v1, :L6
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->r:F
    cmpl-float v1, p1, v1
    if-gtz v1, :L6
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->t:F
    cmpg-float v1, p2, v1
    if-ltz v1, :L6
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->b:F
    cmpl-float v1, p2, v1
    if-lez v1, :L2
    move v1, v2
  :L1
  .line 236
    add-int/lit8 v7, v7, 1
    move v2, v1
    goto :L0
  :L2
  .line 238
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->x0:F
    sub-float v1, p1, v1
    iget v10, v9, Lapp/personal/habits/GlowArt$Ribbon;->sx:F
    div-float v10, v1, v10
    iget v1, v9, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    sub-float v1, p2, v1
    iget v11, v9, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    div-float/2addr v1, v11
  .line 239
    iget-boolean v11, v9, Lapp/personal/habits/GlowArt$Ribbon;->flip:Z
    if-eqz v11, :L3
    const/high16 v11, 17264
    sub-float v1, v11, v1
  :L3
  .line 240
    iget-object v11, v9, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    invoke-static { v11, v10, v1 }, Lapp/personal/habits/GlowArt;->dist([FFF)F
    move-result v11
  .line 241
    iget v12, v9, Lapp/personal/habits/GlowArt$Ribbon;->width:F
    const/high16 v13, 16384
    div-float/2addr v12, v13
    iget v13, v9, Lapp/personal/habits/GlowArt$Ribbon;->blur:F
    invoke-static { v11, v12, v13 }, Lapp/personal/habits/GlowArt;->cover(FFF)F
    move-result v11
    iget v12, v9, Lapp/personal/habits/GlowArt$Ribbon;->opacity:F
    mul-float/2addr v11, v12
  .line 242
    const v12, 953267991
    cmpg-float v12, v11, v12
    if-gez v12, :L4
    move v1, v2
    goto :L1
  :L4
  .line 243
    iget v2, v9, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
    sub-float v2, v10, v2
    iget v10, v9, Lapp/personal/habits/GlowArt$Ribbon;->maxX:F
    iget v12, v9, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
    sub-float/2addr v10, v12
    div-float/2addr v2, v10
    iget v10, v9, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    sub-float/2addr v1, v10
    iget v10, v9, Lapp/personal/habits/GlowArt$Ribbon;->maxY:F
    iget v9, v9, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    sub-float v9, v10, v9
    div-float/2addr v1, v9
  .line 244
    const/4 v9, 0
    const/high16 v10, 16256
    const/high16 v12, 16256
    add-float/2addr v2, v12
    sub-float v1, v2, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    invoke-static { v10, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    invoke-static { v9, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 245
    sget-object v2, Lapp/personal/habits/GlowArt;->RIB:[I
    sget-object v9, Lapp/personal/habits/GlowArt;->RIB_STOPS:[F
    move-object/from16 v0, p5
    invoke-static { v2, v9, v1, v0 }, Lapp/personal/habits/GlowArt;->grad([I[FF[F)V
  .line 246
    const/4 v1, 0
    aget v1, p5, v1
    mul-float/2addr v1, v11
    const/high16 v2, 16256
    sub-float/2addr v2, v11
    mul-float/2addr v2, v6
    add-float v6, v1, v2
  .line 247
    const/4 v1, 1
    aget v1, p5, v1
    mul-float/2addr v1, v11
    const/high16 v2, 16256
    sub-float/2addr v2, v11
    mul-float/2addr v2, v5
    add-float v5, v1, v2
  .line 248
    const/4 v1, 2
    aget v1, p5, v1
    mul-float/2addr v1, v11
    const/high16 v2, 16256
    sub-float/2addr v2, v11
    mul-float/2addr v2, v4
    add-float v4, v1, v2
  .line 249
    const/high16 v1, 16256
    sub-float/2addr v1, v11
    mul-float/2addr v1, v3
    add-float v2, v11, v1
  .line 250
    const/4 v1, 1
    move v3, v2
    goto/16 :L1
  :L5
  .line 252
    const/4 v1, 0
    mul-float v3, v6, p3
    aput v3, p4, v1
    const/4 v1, 1
    mul-float v3, v5, p3
    aput v3, p4, v1
    const/4 v1, 2
    mul-float v3, v4, p3
    aput v3, p4, v1
  .line 253
    return v2
  :L6
    move v1, v2
    goto/16 :L1
.end method

.method private static lin(D)D
  .registers 6
  .prologue
  .line 104
    const-wide v0, 4585821665623414051L
    cmpg-double v0, p0, v0
    if-gtz v0, :L1
    const-wide v0, 4623462931452961751L
    div-double v0, p0, v0
  :L0
    return-wide v0
  :L1
    const-wide v0, 4588087156379966505L
    add-double/2addr v0, p0
    const-wide v2, 4607430116779522785L
    div-double/2addr v0, v2
    const-wide v2, 4612586738352862003L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    goto :L0
.end method

.method static lum(I)D
  .registers 10
  .prologue
    const/4 v8, 3
    const/4 v3, 0
  .line 273
    new-array v4, v8, [D
    move v2, v3
  :L0
  .line 274
    if-ge v2, v8, :L3
  .line 275
    mul-int/lit8 v0, v2, 8
    rsub-int/lit8 v0, v0, 16
    shr-int v0, p0, v0
    and-int/lit16 v0, v0, 255
    int-to-double v0, v0
    const-wide v6, 4643176031446892544L
    div-double/2addr v0, v6
  .line 276
    const-wide v6, 4585821665623414051L
    cmpg-double v5, v0, v6
    if-gtz v5, :L2
    const-wide v6, 4623462931452961751L
    div-double/2addr v0, v6
  :L1
    aput-wide v0, v4, v2
  .line 274
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L2
  .line 276
    const-wide v6, 4588087156379966505L
    add-double/2addr v0, v6
    const-wide v6, 4607430116779522785L
    div-double/2addr v0, v6
    const-wide v6, 4612586738352862003L
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    goto :L1
  :L3
  .line 278
    const-wide v0, 4596827742536767164L
    aget-wide v2, v4, v3
    mul-double/2addr v0, v2
    const-wide v2, 4604617168452267173L
    const/4 v5, 1
    aget-wide v6, v4, v5
    mul-double/2addr v2, v6
    add-double/2addr v0, v2
    const-wide v2, 4589866978952703325L
    const/4 v5, 2
    aget-wide v4, v4, v5
    mul-double/2addr v2, v4
    add-double/2addr v0, v2
    return-wide v0
.end method

.method static lumF(FFF)D
  .registers 9
  .prologue
  .line 108
    const-wide v0, 4596827742536767164L
    float-to-double v2, p0
    invoke-static { v2, v3 }, Lapp/personal/habits/GlowArt;->lin(D)D
    move-result-wide v2
    mul-double/2addr v0, v2
    const-wide v2, 4604617168452267173L
    float-to-double v4, p1
    invoke-static { v4, v5 }, Lapp/personal/habits/GlowArt;->lin(D)D
    move-result-wide v4
    mul-double/2addr v2, v4
    add-double/2addr v0, v2
    const-wide v2, 4589866978952703325L
    float-to-double v4, p2
    invoke-static { v4, v5 }, Lapp/personal/habits/GlowArt;->lin(D)D
    move-result-wide v4
    mul-double/2addr v2, v4
    add-double/2addr v0, v2
    return-wide v0
.end method

.method private static lumOf(I)D
  .registers 5
  .prologue
    const/high16 v3, 17279
  .line 96
    shr-int/lit8 v0, p0, 16
    and-int/lit16 v0, v0, 255
    int-to-float v0, v0
    div-float/2addr v0, v3
    shr-int/lit8 v1, p0, 8
    and-int/lit16 v1, v1, 255
    int-to-float v1, v1
    div-float/2addr v1, v3
    and-int/lit16 v2, p0, 255
    int-to-float v2, v2
    div-float/2addr v2, v3
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/GlowArt;->lumF(FFF)D
    move-result-wide v0
    return-wide v0
.end method

.method static over(II)I
  .registers 9
  .prologue
  .line 288
    ushr-int/lit8 v0, p0, 24
    and-int/lit16 v0, v0, 255
    int-to-float v0, v0
    const/high16 v1, 17279
    div-float v2, v0, v1
  .line 289
    const/high16 v1, -256
  .line 290
    const/4 v0, 0
  :L0
    const/4 v3, 3
    if-ge v0, v3, :L1
  .line 291
    mul-int/lit8 v3, v0, 8
    rsub-int/lit8 v3, v3, 16
  .line 292
    shr-int v4, p0, v3
    and-int/lit16 v4, v4, 255
    int-to-float v4, v4
    shr-int v5, p1, v3
    and-int/lit16 v5, v5, 255
    int-to-float v5, v5
  .line 293
    mul-float/2addr v4, v2
    const/high16 v6, 16256
    sub-float/2addr v6, v2
    mul-float/2addr v5, v6
    add-float/2addr v4, v5
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    shl-int v3, v4, v3
    or-int/2addr v1, v3
  .line 290
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 295
    return v1
.end method

.method private static phi(F)F
  .registers 4
  .prologue
  .line 144
    const/high16 v0, 16128
    const/high16 v1, 16256
    const v2, 1068827891
    div-float v2, p0, v2
    invoke-static { v2 }, Lapp/personal/habits/GlowArt;->erf(F)F
    move-result v2
    add-float/2addr v1, v2
    mul-float/2addr v0, v1
    return v0
.end method

.method private static q(FLjava/util/Random;)I
  .registers 6
  .prologue
    const/16 v0, 255
  .line 42
    const/high16 v1, 17279
    mul-float/2addr v1, p0
    invoke-virtual { p1 }, Ljava/util/Random;->nextFloat()F
    move-result v2
    const/high16 v3, 16128
    sub-float/2addr v2, v3
    const v3, 1063675494
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 43
    if-gez v1, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    if-gt v1, v0, :L0
    move v0, v1
    goto :L0
.end method

.method private static radial(FFFF)F
  .registers 8
  .prologue
  .line 117
    div-float v0, p0, p2
    div-float v1, p0, p2
    mul-float/2addr v0, v1
    div-float v1, p1, p3
    div-float v2, p1, p3
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
  .line 118
    const/4 v1, 0
    const/high16 v2, 16256
    const v3, 1060655596
    div-float/2addr v0, v3
    sub-float v0, v2, v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
.end method

.method static render(IIF)[I
  .registers 4
  .prologue
  .line 17
    const/4 v0, 1
    invoke-static { p0, p1, p2, v0 }, Lapp/personal/habits/GlowArt;->render(IIFZ)[I
    move-result-object v0
    return-object v0
.end method

.method static render(IIFZ)[I
  .registers 22
  .prologue
  .line 22
    move/from16 v0, p0
    int-to-float v2, v0
    div-float v4, v2, p2
    move/from16 v0, p1
    int-to-float v2, v0
    div-float v5, v2, p2
  .line 23
    mul-int v2, p0, p1
    new-array v12, v2, [I
  .line 24
    const/4 v2, 3
    new-array v8, v2, [F
  .line 25
    const/4 v2, 3
    new-array v9, v2, [[F
    const/4 v2, 0
    const/4 v3, 3
    new-array v3, v3, [F
    aput-object v3, v9, v2
    const/4 v2, 1
    const/4 v3, 3
    new-array v3, v3, [F
    aput-object v3, v9, v2
    const/4 v2, 2
    const/4 v3, 3
    new-array v3, v3, [F
    aput-object v3, v9, v2
  .line 26
    if-eqz p3, :L4
    const/4 v2, 0
    invoke-static { v2, v4, v5 }, Lapp/personal/habits/GlowArt;->ribbons(ZFF)[Lapp/personal/habits/GlowArt$Ribbon;
    move-result-object v6
  :L0
    if-eqz p3, :L5
    const/4 v2, 1
    invoke-static { v2, v4, v5 }, Lapp/personal/habits/GlowArt;->ribbons(ZFF)[Lapp/personal/habits/GlowArt$Ribbon;
    move-result-object v7
  :L1
  .line 27
    new-instance v13, Ljava/util/Random;
    const-wide/16 v2, 11
    invoke-direct { v13, v2, v3 }, Ljava/util/Random;-><init>(J)V
  .line 28
    const/4 v2, 0
    move v11, v2
  :L2
    move/from16 v0, p1
    if-ge v11, v0, :L7
  .line 29
    int-to-float v2, v11
    const/high16 v3, 16128
    add-float/2addr v2, v3
    div-float v3, v2, p2
  .line 30
    const/4 v2, 0
    move v10, v2
  :L3
    move/from16 v0, p0
    if-ge v10, v0, :L6
  .line 31
    int-to-float v2, v10
    const/high16 v14, 16128
    add-float/2addr v2, v14
    div-float v2, v2, p2
  .line 32
    invoke-static/range { v2 .. v9 }, Lapp/personal/habits/GlowArt;->color(FFFF[Lapp/personal/habits/GlowArt$Ribbon;[Lapp/personal/habits/GlowArt$Ribbon;[F[[F)V
  .line 33
    const/4 v2, 0
    aget v2, v8, v2
    invoke-static { v2, v13 }, Lapp/personal/habits/GlowArt;->q(FLjava/util/Random;)I
    move-result v2
    const/4 v14, 1
    aget v14, v8, v14
    invoke-static { v14, v13 }, Lapp/personal/habits/GlowArt;->q(FLjava/util/Random;)I
    move-result v14
    const/4 v15, 2
    aget v15, v8, v15
    invoke-static { v15, v13 }, Lapp/personal/habits/GlowArt;->q(FLjava/util/Random;)I
    move-result v15
  .line 34
    mul-int v16, v11, p0
    add-int v16, v16, v10
    const/high16 v17, -256
    shl-int/lit8 v2, v2, 16
    or-int v2, v2, v17
    shl-int/lit8 v14, v14, 8
    or-int/2addr v2, v14
    or-int/2addr v2, v15
    aput v2, v12, v16
  .line 30
    add-int/lit8 v2, v10, 1
    move v10, v2
    goto :L3
  :L4
  .line 26
    const/4 v2, 0
    new-array v6, v2, [Lapp/personal/habits/GlowArt$Ribbon;
    goto :L0
  :L5
    const/4 v2, 0
    new-array v7, v2, [Lapp/personal/habits/GlowArt$Ribbon;
    goto :L1
  :L6
  .line 28
    add-int/lit8 v2, v11, 1
    move v11, v2
    goto :L2
  :L7
  .line 37
    return-object v12
.end method

.method private static ribbons(ZFF)[Lapp/personal/habits/GlowArt$Ribbon;
  .registers 20
  .prologue
  .line 193
    sget-object v0, Lapp/personal/habits/GlowArt;->PATHS:[[F
    array-length v0, v0
    new-array v5, v0, [Lapp/personal/habits/GlowArt$Ribbon;
  .line 194
    const/4 v0, 0
  :L0
    sget-object v1, Lapp/personal/habits/GlowArt;->PATHS:[[F
    array-length v1, v1
    if-ge v0, v1, :L13
  .line 195
    sget-object v1, Lapp/personal/habits/GlowArt;->PATHS:[[F
    aget-object v6, v1, v0
  .line 196
    new-instance v7, Lapp/personal/habits/GlowArt$Ribbon;
    invoke-direct { v7 }, Lapp/personal/habits/GlowArt$Ribbon;-><init>()V
  .line 197
    const/16 v8, 24
  .line 198
    const/16 v1, 98
    new-array v1, v1, [F
    iput-object v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
  .line 199
    const/high16 v1, 16384
    const/4 v2, 6
    aget v2, v6, v2
    mul-float/2addr v1, v2
    const/4 v2, 4
    aget v2, v6, v2
    sub-float v9, v1, v2
    const/high16 v1, 16384
    const/4 v2, 7
    aget v2, v6, v2
    mul-float/2addr v1, v2
    const/4 v2, 5
    aget v2, v6, v2
    sub-float v10, v1, v2
  .line 200
    const/4 v2, 0
  .line 201
    const/4 v1, 0
    move v3, v1
    move v4, v2
  :L1
    const/16 v1, 48
    if-gt v3, v1, :L6
  .line 202
    if-gt v3, v8, :L4
  .line 203
    const/16 v1, 8
    new-array v1, v1, [F
    const/4 v2, 0
    const/4 v11, 0
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 1
    const/4 v11, 1
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 2
    const/4 v11, 2
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 3
    const/4 v11, 3
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 4
    const/4 v11, 4
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 5
    const/4 v11, 5
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 6
    const/4 v11, 6
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 7
    const/4 v11, 7
    aget v11, v6, v11
    aput v11, v1, v2
    move-object v2, v1
  :L2
  .line 205
    if-gt v3, v8, :L5
    int-to-float v1, v3
    int-to-float v11, v8
    div-float/2addr v1, v11
  :L3
  .line 206
    const/high16 v11, 16256
    sub-float/2addr v11, v1
  .line 207
    iget-object v12, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    add-int/lit8 v13, v4, 1
    mul-float v14, v11, v11
    mul-float/2addr v14, v11
    const/4 v15, 0
    aget v15, v2, v15
    mul-float/2addr v14, v15
    const/high16 v15, 16448
    mul-float/2addr v15, v11
    mul-float/2addr v15, v11
    mul-float/2addr v15, v1
    const/16 v16, 2
    aget v16, v2, v16
    mul-float v15, v15, v16
    add-float/2addr v14, v15
    const/high16 v15, 16448
    mul-float/2addr v15, v11
    mul-float/2addr v15, v1
    mul-float/2addr v15, v1
    const/16 v16, 4
    aget v16, v2, v16
    mul-float v15, v15, v16
    add-float/2addr v14, v15
    mul-float v15, v1, v1
    mul-float/2addr v15, v1
    const/16 v16, 6
    aget v16, v2, v16
    mul-float v15, v15, v16
    add-float/2addr v14, v15
    aput v14, v12, v4
  .line 208
    iget-object v12, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    add-int/lit8 v4, v13, 1
    mul-float v14, v11, v11
    mul-float/2addr v14, v11
    const/4 v15, 1
    aget v15, v2, v15
    mul-float/2addr v14, v15
    const/high16 v15, 16448
    mul-float/2addr v15, v11
    mul-float/2addr v15, v11
    mul-float/2addr v15, v1
    const/16 v16, 3
    aget v16, v2, v16
    mul-float v15, v15, v16
    add-float/2addr v14, v15
    const/high16 v15, 16448
    mul-float/2addr v11, v15
    mul-float/2addr v11, v1
    mul-float/2addr v11, v1
    const/4 v15, 5
    aget v15, v2, v15
    mul-float/2addr v11, v15
    add-float/2addr v11, v14
    mul-float v14, v1, v1
    mul-float/2addr v1, v14
    const/4 v14, 7
    aget v2, v2, v14
    mul-float/2addr v1, v2
    add-float/2addr v1, v11
    aput v1, v12, v13
  .line 201
    add-int/lit8 v1, v3, 1
    move v3, v1
    goto/16 :L1
  :L4
  .line 204
    const/16 v1, 8
    new-array v1, v1, [F
    const/4 v2, 0
    const/4 v11, 6
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 1
    const/4 v11, 7
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 2
    aput v9, v1, v2
    const/4 v2, 3
    aput v10, v1, v2
    const/4 v2, 4
    const/16 v11, 8
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 5
    const/16 v11, 9
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 6
    const/16 v11, 10
    aget v11, v6, v11
    aput v11, v1, v2
    const/4 v2, 7
    const/16 v11, 11
    aget v11, v6, v11
    aput v11, v1, v2
    move-object v2, v1
    goto/16 :L2
  :L5
  .line 205
    sub-int v1, v3, v8
    int-to-float v1, v1
    int-to-float v11, v8
    div-float/2addr v1, v11
    goto/16 :L3
  :L6
  .line 210
    const v1, 2139095039
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
  .line 211
    const v1, -8388609
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxY:F
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxX:F
  .line 212
    const/4 v1, 0
  :L7
    iget-object v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    array-length v2, v2
    if-ge v1, v2, :L8
  .line 213
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
    iget-object v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    aget v3, v3, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxX:F
    iget-object v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    aget v3, v3, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxX:F
  .line 214
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    iget-object v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    add-int/lit8 v4, v1, 1
    aget v3, v3, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxY:F
    iget-object v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->pts:[F
    add-int/lit8 v4, v1, 1
    aget v3, v3, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxY:F
  .line 212
    add-int/lit8 v1, v1, 2
    goto :L7
  :L8
  .line 216
    sget-object v1, Lapp/personal/habits/GlowArt;->WIDTH:[F
    aget v1, v1, v0
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->width:F
  .line 217
    sget-object v1, Lapp/personal/habits/GlowArt;->BLUR:[F
    aget v1, v1, v0
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->blur:F
  .line 218
    sget-object v1, Lapp/personal/habits/GlowArt;->OPACITY:[F
    aget v1, v1, v0
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->opacity:F
  .line 219
    if-eqz p0, :L11
    const/high16 v1, -15840
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->x0:F
    const/high16 v1, 16880
    add-float v1, v1, p2
    const/high16 v2, 17254
    sub-float/2addr v1, v2
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    const/high16 v1, 16256
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->sx:F
    const v1, 1064654165
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    const/4 v1, 1
    iput-boolean v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->flip:Z
  :L9
  .line 221
    iget v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->width:F
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/high16 v2, 16480
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->blur:F
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
  .line 222
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->minX:F
    sub-float/2addr v2, v1
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxX:F
    add-float/2addr v3, v1
    iget v4, v7, Lapp/personal/habits/GlowArt$Ribbon;->minY:F
    sub-float/2addr v4, v1
    iget v6, v7, Lapp/personal/habits/GlowArt$Ribbon;->maxY:F
    add-float/2addr v1, v6
  .line 223
    iget v6, v7, Lapp/personal/habits/GlowArt$Ribbon;->x0:F
    iget v8, v7, Lapp/personal/habits/GlowArt$Ribbon;->sx:F
    mul-float/2addr v2, v8
    add-float/2addr v2, v6
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->l:F
  .line 224
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->x0:F
    iget v6, v7, Lapp/personal/habits/GlowArt$Ribbon;->sx:F
    mul-float/2addr v3, v6
    add-float/2addr v2, v3
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->r:F
  .line 225
    iget-boolean v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->flip:Z
    if-eqz v2, :L12
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    const/high16 v3, 17264
    sub-float v1, v3, v1
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    mul-float/2addr v1, v3
    add-float/2addr v1, v2
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->t:F
    iget v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    const/high16 v2, 17264
    sub-float/2addr v2, v4
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->b:F
  :L10
  .line 227
    aput-object v7, v5, v0
  .line 194
    add-int/lit8 v0, v0, 1
    goto/16 :L0
  :L11
  .line 220
    const/high16 v1, 16800
    add-float v1, v1, p1
    const/high16 v2, 17317
    sub-float/2addr v1, v2
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->x0:F
    const/high16 v1, -15888
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    const v1, 1066192077
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->sx:F
    const/high16 v1, 16272
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    const/4 v1, 0
    iput-boolean v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->flip:Z
    goto :L9
  :L12
  .line 226
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    mul-float/2addr v3, v4
    add-float/2addr v2, v3
    iput v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->t:F
    iget v2, v7, Lapp/personal/habits/GlowArt$Ribbon;->y0:F
    iget v3, v7, Lapp/personal/habits/GlowArt$Ribbon;->sy:F
    mul-float/2addr v1, v3
    add-float/2addr v1, v2
    iput v1, v7, Lapp/personal/habits/GlowArt$Ribbon;->b:F
    goto :L10
  :L13
  .line 229
    return-object v5
.end method

.method private static smooth(F)F
  .registers 4
  .prologue
  .line 100
    mul-float v0, p0, p0
    const/high16 v1, 16448
    const/high16 v2, 16384
    mul-float/2addr v2, p0
    sub-float/2addr v1, v2
    mul-float/2addr v0, v1
    return v0
.end method
