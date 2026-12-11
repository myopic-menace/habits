.class public final Lapp/personal/habits/Pal;
.super Ljava/lang/Object;
.source "Pal.java"

.field public final static AQUA:I = -5708558

.field public final static AURORA:[I

.field public final static BASE:I = -15261386

.field public final static BOTTOM:I = -13619890

.field public final static CARD:I = -14275003

.field public final static DIVIDER:I = -12364693

.field public final static HIGHLIGHT:I = -11839100

.field public final static ICE:I = -2887689

.field public final static INK:I = -15260098

.field public final static LAVENDER:I = -3884056

.field public final static LINK:I = -5710603

.field public final static MIST:I = -6051147

.field public final static MUTED:I = -6838852

.field public final static PERI:I = -4205825

.field public final static RAISED:I = -13220508

.field public final static ROSE:I = -1070904

.field public final static SECOND:I = -3484443

.field public final static SKY:I = -6635557

.field public final static TEAL:I = -7938869

.field public final static TEXT:I = -985862

.field public final static TOP:I = -14404278

.field public final static VIOLET:I = -5004056

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 19
    const/4 v0, 3
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lapp/personal/habits/Pal;->AURORA:[I
    return-void
  :L0
  .array-data 4
    -52t -29t 111t -1t
    -6t -39t -109t -1t
    -1t -56t -77t -1t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static alpha(II)I
  .registers 4
  .prologue
  .line 22
    const v0, 16777215
    and-int/2addr v0, p0
    shl-int/lit8 v1, p1, 24
    or-int/2addr v0, v1
    return v0
.end method
