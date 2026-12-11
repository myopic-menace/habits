.class public final Lapp/personal/habits/Mind$Entry;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Entry"
.end annotation

.field public final lines:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public prompt:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 21
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    return-void
.end method

.method public copy()Lapp/personal/habits/Mind$Entry;
  .registers 4
  .prologue
  .line 24
    new-instance v0, Lapp/personal/habits/Mind$Entry;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Entry;-><init>()V
  .line 25
    iget-object v1, p0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 26
    iget-object v1, v0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    iget-object v2, p0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 27
    return-object v0
.end method

.method public filled()I
  .registers 4
  .prologue
  .line 36
    const/4 v0, 0
  .line 37
    iget-object v1, p0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
    move v1, v0
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L3
    add-int/lit8 v0, v1, 1
  :L1
    move v1, v0
    goto :L0
  :L2
  .line 38
    return v1
  :L3
    move v0, v1
    goto :L1
.end method

.method public isEmpty()Z
  .registers 3
  .prologue
  .line 31
    iget-object v0, p0, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
  :L1
  .line 32
    return v0
  :L2
    const/4 v0, 1
    goto :L1
.end method
