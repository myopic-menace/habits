.class public final enum Lapp/personal/habits/Repeat;
.super Ljava/lang/Enum;
.source "Repeat.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lapp/personal/habits/Repeat;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lapp/personal/habits/Repeat;

.field public final static enum DAYS:Lapp/personal/habits/Repeat;

.field public final static enum MONTHS:Lapp/personal/habits/Repeat;

.field public final static enum MONTH_DAYS:Lapp/personal/habits/Repeat;

.field public final static enum NONE:Lapp/personal/habits/Repeat;

.field public final static enum QUARTER:Lapp/personal/habits/Repeat;

.field public final static enum WEEKDAYS:Lapp/personal/habits/Repeat;

.field public final static enum WEEKS:Lapp/personal/habits/Repeat;

.field public final static enum YEAR:Lapp/personal/habits/Repeat;

.field public final static enum YEARS:Lapp/personal/habits/Repeat;

.method private static synthetic $values()[Lapp/personal/habits/Repeat;
  .registers 3
  .prologue
  .line 3
    const/16 v0, 9
    new-array v0, v0, [Lapp/personal/habits/Repeat;
    const/4 v1, 0
    sget-object v2, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 3
    sget-object v2, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 4
    sget-object v2, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 5
    sget-object v2, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 6
    sget-object v2, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/4 v1, 7
    sget-object v2, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    const/16 v1, 8
    sget-object v2, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 4
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "NONE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "DAYS"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "WEEKS"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "MONTHS"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "YEARS"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "WEEKDAYS"
    const/4 v2, 5
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "MONTH_DAYS"
    const/4 v2, 6
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "QUARTER"
    const/4 v2, 7
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    new-instance v0, Lapp/personal/habits/Repeat;
    const-string v1, "YEAR"
    const/16 v2, 8
    invoke-direct { v0, v1, v2 }, Lapp/personal/habits/Repeat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
  .line 3
    invoke-static { }, Lapp/personal/habits/Repeat;->$values()[Lapp/personal/habits/Repeat;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/Repeat;->$VALUES:[Lapp/personal/habits/Repeat;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 3
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lapp/personal/habits/Repeat;
  .registers 2
  .prologue
  .line 3
    const-class v0, Lapp/personal/habits/Repeat;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Repeat;
    return-object v0
.end method

.method public static values()[Lapp/personal/habits/Repeat;
  .registers 1
  .prologue
  .line 3
    sget-object v0, Lapp/personal/habits/Repeat;->$VALUES:[Lapp/personal/habits/Repeat;
    invoke-virtual { v0 }, [Lapp/personal/habits/Repeat;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lapp/personal/habits/Repeat;
    return-object v0
.end method

.method public calendar()Z
  .registers 2
  .prologue
  .line 11
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
    if-ne p0, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public interval()Z
  .registers 2
  .prologue
  .line 7
    sget-object v0, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    if-eq p0, v0, :L0
    sget-object v0, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    if-ne p0, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
