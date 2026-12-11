.class Lapp/personal/habits/HabitEditor$18;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$pattern:[I

.field final synthetic val$v:I

.method constructor <init>([IILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 480
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$18;->val$pattern:[I
    iput p2, p0, Lapp/personal/habits/HabitEditor$18;->val$v:I
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$18;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 480
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$18;->val$pattern:[I
    const/4 v1, 0
    iget v2, p0, Lapp/personal/habits/HabitEditor$18;->val$v:I
    aput v2, v0, v1
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$18;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
