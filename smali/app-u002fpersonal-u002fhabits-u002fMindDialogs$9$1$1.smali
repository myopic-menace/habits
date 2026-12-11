.class Lapp/personal/habits/MindDialogs$9$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$9$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/MindDialogs$9$1;

.method constructor <init>(Lapp/personal/habits/MindDialogs$9$1;)V
  .registers 2
  .prologue
  .line 294
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$9$1$1;->this$1:Lapp/personal/habits/MindDialogs$9$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 295
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$9$1$1;->this$1:Lapp/personal/habits/MindDialogs$9$1;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$9$1;->this$0:Lapp/personal/habits/MindDialogs$9;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$9;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$9$1$1;->this$1:Lapp/personal/habits/MindDialogs$9$1;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$9$1;->this$0:Lapp/personal/habits/MindDialogs$9;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$9;->val$w:Lapp/personal/habits/Mind$Win;
    iget-object v1, v1, Lapp/personal/habits/Mind$Win;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/Actions;->deleteWin(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
