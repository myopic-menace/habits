.class Lapp/personal/habits/HabitsPage$2;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/DragList$OnReorder;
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
  .line 76
    iput-object p1, p0, Lapp/personal/habits/HabitsPage$2;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onReorder(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 78
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$2;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v1
  .line 79
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 80
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 81
    invoke-virtual { v1, v0 }, Lapp/personal/habits/Store$Data;->habit(Ljava/lang/String;)Lapp/personal/habits/Habit;
    move-result-object v0
  .line 82
    if-eqz v0, :L0
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 84
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    invoke-interface { v2, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L2
    invoke-interface { v2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 85
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 86
    iget-object v0, v1, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 87
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$2;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 88
    iget-object v0, p0, Lapp/personal/habits/HabitsPage$2;->this$0:Lapp/personal/habits/HabitsPage;
    invoke-static { v0 }, Lapp/personal/habits/HabitsPage;->access$000(Lapp/personal/habits/HabitsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Actions;->changed(Landroid/content/Context;)V
  .line 89
    return-void
.end method
