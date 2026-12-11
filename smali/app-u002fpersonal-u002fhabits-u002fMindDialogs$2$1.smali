.class Lapp/personal/habits/MindDialogs$2$1;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$2;

.method constructor <init>(Lapp/personal/habits/MindDialogs$2;)V
  .registers 2
  .prologue
  .line 92
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$2$1;->this$0:Lapp/personal/habits/MindDialogs$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 94
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$1;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iput p1, v0, Lapp/personal/habits/Mind$Mood;->score:I
  .line 95
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$1;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$faceHolder:Landroid/widget/LinearLayout;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->performHapticFeedback(I)Z
  .line 96
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$1;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$draw:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 97
    return-void
.end method
