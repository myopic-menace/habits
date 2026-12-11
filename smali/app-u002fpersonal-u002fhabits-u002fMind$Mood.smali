.class public final Lapp/personal/habits/Mind$Mood;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Mood"
.end annotation

.field public final auto:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public note:Ljava/lang/String;

.field public score:I

.field public final tags:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 141
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 143
    const/4 v0, 3
    iput v0, p0, Lapp/personal/habits/Mind$Mood;->score:I
  .line 144
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
  .line 145
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
  .line 147
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    return-void
.end method

.method public copy()Lapp/personal/habits/Mind$Mood;
  .registers 4
  .prologue
  .line 150
    new-instance v0, Lapp/personal/habits/Mind$Mood;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Mood;-><init>()V
  .line 151
    iget v1, p0, Lapp/personal/habits/Mind$Mood;->score:I
    iput v1, v0, Lapp/personal/habits/Mind$Mood;->score:I
  .line 152
    iget-object v1, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v1, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
  .line 153
    iget-object v1, p0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
  .line 154
    iget-object v1, v0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    iget-object v2, p0, Lapp/personal/habits/Mind$Mood;->auto:Ljava/util/LinkedHashSet;
    invoke-virtual { v1, v2 }, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
  .line 155
    return-object v0
.end method
