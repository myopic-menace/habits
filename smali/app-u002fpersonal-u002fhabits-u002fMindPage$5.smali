.class Lapp/personal/habits/MindPage$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindPage;

.field final synthetic val$low:Z

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/MindPage;ZLjava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 47
    iput-object p1, p0, Lapp/personal/habits/MindPage$5;->this$0:Lapp/personal/habits/MindPage;
    iput-boolean p2, p0, Lapp/personal/habits/MindPage$5;->val$low:Z
    iput-object p3, p0, Lapp/personal/habits/MindPage$5;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 49
    iget-object v0, p0, Lapp/personal/habits/MindPage$5;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v1
    iget-boolean v0, p0, Lapp/personal/habits/MindPage$5;->val$low:Z
    if-eqz v0, :L1
    const-string v0, "Low day off"
  :L0
    new-instance v2, Lapp/personal/habits/MindPage$5$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MindPage$5$1;-><init>(Lapp/personal/habits/MindPage$5;)V
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 52
    return-void
  :L1
  .line 49
    const-string v0, "Low day \u00b7 just the essentials"
    goto :L0
.end method
