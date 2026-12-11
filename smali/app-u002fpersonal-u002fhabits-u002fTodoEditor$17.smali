.class Lapp/personal/habits/TodoEditor$17;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$time:[I

.method constructor <init>([ILapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 447
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$17;->val$time:[I
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$17;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$17;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 449
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$17;->val$time:[I
    aget v0, v0, v1
    if-gez v0, :L1
    const/16 v0, 540
    move v4, v0
  :L0
  .line 450
    new-instance v0, Landroid/app/TimePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$17;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/TodoEditor$17$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/TodoEditor$17$1;-><init>(Lapp/personal/habits/TodoEditor$17;)V
    div-int/lit8 v3, v4, 60
    rem-int/lit8 v4, v4, 60
    iget-object v5, p0, Lapp/personal/habits/TodoEditor$17;->val$a:Lapp/personal/habits/MainActivity;
  .line 455
    invoke-static { v5 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V
    invoke-virtual { v0 }, Landroid/app/TimePickerDialog;->show()V
  .line 456
    return-void
  :L1
  .line 449
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$17;->val$time:[I
    aget v0, v0, v1
    move v4, v0
    goto :L0
.end method
