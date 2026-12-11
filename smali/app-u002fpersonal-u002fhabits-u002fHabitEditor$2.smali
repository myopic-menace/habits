.class Lapp/personal/habits/HabitEditor$2;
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

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$color:[I

.field final synthetic val$drawIcon:Ljava/lang/Runnable;

.field final synthetic val$emoji:[Ljava/lang/String;

.field final synthetic val$icon:[Ljava/lang/String;

.method constructor <init>(Lapp/personal/habits/MainActivity;[I[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 114
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$2;->val$color:[I
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$2;->val$icon:[Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$2;->val$emoji:[Ljava/lang/String;
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$2;->val$drawIcon:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 116
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$2;->val$color:[I
    const/4 v2, 0
    aget v1, v1, v2
    new-instance v2, Lapp/personal/habits/HabitEditor$2$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/HabitEditor$2$1;-><init>(Lapp/personal/habits/HabitEditor$2;)V
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/IconPicker;->show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
  .line 123
    return-void
.end method
