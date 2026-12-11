.class synthetic Lapp/personal/habits/TodoEditor$21;
.super Ljava/lang/Object;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/TodoEditor;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$app$personal$habits$Repeat:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L4
  .registers 3
  .prologue
  .line 42
    invoke-static { }, Lapp/personal/habits/Repeat;->values()[Lapp/personal/habits/Repeat;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lapp/personal/habits/TodoEditor$21;->$SwitchMap$app$personal$habits$Repeat:[I
  :L0
    sget-object v0, Lapp/personal/habits/TodoEditor$21;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lapp/personal/habits/TodoEditor$21;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lapp/personal/habits/TodoEditor$21;->$SwitchMap$app$personal$habits$Repeat:[I
    sget-object v1, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    invoke-virtual { v1 }, Lapp/personal/habits/Repeat;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    return-void
  :L4
    move-exception v0
    goto :L3
  :L5
    move-exception v0
    goto :L2
  :L6
    move-exception v0
    goto :L1
.end method
