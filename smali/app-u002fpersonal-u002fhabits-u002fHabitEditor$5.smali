.class Lapp/personal/habits/HabitEditor$5;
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

.field final synthetic val$limit:[I

.method constructor <init>([I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 173
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$5;->val$limit:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 4
  .prologue
  .line 174
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$5;->val$limit:[I
    const/4 v1, 0
    aput p1, v0, v1
    return-void
.end method
