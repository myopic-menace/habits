.class final Lapp/personal/habits/QuickAdd$Scan;
.super Ljava/lang/Object;
.source "QuickAdd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/QuickAdd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Scan"
.end annotation

.field final low:Ljava/lang/String;

.field final orig:Ljava/lang/String;

.field final used:[Z

.method constructor <init>(Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 115
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 116
    iput-object p1, p0, Lapp/personal/habits/QuickAdd$Scan;->orig:Ljava/lang/String;
  .line 117
    invoke-virtual { p1 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v1
  .line 118
    const/4 v0, 0
  :L0
    array-length v2, v1
    if-ge v0, v2, :L1
    aget-char v2, v1, v0
    invoke-static { v2 }, Ljava/lang/Character;->toLowerCase(C)C
    move-result v2
    aput-char v2, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 119
    new-instance v0, Ljava/lang/String;
    invoke-direct { v0, v1 }, Ljava/lang/String;-><init>([C)V
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Scan;->low:Ljava/lang/String;
  .line 120
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    new-array v0, v0, [Z
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Scan;->used:[Z
  .line 121
    return-void
.end method

.method rest()Ljava/lang/String;
  .registers 4
  .prologue
  .line 140
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 141
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Scan;->orig:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-ge v0, v1, :L3
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Scan;->used:[Z
    aget-boolean v1, v1, v0
    if-eqz v1, :L2
    const/16 v1, 32
  :L1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Scan;->orig:Ljava/lang/String;
    invoke-virtual { v1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    goto :L1
  :L3
  .line 142
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v1, 0
  .line 125
    iget-object v0, p0, Lapp/personal/habits/QuickAdd$Scan;->low:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v2
    move v0, v1
  :L0
  .line 127
    iget-object v4, p0, Lapp/personal/habits/QuickAdd$Scan;->low:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    if-gt v0, v4, :L8
    invoke-virtual { v2, v0 }, Ljava/util/regex/Matcher;->find(I)Z
    move-result v0
    if-eqz v0, :L8
  .line 129
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
  :L1
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->end()I
    move-result v4
    if-ge v0, v4, :L9
    iget-object v4, p0, Lapp/personal/habits/QuickAdd$Scan;->used:[Z
    aget-boolean v4, v4, v0
    if-eqz v4, :L4
    move v0, v3
  :L2
  .line 130
    if-nez v0, :L7
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->end()I
    move-result v0
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->start()I
    move-result v4
    if-le v0, v4, :L7
  .line 131
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
  :L3
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->end()I
    move-result v1
    if-ge v0, v1, :L5
    iget-object v1, p0, Lapp/personal/habits/QuickAdd$Scan;->used:[Z
    aput-boolean v3, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 129
    add-int/lit8 v0, v0, 1
    goto :L1
  :L5
    move-object v0, v2
  :L6
  .line 136
    return-object v0
  :L7
  .line 134
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    add-int/lit8 v0, v0, 1
  .line 135
    goto :L0
  :L8
  .line 136
    const/4 v0, 0
    goto :L6
  :L9
    move v0, v1
    goto :L2
.end method
