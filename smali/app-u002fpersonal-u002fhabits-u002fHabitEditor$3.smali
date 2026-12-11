.class Lapp/personal/habits/HabitEditor$3;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "HabitEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/HabitEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$drawIcon:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 125
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$3;->val$drawIcon:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 3
  .prologue
  .line 128
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$3;->val$drawIcon:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 126
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 127
    return-void
.end method
