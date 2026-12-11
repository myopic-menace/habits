.class synthetic Lapp/personal/habits/Todo$1;
.super Ljava/lang/Object;
.source "Todo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Todo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$app$personal$habits$Repeat:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L16
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L15
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L14
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L13
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L12
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L11
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L9
  .registers 3
  .prologue
  .line 122
    invoke-static { }, Lapp/personal/habits/Repeat;->values()[Lapp/personal/habits/Repeat;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
  :L0
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sget-object v0, Lapp/personal/habits/Todo$1;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L8
    return-void
  :L9
    move-exception v0
    goto :L8
  :L10
    move-exception v0
    goto :L7
  :L11
    move-exception v0
    goto :L6
  :L12
    move-exception v0
    goto :L5
  :L13
    move-exception v0
    goto :L4
  :L14
    move-exception v0
    goto :L3
  :L15
    move-exception v0
    goto :L2
  :L16
    move-exception v0
    goto :L1
.end method
