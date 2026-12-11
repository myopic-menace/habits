.class Lapp/personal/habits/MindDialogs$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->jar(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$w:Lapp/personal/habits/Mind$Win;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Mind$Win;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 290
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$9;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$9;->val$w:Lapp/personal/habits/Mind$Win;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 292
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$9;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Remove this win?"
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$9;->val$w:Lapp/personal/habits/Mind$Win;
    iget-object v2, v2, Lapp/personal/habits/Mind$Win;->text:Ljava/lang/String;
    const-string v3, "Remove"
    new-instance v4, Lapp/personal/habits/MindDialogs$9$1;
    invoke-direct { v4, p0 }, Lapp/personal/habits/MindDialogs$9$1;-><init>(Lapp/personal/habits/MindDialogs$9;)V
    invoke-virtual { v0, v1, v2, v3, v4 }, Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 299
    return-void
.end method
