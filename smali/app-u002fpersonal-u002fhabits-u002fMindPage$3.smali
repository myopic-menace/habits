.class Lapp/personal/habits/MindPage$3;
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
  .line 41
    iput-object p1, p0, Lapp/personal/habits/MindPage$3;->this$0:Lapp/personal/habits/MindPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lapp/personal/habits/MindPage$3;->this$0:Lapp/personal/habits/MindPage;
    invoke-static { v0 }, Lapp/personal/habits/MindPage;->access$000(Lapp/personal/habits/MindPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/MindDialogs;->addWin(Lapp/personal/habits/MainActivity;)V
    return-void
.end method
