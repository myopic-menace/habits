.class Lapp/personal/habits/HabitEditor$6$1;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitEditor$6;

.method constructor <init>(Lapp/personal/habits/HabitEditor$6;)V
  .registers 2
  .prologue
  .line 210
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$6$1;->this$0:Lapp/personal/habits/HabitEditor$6;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 211
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$6$1;->this$0:Lapp/personal/habits/HabitEditor$6;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$6;->val$lines:[I
    const/4 v1, 0
    aput p1, v0, v1
    return-void
.end method
