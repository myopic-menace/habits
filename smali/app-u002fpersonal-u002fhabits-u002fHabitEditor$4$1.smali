.class Lapp/personal/habits/HabitEditor$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitEditor$4;

.field final synthetic val$col:I

.method constructor <init>(Lapp/personal/habits/HabitEditor$4;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 146
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$4$1;->this$0:Lapp/personal/habits/HabitEditor$4;
    iput p2, p0, Lapp/personal/habits/HabitEditor$4$1;->val$col:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 147
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$4$1;->this$0:Lapp/personal/habits/HabitEditor$4;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$4;->val$color:[I
    iget v1, p0, Lapp/personal/habits/HabitEditor$4$1;->val$col:I
    aput v1, v0, v2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$4$1;->this$0:Lapp/personal/habits/HabitEditor$4;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$4;->val$drawColors:[Ljava/lang/Runnable;
    aget-object v0, v0, v2
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$4$1;->this$0:Lapp/personal/habits/HabitEditor$4;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$4;->val$drawIcon:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
