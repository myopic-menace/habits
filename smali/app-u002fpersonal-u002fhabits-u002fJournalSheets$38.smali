.class Lapp/personal/habits/JournalSheets$38;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->todayCard(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 955
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$38;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 956
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$38;->val$a:Lapp/personal/habits/MainActivity;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->openTab(I)V
    return-void
.end method
