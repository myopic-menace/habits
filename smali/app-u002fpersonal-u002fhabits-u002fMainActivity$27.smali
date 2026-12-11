.class Lapp/personal/habits/MainActivity$27;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->onMenu(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 825
    iput-object p1, p0, Lapp/personal/habits/MainActivity$27;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 827
    iget-object v0, p0, Lapp/personal/habits/MainActivity$27;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 828
    const/4 v1, 1
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/Store$Data;->setVacation(ZLjava/time/LocalDate;)V
  .line 829
    iget-object v1, p0, Lapp/personal/habits/MainActivity$27;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 830
    iget-object v0, p0, Lapp/personal/habits/MainActivity$27;->this$0:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 831
    return-void
.end method
