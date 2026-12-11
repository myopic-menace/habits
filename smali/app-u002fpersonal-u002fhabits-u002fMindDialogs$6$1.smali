.class Lapp/personal/habits/MindDialogs$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$6;->onClick(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$6;

.field final synthetic val$t:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/MindDialogs$6;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 219
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$6$1;->this$0:Lapp/personal/habits/MindDialogs$6;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$6$1;->val$t:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 220
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$6$1;->this$0:Lapp/personal/habits/MindDialogs$6;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$6$1;->val$t:Ljava/lang/String;
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->addWin(Landroid/content/Context;Ljava/lang/String;Ljava/time/LocalDate;)V
    return-void
.end method
