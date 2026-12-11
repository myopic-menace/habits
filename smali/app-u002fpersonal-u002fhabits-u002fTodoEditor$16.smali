.class Lapp/personal/habits/TodoEditor$16;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$date:[Ljava/time/LocalDate;

.field final synthetic val$draw:Ljava/lang/Runnable;

.method constructor <init>([Ljava/time/LocalDate;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 446
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$16;->val$date:[Ljava/time/LocalDate;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$16;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 446
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$16;->val$date:[Ljava/time/LocalDate;
    const/4 v1, 0
    const/4 v2, 0
    aput-object v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$16;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
