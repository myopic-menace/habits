.class Lapp/personal/habits/MindPage$6$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage$6;->set(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindPage$6;

.field final synthetic val$nm:Lapp/personal/habits/Mind$Mood;

.method constructor <init>(Lapp/personal/habits/MindPage$6;Lapp/personal/habits/Mind$Mood;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 117
    iput-object p1, p0, Lapp/personal/habits/MindPage$6$1;->this$0:Lapp/personal/habits/MindPage$6;
    iput-object p2, p0, Lapp/personal/habits/MindPage$6$1;->val$nm:Lapp/personal/habits/Mind$Mood;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 118
    iget-object v0, p0, Lapp/personal/habits/MindPage$6$1;->this$0:Lapp/personal/habits/MindPage$6;
    iget-object v0, v0, Lapp/personal/habits/MindPage$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindPage$6$1;->this$0:Lapp/personal/habits/MindPage$6;
    iget-object v1, v1, Lapp/personal/habits/MindPage$6;->val$today:Ljava/time/LocalDate;
    iget-object v2, p0, Lapp/personal/habits/MindPage$6$1;->val$nm:Lapp/personal/habits/Mind$Mood;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Actions;->setMood(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Mood;)V
    return-void
.end method
