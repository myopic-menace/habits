.class Lapp/personal/habits/HabitsPage$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitsPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitsPage;

.method constructor <init>(Lapp/personal/habits/HabitsPage;)V
  .registers 2
  .prologue
  .line 45
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$1;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 47
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$1;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 48
    const/4 v1, 0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/Store$Data;->setVacation(ZLjava/time/LocalDate;)V
  .line 49
    iget-object v1, p0, Lapp/personal/habits/HabitsPage$1;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v1 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    invoke-static { v1, v0 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 50
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$1;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 51
    return-void
.end method
