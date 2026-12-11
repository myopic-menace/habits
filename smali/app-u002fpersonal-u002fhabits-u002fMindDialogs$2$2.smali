.class Lapp/personal/habits/MindDialogs$2$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindDialogs$2;

.field final synthetic val$t:Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/MindDialogs$2;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 102
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$2$2;->this$0:Lapp/personal/habits/MindDialogs$2;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$2$2;->val$t:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 104
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$2;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iget-object v0, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$2;->val$t:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$2;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iget-object v0, v0, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$2;->val$t:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  :L0
  .line 105
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$2;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$draw:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 106
    return-void
.end method
