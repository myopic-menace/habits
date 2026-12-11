.class Lapp/personal/habits/MindPage$6;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage;->moodCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 113
    iput-object p1, p0, Lapp/personal/habits/MindPage$6;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MindPage$6;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 7
  .prologue
  .line 115
    new-instance v0, Lapp/personal/habits/Mind$Mood;
    invoke-direct { v0 }, Lapp/personal/habits/Mind$Mood;-><init>()V
  .line 116
    iput p1, v0, Lapp/personal/habits/Mind$Mood;->score:I
  .line 117
    iget-object v1, p0, Lapp/personal/habits/MindPage$6;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Checked in \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    sget-object v3, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    add-int/lit8 v4, p1, -1
    aget-object v3, v3, v4
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " \u00b7 tap it to add tags"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Lapp/personal/habits/MindPage$6$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/MindPage$6$1;-><init>(Lapp/personal/habits/MindPage$6;Lapp/personal/habits/Mind$Mood;)V
    invoke-virtual { v1, v2, v3 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 120
    iget-object v0, p0, Lapp/personal/habits/MindPage$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindPage$6;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, p1 }, Lapp/personal/habits/MindDialogs;->offerLowDay(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
  .line 121
    return-void
.end method
