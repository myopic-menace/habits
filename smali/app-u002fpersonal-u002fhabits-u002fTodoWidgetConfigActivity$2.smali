.class Lapp/personal/habits/TodoWidgetConfigActivity$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoWidgetConfigActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoWidgetConfigActivity;->option(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoWidgetConfigActivity;

.field final synthetic val$id:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/TodoWidgetConfigActivity;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 76
    iput-object p1, p0, Lapp/personal/habits/TodoWidgetConfigActivity$2;->this$0:Lapp/personal/habits/TodoWidgetConfigActivity;
    iput-object p2, p0, Lapp/personal/habits/TodoWidgetConfigActivity$2;->val$id:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 77
    iget-object v0, p0, Lapp/personal/habits/TodoWidgetConfigActivity$2;->this$0:Lapp/personal/habits/TodoWidgetConfigActivity;
    iget-object v1, p0, Lapp/personal/habits/TodoWidgetConfigActivity$2;->val$id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/TodoWidgetConfigActivity;->access$000(Lapp/personal/habits/TodoWidgetConfigActivity;Ljava/lang/String;)V
    return-void
.end method
