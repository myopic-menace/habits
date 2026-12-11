.class Lapp/personal/habits/Store$Data$1;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/Habit$Env;
.source "Store.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Store$Data;

.method constructor <init>(Lapp/personal/habits/Store$Data;)V
  .registers 2
  .prologue
  .line 193
    iput-object p1, p0, Lapp/personal/habits/Store$Data$1;->this$0:Lapp/personal/habits/Store$Data;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public drill(Ljava/time/LocalDate;)Z
  .registers 3
  .prologue
  .line 197
    iget-object v0, p0, Lapp/personal/habits/Store$Data$1;->this$0:Lapp/personal/habits/Store$Data;
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->drill(Ljava/time/LocalDate;)Z
    move-result v0
    return v0
.end method

.method public lowDay(Ljava/time/LocalDate;)Z
  .registers 3
  .prologue
  .line 196
    iget-object v0, p0, Lapp/personal/habits/Store$Data$1;->this$0:Lapp/personal/habits/Store$Data;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->lowDays:Ljava/util/TreeSet;
    invoke-virtual { v0, p1 }, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public vacation(Ljava/time/LocalDate;)Z
  .registers 3
  .prologue
  .line 194
    iget-object v0, p0, Lapp/personal/habits/Store$Data$1;->this$0:Lapp/personal/habits/Store$Data;
    invoke-virtual { v0, p1 }, Lapp/personal/habits/Store$Data;->vacation(Ljava/time/LocalDate;)Z
    move-result v0
    return v0
.end method

.method public weekStart()Ljava/time/DayOfWeek;
  .registers 2
  .prologue
  .line 195
    iget-object v0, p0, Lapp/personal/habits/Store$Data$1;->this$0:Lapp/personal/habits/Store$Data;
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->weekStart:Ljava/time/DayOfWeek;
    return-object v0
.end method
