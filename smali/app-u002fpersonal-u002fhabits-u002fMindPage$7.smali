.class Lapp/personal/habits/MindPage$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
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
  .line 147
    iput-object p1, p0, Lapp/personal/habits/MindPage$7;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MindPage$7;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 148
    iget-object v0, p0, Lapp/personal/habits/MindPage$7;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindPage$7;->val$today:Ljava/time/LocalDate;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/MindDialogs;->mood(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
    return-void
.end method
