.class Lapp/personal/habits/HabitEditor$8;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$perWeek:[I

.method constructor <init>([I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 307
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$8;->val$perWeek:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 308
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$8;->val$perWeek:[I
    const/4 v1, 0
    aput p1, v0, v1
    return-void
.end method
