.class Lapp/personal/habits/TodoEditor$15;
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

.field final synthetic val$date:[Ljava/time/LocalDate;

.field final synthetic val$draw:Ljava/lang/Runnable;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>([Ljava/time/LocalDate;Ljava/time/LocalDate;Lapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 435
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$15;->val$date:[Ljava/time/LocalDate;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$15;->val$today:Ljava/time/LocalDate;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$15;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$15;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 437
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$15;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v1
    if-eqz v0, :L1
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$15;->val$date:[Ljava/time/LocalDate;
    aget-object v0, v0, v1
    move-object v5, v0
  :L0
  .line 438
    new-instance v0, Landroid/app/DatePickerDialog;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$15;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v2, Lapp/personal/habits/TodoEditor$15$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/TodoEditor$15$1;-><init>(Lapp/personal/habits/TodoEditor$15;)V
  .line 443
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getYear()I
    move-result v3
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getMonthValue()I
    move-result v4
    add-int/lit8 v4, v4, -1
    invoke-virtual { v5 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v5
    invoke-direct/range { v0 .. v5 }, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V
    invoke-virtual { v0 }, Landroid/app/DatePickerDialog;->show()V
  .line 444
    return-void
  :L1
  .line 437
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$15;->val$today:Ljava/time/LocalDate;
    move-object v5, v0
    goto :L0
.end method
