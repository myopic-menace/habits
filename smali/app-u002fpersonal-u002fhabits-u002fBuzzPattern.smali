.class final Lapp/personal/habits/BuzzPattern;
.super Ljava/lang/Object;
.source "BuzzPattern.java"

.field final static COUNT:I = 0

.field final static DONE:I = 3

.field final static FOLLOW:I = 3

.field final static HOLD:I = 1

.field final static IN:I = 0

.field final static NAMES:[Ljava/lang/String;

.field final static NOTES:[Ljava/lang/String;

.field final static OUT:I = 2

.field final static PULSES:I = 1

.field final static SWELL:I = 2

.field final amps:[I

.field final times:[J

.method static constructor <clinit>()V
  .registers 7
  .prologue
    const/4 v6, 4
    const/4 v5, 3
    const/4 v4, 2
    const/4 v3, 1
    const/4 v2, 0
  .line 14
    new-array v0, v6, [Ljava/lang/String;
    const-string v1, "Count"
    aput-object v1, v0, v2
    const-string v1, "Three pulses"
    aput-object v1, v0, v3
    const-string v1, "Swell"
    aput-object v1, v0, v4
    const-string v1, "Follow the breath"
    aput-object v1, v0, v5
    sput-object v0, Lapp/personal/habits/BuzzPattern;->NAMES:[Ljava/lang/String;
  .line 15
    new-array v0, v6, [Ljava/lang/String;
    const-string v1, "In: one long buzz. Hold: two taps. Out: three slow pulses."
    aput-object v1, v0, v2
    const-string v1, "In: three pulses that grow. Out: three that shrink. Hold: two taps."
    aput-object v1, v0, v3
    const-string v1, "In: tap, then a swell. Out: a fade, then a tap. Hold: two taps."
    aput-object v1, v0, v4
    const-string v1, "Buzzes the whole time: a hum that builds as you breathe in, slow fading pulses as you breathe out, still while you hold."
    aput-object v1, v0, v5
    sput-object v0, Lapp/personal/habits/BuzzPattern;->NOTES:[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>([J[I)V
  .registers 3
  .prologue
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    iput-object p1, p0, Lapp/personal/habits/BuzzPattern;->times:[J
  .line 27
    iput-object p2, p0, Lapp/personal/habits/BuzzPattern;->amps:[I
  .line 28
    return-void
.end method

.method private static follow(IFZF)Lapp/personal/habits/BuzzPattern;
  .registers 16
  .prologue
    const-wide/16 v8, 400
    const/4 v11, 1
    const/4 v10, 2
    const/4 v2, 0
  .line 56
    const/16 v0, 400
    const/high16 v1, 17530
    mul-float/2addr v1, p3
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    add-int/lit16 v1, v1, -150
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-long v4, v0
  .line 57
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 58
    if-ne p0, v11, :L2
  .line 59
    new-array v0, v10, [J
    fill-array-data v0, :L11
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
  .line 75
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v0
    mul-int/lit8 v0, v0, 2
    new-array v4, v0, [I
    move v1, v2
  :L1
  .line 76
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L10
    mul-int/lit8 v5, v1, 2
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [J
    aget-wide v6, v0, v2
    long-to-int v0, v6
    aput v0, v4, v5
    mul-int/lit8 v0, v1, 2
    add-int/lit8 v5, v0, 1
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [J
    aget-wide v6, v0, v11
    long-to-int v0, v6
    aput v0, v4, v5
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L2
  .line 60
    if-nez p0, :L6
  .line 61
    if-eqz p2, :L4
  .line 62
    const-wide/16 v0, 2
    const-wide/16 v6, 200
    div-long v6, v4, v6
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
    long-to-int v1, v0
    move v0, v2
  :L3
  .line 63
    if-ge v0, v1, :L0
    new-array v6, v10, [J
    int-to-long v8, v1
    div-long v8, v4, v8
    aput-wide v8, v6, v2
    const/high16 v7, 17239
    add-int/lit8 v8, v0, 1
    int-to-float v8, v8
    mul-float/2addr v7, v8
    int-to-float v8, v1
    div-float/2addr v7, v8
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    add-int/lit8 v7, v7, 40
    int-to-long v8, v7
    aput-wide v8, v6, v11
    invoke-interface { v3, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 65
    const-wide/16 v0, 0
  :L5
    add-long v6, v0, v8
    cmp-long v6, v6, v4
    if-gtz v6, :L0
    new-array v6, v10, [J
    fill-array-data v6, :L12
    invoke-interface { v3, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    new-array v6, v10, [J
    fill-array-data v6, :L13
    invoke-interface { v3, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-long/2addr v0, v8
    goto :L5
  :L6
  .line 68
    const-wide/16 v0, 1
    const-wide/16 v6, 550
    div-long/2addr v4, v6
    invoke-static { v0, v1, v4, v5 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
    long-to-int v4, v0
    move v1, v2
  :L7
  .line 69
    if-ge v1, v4, :L0
  .line 70
    if-eqz p2, :L9
    const/high16 v0, 17279
    const/high16 v5, 17199
    int-to-float v6, v1
    mul-float/2addr v5, v6
    add-int/lit8 v6, v4, -1
    invoke-static { v11, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v5, v6
    sub-float/2addr v0, v5
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  :L8
  .line 71
    new-array v5, v10, [J
    const-wide/16 v6, 170
    aput-wide v6, v5, v2
    int-to-long v6, v0
    aput-wide v6, v5, v11
    invoke-interface { v3, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 72
    new-array v0, v10, [J
    fill-array-data v0, :L14
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 69
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L7
  :L9
  .line 70
    const/16 v0, 255
    goto :L8
  :L10
  .line 77
    array-length v0, v4
    add-int/lit8 v0, v0, 2
    new-array v0, v0, [I
  .line 78
    array-length v1, v4
    invoke-static { v4, v2, v0, v10, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 79
    invoke-static { p2, p1, v0 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    return-object v0
  .line 59
  .line 65
  .line 72
  :L11
  .array-data 8
    60t 0t 0t 0t 0t 0t 0t 0t
    -56t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
  :L12
  .array-data 8
    44t 1t 0t 0t 0t 0t 0t 0t
    -1t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
  :L13
  .array-data 8
    100t 0t 0t 0t 0t 0t 0t 0t
    0t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
  :L14
  .array-data 8
    124t 1t 0t 0t 0t 0t 0t 0t
    0t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
.end method

.method static of(IIIZF)Lapp/personal/habits/BuzzPattern;
  .registers 10
  .prologue
    const/16 v4, 16
    const/4 v3, 3
    const/16 v2, 12
  .line 36
    const/4 v0, 2
    if-lt p2, v0, :L2
    const/high16 v0, 16256
  :L0
  .line 37
    if-ne p1, v3, :L3
    new-array v1, v2, [I
    fill-array-data v1, :L12
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
  :L1
  .line 49
    return-object v0
  :L2
  .line 36
    const v0, 1057803469
    goto :L0
  :L3
  .line 38
    const/4 v1, 1
    if-ne p1, v1, :L4
    if-eq p0, v3, :L4
    const/16 v1, 8
    new-array v1, v1, [I
    fill-array-data v1, :L13
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L4
  .line 39
    packed-switch p0, :L14
  :L5
  .line 49
    if-nez p1, :L11
    new-array v1, v4, [I
    fill-array-data v1, :L15
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L6
  .line 41
    if-nez p1, :L7
    const/4 v1, 4
    new-array v1, v1, [I
    fill-array-data v1, :L16
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L7
  .line 42
    new-array v1, v2, [I
    fill-array-data v1, :L17
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L8
  .line 44
    if-nez p1, :L9
    new-array v1, v2, [I
    fill-array-data v1, :L18
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L9
  .line 45
    new-array v1, v2, [I
    fill-array-data v1, :L19
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L10
  .line 47
    invoke-static { p1, v0, p3, p4 }, Lapp/personal/habits/BuzzPattern;->follow(IFZF)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  :L11
  .line 50
    new-array v1, v4, [I
    fill-array-data v1, :L20
    invoke-static { p3, v0, v1 }, Lapp/personal/habits/BuzzPattern;->p(ZF[I)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    goto :L1
  .line 37
  .line 38
  .line 39
  .line 49
  .line 41
  .line 42
  .line 44
  .line 45
  .line 50
  :L12
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    -116t 0t 0t 0t
    -1t 0t 0t 0t
    120t 0t 0t 0t
    0t 0t 0t 0t
    -116t 0t 0t 0t
    -1t 0t 0t 0t
    120t 0t 0t 0t
    0t 0t 0t 0t
    -116t 0t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L13
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    60t 0t 0t 0t
    -1t 0t 0t 0t
    -116t 0t 0t 0t
    0t 0t 0t 0t
    60t 0t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L14
  .packed-switch 0
    :L6
    :L8
    :L5
    :L10
  .end packed-switch
  :L15
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    50t 0t 0t 0t
    -86t 0t 0t 0t
    110t 0t 0t 0t
    0t 0t 0t 0t
    80t 0t 0t 0t
    60t 0t 0t 0t
    80t 0t 0t 0t
    110t 0t 0t 0t
    80t 0t 0t 0t
    -86t 0t 0t 0t
    80t 0t 0t 0t
    -36t 0t 0t 0t
    -116t 0t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L16
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    -32t 1t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L17
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    -106t 0t 0t 0t
    -1t 0t 0t 0t
    -86t 0t 0t 0t
    0t 0t 0t 0t
    -106t 0t 0t 0t
    -1t 0t 0t 0t
    -86t 0t 0t 0t
    0t 0t 0t 0t
    -106t 0t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L18
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    110t 0t 0t 0t
    120t 0t 0t 0t
    -56t 0t 0t 0t
    0t 0t 0t 0t
    -86t 0t 0t 0t
    -66t 0t 0t 0t
    -56t 0t 0t 0t
    0t 0t 0t 0t
    4t 1t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L19
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    4t 1t 0t 0t
    -1t 0t 0t 0t
    -56t 0t 0t 0t
    0t 0t 0t 0t
    -86t 0t 0t 0t
    -66t 0t 0t 0t
    -56t 0t 0t 0t
    0t 0t 0t 0t
    110t 0t 0t 0t
    120t 0t 0t 0t
  .end array-data
  :L20
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    -116t 0t 0t 0t
    -1t 0t 0t 0t
    80t 0t 0t 0t
    -36t 0t 0t 0t
    80t 0t 0t 0t
    -86t 0t 0t 0t
    80t 0t 0t 0t
    110t 0t 0t 0t
    80t 0t 0t 0t
    60t 0t 0t 0t
    110t 0t 0t 0t
    0t 0t 0t 0t
    50t 0t 0t 0t
    -86t 0t 0t 0t
  .end array-data
.end method

.method static of(IIZ)Lapp/personal/habits/BuzzPattern;
  .registers 5
  .prologue
  .line 31
    const/4 v0, 2
    const/high16 v1, 16512
    invoke-static { v0, p0, p1, p2, v1 }, Lapp/personal/habits/BuzzPattern;->of(IIIZF)Lapp/personal/habits/BuzzPattern;
    move-result-object v0
    return-object v0
.end method

.method private static varargs p(ZF[I)Lapp/personal/habits/BuzzPattern;
  .registers 15
  .prologue
  .line 84
    array-length v0, p2
    div-int/lit8 v3, v0, 2
  .line 85
    new-array v4, v3, [J
  .line 86
    new-array v5, v3, [I
  .line 87
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v3, :L3
  .line 88
    mul-int/lit8 v0, v1, 2
    aget v0, p2, v0
    int-to-long v6, v0
    aput-wide v6, v4, v1
  .line 89
    mul-int/lit8 v0, v1, 2
    add-int/lit8 v0, v0, 1
    aget v0, p2, v0
  .line 90
    if-nez v0, :L2
    const/4 v0, 0
  :L1
    aput v0, v5, v1
  .line 87
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 90
    const/4 v2, 1
    const/16 v6, 255
    int-to-float v0, v0
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-static { v6, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L1
  :L3
  .line 92
    if-eqz p0, :L5
    new-instance v0, Lapp/personal/habits/BuzzPattern;
    invoke-direct { v0, v4, v5 }, Lapp/personal/habits/BuzzPattern;-><init>([J[I)V
  :L4
  .line 104
    return-object v0
  :L5
  .line 94
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 95
    const/4 v1, 0
  .line 96
    const-wide/16 v8, 0
    invoke-static { v8, v9 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-interface { v6, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 97
    const/4 v0, 0
    move v2, v0
  :L6
    if-ge v2, v3, :L11
  .line 98
    aget v0, v5, v2
    if-lez v0, :L9
    const/4 v0, 1
  :L7
  .line 99
    if-ne v0, v1, :L10
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v7, v0, -1
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-interface { v6, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v8
    aget-wide v10, v4, v2
    add-long/2addr v8, v10
    invoke-static { v8, v9 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-interface { v6, v7, v0 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    move v0, v1
  :L8
  .line 97
    add-int/lit8 v2, v2, 1
    move v1, v0
    goto :L6
  :L9
  .line 98
    const/4 v0, 0
    goto :L7
  :L10
  .line 100
    aget-wide v8, v4, v2
    invoke-static { v8, v9 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    invoke-interface { v6, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L8
  :L11
  .line 102
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v0
    new-array v2, v0, [J
  .line 103
    const/4 v0, 0
    move v1, v0
  :L12
    array-length v0, v2
    if-ge v1, v0, :L13
    invoke-interface { v6, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v4
    aput-wide v4, v2, v1
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L12
  :L13
  .line 104
    new-instance v0, Lapp/personal/habits/BuzzPattern;
    const/4 v1, 0
    invoke-direct { v0, v2, v1 }, Lapp/personal/habits/BuzzPattern;-><init>([J[I)V
    goto :L4
.end method

.method pulses()I
  .registers 11
  .prologue
    const-wide/16 v8, 0
    const/4 v5, 1
    const/4 v1, 0
  .line 115
    move v0, v1
    move v2, v1
    move v4, v1
  :L0
  .line 117
    iget-object v3, p0, Lapp/personal/habits/BuzzPattern;->times:[J
    array-length v3, v3
    if-ge v0, v3, :L6
  .line 118
    iget-object v3, p0, Lapp/personal/habits/BuzzPattern;->amps:[I
    if-eqz v3, :L4
    iget-object v3, p0, Lapp/personal/habits/BuzzPattern;->amps:[I
    aget v3, v3, v0
    if-lez v3, :L3
    iget-object v3, p0, Lapp/personal/habits/BuzzPattern;->times:[J
    aget-wide v6, v3, v0
    cmp-long v3, v6, v8
    if-lez v3, :L3
    move v3, v5
  :L1
  .line 119
    if-eqz v3, :L2
    if-nez v2, :L2
    add-int/lit8 v4, v4, 1
  :L2
  .line 117
    add-int/lit8 v0, v0, 1
    move v2, v3
    goto :L0
  :L3
    move v3, v1
  .line 118
    goto :L1
  :L4
    rem-int/lit8 v3, v0, 2
    if-ne v3, v5, :L5
    iget-object v3, p0, Lapp/personal/habits/BuzzPattern;->times:[J
    aget-wide v6, v3, v0
    cmp-long v3, v6, v8
    if-lez v3, :L5
    move v3, v5
    goto :L1
  :L5
    move v3, v1
    goto :L1
  :L6
  .line 122
    return v4
.end method

.method total()J
  .registers 9
  .prologue
  .line 108
    const-wide/16 v2, 0
  .line 109
    iget-object v1, p0, Lapp/personal/habits/BuzzPattern;->times:[J
    array-length v4, v1
    const/4 v0, 0
  :L0
    if-ge v0, v4, :L1
    aget-wide v6, v1, v0
    add-long/2addr v2, v6
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 110
    return-wide v2
.end method
