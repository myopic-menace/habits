.class Lapp/personal/habits/HabitEditor$2$1;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/IconPicker$Picked;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor$2;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/HabitEditor$2;

.method constructor <init>(Lapp/personal/habits/HabitEditor$2;)V
  .registers 2
  .prologue
  .line 116
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$2$1;->this$0:Lapp/personal/habits/HabitEditor$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public on(Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 118
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$2$1;->this$0:Lapp/personal/habits/HabitEditor$2;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$2;->val$icon:[Ljava/lang/String;
    aput-object p1, v0, v1
  .line 119
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$2$1;->this$0:Lapp/personal/habits/HabitEditor$2;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$2;->val$emoji:[Ljava/lang/String;
    aput-object p2, v0, v1
  .line 120
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$2$1;->this$0:Lapp/personal/habits/HabitEditor$2;
    iget-object v0, v0, Lapp/personal/habits/HabitEditor$2;->val$drawIcon:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 121
    return-void
.end method
