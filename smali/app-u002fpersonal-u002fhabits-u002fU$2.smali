.class Lapp/personal/habits/U$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$r:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 107
    iput-object p1, p0, Lapp/personal/habits/U$2;->val$r:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 109
    iget-object v0, p0, Lapp/personal/habits/U$2;->val$r:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 110
    const/4 v0, 1
    return v0
.end method
