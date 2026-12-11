.class Lapp/personal/habits/MainActivity$12;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->renderPage()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.method constructor <init>(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 547
    iput-object p1, p0, Lapp/personal/habits/MainActivity$12;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$12;->val$h:Lapp/personal/habits/Habit;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 548
    iget-object v0, p0, Lapp/personal/habits/MainActivity$12;->this$0:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MainActivity$12;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    invoke-static { v0, v1 }, Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
    return-void
.end method
