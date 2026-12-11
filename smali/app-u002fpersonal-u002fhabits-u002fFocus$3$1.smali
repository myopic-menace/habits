.class Lapp/personal/habits/Focus$3$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus$3;->onChronometerTick(Landroid/widget/Chronometer;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/Focus$3;

.method constructor <init>(Lapp/personal/habits/Focus$3;)V
  .registers 2
  .prologue
  .line 231
    iput-object p1, p0, Lapp/personal/habits/Focus$3$1;->this$0:Lapp/personal/habits/Focus$3;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 232
    iget-object v0, p0, Lapp/personal/habits/Focus$3$1;->this$0:Lapp/personal/habits/Focus$3;
    iget-object v0, v0, Lapp/personal/habits/Focus$3;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
