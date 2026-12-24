.class Lapp/personal/habits/Focus$7;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus;->show(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$v:[I

.method constructor <init>(Lapp/personal/habits/MainActivity;[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 339
    iput-object p1, p0, Lapp/personal/habits/Focus$7;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 10
  .prologue
    const/4 v6, 1
    const/4 v5, 0
    iget-object v0, p0, Lapp/personal/habits/Focus$7;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->askNotificationPermission()V
  .line 341
    iget-object v0, p0, Lapp/personal/habits/Focus$7;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    aget v1, v1, v5
    iget-object v2, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    aget v2, v2, v6
    iget-object v3, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    const/4 v4, 2
    aget v3, v3, v4
    invoke-static { v0, v1, v2, v3 }, Lapp/personal/habits/Focus;->start(Landroid/content/Context;III)V
  .line 342
    iget-object v0, p0, Lapp/personal/habits/Focus$7;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Focus timer started \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    aget v2, v2, v5
    iget-object v3, p0, Lapp/personal/habits/Focus$7;->val$v:[I
    aget v3, v3, v6
    invoke-static { v2, v3 }, Lapp/personal/habits/FocusPlan;->describe(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  .line 343
    iget-object v0, p0, Lapp/personal/habits/Focus$7;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 344
    return-void
.end method
