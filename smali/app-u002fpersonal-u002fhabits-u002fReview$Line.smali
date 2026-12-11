.class public final Lapp/personal/habits/Review$Line;
.super Ljava/lang/Object;
.source "Review.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Review;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Line"
.end annotation

.field public final icon:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final value:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lapp/personal/habits/Review$Line;->icon:Ljava/lang/String;
  .line 19
    iput-object p2, p0, Lapp/personal/habits/Review$Line;->label:Ljava/lang/String;
  .line 20
    iput-object p3, p0, Lapp/personal/habits/Review$Line;->value:Ljava/lang/String;
  .line 21
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .prologue
  .line 24
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lapp/personal/habits/Review$Line;->label:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ": "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/Review$Line;->value:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
