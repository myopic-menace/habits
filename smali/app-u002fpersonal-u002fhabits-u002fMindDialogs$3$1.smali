.class Lapp/personal/habits/MindDialogs$3$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$3;->onClick(Landroid/content/DialogInterface;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$3;

.method constructor <init>(Lapp/personal/habits/MindDialogs$3;)V
  .registers 2
  .prologue
  .line 150
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$3$1;->this$0:Lapp/personal/habits/MindDialogs$3;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 151
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$3$1;->this$0:Lapp/personal/habits/MindDialogs$3;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$3;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$3$1;->this$0:Lapp/personal/habits/MindDialogs$3;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$3;->val$day:Ljava/time/LocalDate;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->setMood(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Mood;)V
    return-void
.end method
