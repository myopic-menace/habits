.class Lapp/personal/habits/TodoPage$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoPage;->listChip(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoPage;

.field final synthetic val$id:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/TodoPage;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 286
    iput-object p1, p0, Lapp/personal/habits/TodoPage$7;->this$0:Lapp/personal/habits/TodoPage;
    iput-object p2, p0, Lapp/personal/habits/TodoPage$7;->val$id:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 287
    iget-object v0, p0, Lapp/personal/habits/TodoPage$7;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    iget-object v1, p0, Lapp/personal/habits/TodoPage$7;->val$id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->setListFilter(Ljava/lang/String;)V
    iget-object v0, p0, Lapp/personal/habits/TodoPage$7;->this$0:Lapp/personal/habits/TodoPage;
    invoke-static { v0 }, Lapp/personal/habits/TodoPage;->access$000(Lapp/personal/habits/TodoPage;)Lapp/personal/habits/MainActivity;
    move-result-object v0
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
    return-void
.end method
