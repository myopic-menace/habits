.class Lapp/personal/habits/MainActivity$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/MainActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 105
    iput-object p1, p0, Lapp/personal/habits/MainActivity$1;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 107
    iget-object v0, p0, Lapp/personal/habits/MainActivity$1;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$000(Lapp/personal/habits/MainActivity;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MainActivity$1;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$100(Lapp/personal/habits/MainActivity;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 110
    return-void
  :L1
  .line 108
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$1;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/MainActivity;->access$100(Lapp/personal/habits/MainActivity;)Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L2
  :L3
  .line 109
    iget-object v0, p0, Lapp/personal/habits/MainActivity$1;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$200(Lapp/personal/habits/MainActivity;)Landroid/os/Handler;
    move-result-object v0
    const-wide/16 v2, 1000
    invoke-virtual { v0, p0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
