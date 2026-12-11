.class Lapp/personal/habits/MindDialogs$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->faces(Landroid/content/Context;ILapp/personal/habits/U$IntCb;)Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$pick:Lapp/personal/habits/U$IntCb;

.field final synthetic val$score:I

.method constructor <init>(Lapp/personal/habits/U$IntCb;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 51
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$1;->val$pick:Lapp/personal/habits/U$IntCb;
    iput p2, p0, Lapp/personal/habits/MindDialogs$1;->val$score:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 52
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$1;->val$pick:Lapp/personal/habits/U$IntCb;
    iget v1, p0, Lapp/personal/habits/MindDialogs$1;->val$score:I
    invoke-interface { v0, v1 }, Lapp/personal/habits/U$IntCb;->set(I)V
    return-void
.end method
