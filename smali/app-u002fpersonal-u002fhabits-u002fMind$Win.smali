.class public final Lapp/personal/habits/Mind$Win;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Win"
.end annotation

.field public date:Ljava/time/LocalDate;

.field public id:Ljava/lang/String;

.field public text:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 311
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 314
    const-string v0, ""
    iput-object v0, p0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    return-void
.end method

.method public copy()Lapp/personal/habits/Mind$Win;
  .registers 3
  .prologue
  .line 317
    new-instance v0, Lapp/personal/habits/Mind$Win;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Win;-><init>()V
  .line 318
    iget-object v1, p0, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
  .line 319
    iget-object v1, p0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
    iput-object v1, v0, Lapp/personal/habits/Mind$Win;->date:Ljava/time/LocalDate;
  .line 320
    iget-object v1, p0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    iput-object v1, v0, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
  .line 321
    return-object v0
.end method
