.class Lapp/personal/habits/MindDialogs$2$3$1;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs$2$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lapp/personal/habits/MindDialogs$2$3;

.field final synthetic val$e:Landroid/widget/EditText;

.method constructor <init>(Lapp/personal/habits/MindDialogs$2$3;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 122
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$2$3$1;->this$1:Lapp/personal/habits/MindDialogs$2$3;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$2$3$1;->val$e:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 5
  .prologue
  .line 124
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$3$1;->val$e:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 125
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 130
    return-void
  :L1
  .line 126
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$3$1;->this$1:Lapp/personal/habits/MindDialogs$2$3;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2;->val$allTags:Ljava/util/LinkedHashSet;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  .line 127
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$3$1;->this$1:Lapp/personal/habits/MindDialogs$2$3;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iget-object v1, v1, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  .line 128
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2$3$1;->this$1:Lapp/personal/habits/MindDialogs$2$3;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v1, v1, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v0 }, Lapp/personal/habits/Actions;->addMoodTag(Landroid/content/Context;Ljava/lang/String;)V
  .line 129
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2$3$1;->this$1:Lapp/personal/habits/MindDialogs$2$3;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2$3;->this$0:Lapp/personal/habits/MindDialogs$2;
    iget-object v0, v0, Lapp/personal/habits/MindDialogs$2;->val$draw:[Ljava/lang/Runnable;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
.end method
