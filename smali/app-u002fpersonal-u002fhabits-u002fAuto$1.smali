.class Lapp/personal/habits/Auto$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "Auto.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Auto;->suggestions(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;Ljava/lang/String;I)Ljava/util/List;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field final synthetic val$seen:Ljava/util/Map;

.method constructor <init>(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 195
    iput-object p1, p0, Lapp/personal/habits/Auto$1;->val$seen:Ljava/util/Map;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 195
    check-cast p1, Ljava/lang/String;
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/Auto$1;->compare(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
  .registers 9
  .prologue
    const/4 v5, 1
    const/4 v4, 0
  .line 197
    iget-object v0, p0, Lapp/personal/habits/Auto$1;->val$seen:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [I
    iget-object v1, p0, Lapp/personal/habits/Auto$1;->val$seen:Ljava/util/Map;
    invoke-interface { v1, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [I
  .line 198
    aget v2, v0, v4
    aget v3, v1, v4
    if-eq v2, v3, :L1
    aget v1, v1, v4
    aget v0, v0, v4
    sub-int v0, v1, v0
  :L0
  .line 200
    return v0
  :L1
  .line 199
    aget v2, v0, v5
    aget v3, v1, v5
    if-eq v2, v3, :L2
    aget v1, v1, v5
    aget v0, v0, v5
    sub-int v0, v1, v0
    goto :L0
  :L2
  .line 200
    invoke-virtual { p1, p2 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v0
    goto :L0
.end method
