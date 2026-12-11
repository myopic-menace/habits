.class Lapp/personal/habits/TodoEditor$4$2;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/TodoEditor$4;

.field final synthetic val$s:Lapp/personal/habits/Todo$Sub;

.method constructor <init>(Lapp/personal/habits/TodoEditor$4;Lapp/personal/habits/Todo$Sub;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 292
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4$2;->this$0:Lapp/personal/habits/TodoEditor$4;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4$2;->val$s:Lapp/personal/habits/Todo$Sub;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 4
  .prologue
  .line 295
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4$2;->val$s:Lapp/personal/habits/Todo$Sub;
    invoke-interface { p1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 293
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 294
    return-void
.end method
