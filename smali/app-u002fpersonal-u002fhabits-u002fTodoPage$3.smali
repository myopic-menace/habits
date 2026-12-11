.class Lapp/personal/habits/TodoPage$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->render(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage;

.method constructor <init>(Lapp/personal/habits/TodoPage;)V
  .registers 2
  .prologue
  .line 86
    iput-object p1, p0, Lapp/personal/habits/TodoPage$3;->this$0:Lapp/personal/habits/TodoPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 87
    iget-object v0, p0, Lapp/personal/habits/TodoPage$3;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    const/4 v1, 0
    invoke-static { v0, v1 }, Lapp/personal/habits/ListEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    return-void
.end method
