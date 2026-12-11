.class Lapp/personal/habits/MindDialogs$9$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$9;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$9;

.method constructor <init>(Lapp/personal/habits/MindDialogs$9;)V
  .registers 2
  .prologue
  .line 292
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$9$1;->this$0:Lapp/personal/habits/MindDialogs$9;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 294
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$9$1;->this$0:Lapp/personal/habits/MindDialogs$9;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$9;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Win removed"
    new-instance v2, Lapp/personal/habits/MindDialogs$9$1$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MindDialogs$9$1$1;-><init>(Lapp/personal/habits/MindDialogs$9$1;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 297
    return-void
.end method
