.class Lapp/personal/habits/HabitEditor$14;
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

.field final synthetic val$journal:[Z

.field final synthetic val$kind:[I

.method constructor <init>([I[ZLjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 447
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$14;->val$kind:[I
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$14;->val$journal:[Z
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$14;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 447
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$14;->val$kind:[I
    const/4 v1, 2
    aput v1, v0, v2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$14;->val$journal:[Z
    aput-boolean v2, v0, v2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$14;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
