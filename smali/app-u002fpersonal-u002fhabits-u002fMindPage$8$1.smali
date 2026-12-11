.class Lapp/personal/habits/MindPage$8$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage$8;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/MindPage$8;

.method constructor <init>(Lapp/personal/habits/MindPage$8;)V
  .registers 2
  .prologue
  .line 213
    iput-object p1, p0, Lapp/personal/habits/MindPage$8$1;->this$1:Lapp/personal/habits/MindPage$8;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 214
    iget-object v0, p0, Lapp/personal/habits/MindPage$8$1;->this$1:Lapp/personal/habits/MindPage$8;
    iget-object v0, v0, Lapp/personal/habits/MindPage$8;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
