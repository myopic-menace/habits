.class Lapp/personal/habits/MainActivity$17;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->renderPage()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 585
    iput-object p1, p0, Lapp/personal/habits/MainActivity$17;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 586
    iget-object v0, p0, Lapp/personal/habits/MainActivity$17;->this$0:Lapp/personal/habits/MainActivity;
    const/4 v1, 0
    iput-boolean v1, v0, Lapp/personal/habits/MainActivity;->reorder:Z
    iget-object v0, p0, Lapp/personal/habits/MainActivity$17;->this$0:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
