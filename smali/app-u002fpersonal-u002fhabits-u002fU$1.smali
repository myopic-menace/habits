.class Lapp/personal/habits/U$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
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
  .line 101
    iput-object p1, p0, Lapp/personal/habits/U$1;->val$r:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 102
    iget-object v0, p0, Lapp/personal/habits/U$1;->val$r:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
