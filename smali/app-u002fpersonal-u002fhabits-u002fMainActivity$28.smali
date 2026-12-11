.class Lapp/personal/habits/MainActivity$28;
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
  .line 870
    iput-object p1, p0, Lapp/personal/habits/MainActivity$28;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 872
    iget-object v0, p0, Lapp/personal/habits/MainActivity$28;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->load(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 873
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L2
  .line 874
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
  .line 875
    iget-boolean v3, v0, Lapp/personal/habits/Todo;->checked:Z
    if-eqz v3, :L1
    iget-object v3, p0, Lapp/personal/habits/MainActivity$28;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->listFilter:Ljava/lang/String;
    iget-object v0, v0, Lapp/personal/habits/Todo;->listId:Ljava/lang/String;
    invoke-virtual { v3, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L1
  .line 873
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 877
    iget-object v0, p0, Lapp/personal/habits/MainActivity$28;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v2 }, Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
  .line 878
    return-void
.end method
