.class Lapp/personal/habits/MindPage$1;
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

.method constructor <init>(Lapp/personal/habits/MindPage;)V
  .registers 2
  .prologue
  .line 35
    iput-object p1, p0, Lapp/personal/habits/MindPage$1;->this$0:Lapp/personal/habits/MindPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 36
    iget-object v0, p0, Lapp/personal/habits/MindPage$1;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const/4 v1, 0
    invoke-static { v0, v1 }, Lapp/personal/habits/Breathe;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    return-void
.end method
