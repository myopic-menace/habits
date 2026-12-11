.class Lapp/personal/habits/HabitEditor$16;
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

.field final synthetic val$drawIcon:Ljava/lang/Runnable;

.field final synthetic val$drawLines:Ljava/lang/Runnable;

.field final synthetic val$lines:[I

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$pack:[Ljava/lang/String;

.field final synthetic val$pk:Lapp/personal/habits/Mind$Pack;

.method constructor <init>([Ljava/lang/String;Landroid/widget/EditText;Lapp/personal/habits/Mind$Pack;[ILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 463
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$16;->val$pack:[Ljava/lang/String;
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$16;->val$name:Landroid/widget/EditText;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$16;->val$pk:Lapp/personal/habits/Mind$Pack;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$16;->val$lines:[I
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$16;->val$drawLines:Ljava/lang/Runnable;
    iput-object p6, p0, Lapp/personal/habits/HabitEditor$16;->val$drawIcon:Ljava/lang/Runnable;
    iput-object p7, p0, Lapp/personal/habits/HabitEditor$16;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 465
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$16;->val$pack:[Ljava/lang/String;
    aget-object v0, v0, v4
    invoke-static { v0 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v0
    iget-object v0, v0, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
  .line 466
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$16;->val$name:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  .line 467
    iget-object v2, p0, Lapp/personal/habits/HabitEditor$16;->val$pack:[Ljava/lang/String;
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$16;->val$pk:Lapp/personal/habits/Mind$Pack;
    iget-object v3, v3, Lapp/personal/habits/Mind$Pack;->key:Ljava/lang/String;
    aput-object v3, v2, v4
  .line 468
    iget-object v2, p0, Lapp/personal/habits/HabitEditor$16;->val$lines:[I
    iget-object v3, p0, Lapp/personal/habits/HabitEditor$16;->val$pk:Lapp/personal/habits/Mind$Pack;
    iget v3, v3, Lapp/personal/habits/Mind$Pack;->lines:I
    aput v3, v2, v4
  .line 469
    iget-object v2, p0, Lapp/personal/habits/HabitEditor$16;->val$drawLines:Ljava/lang/Runnable;
    invoke-interface { v2 }, Ljava/lang/Runnable;->run()V
  .line 470
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L0
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "Journal"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 471
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$16;->val$name:Landroid/widget/EditText;
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$16;->val$pk:Lapp/personal/habits/Mind$Pack;
    sget-object v2, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
    if-ne v0, v2, :L3
    const-string v0, "Journal"
  :L1
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 472
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$16;->val$drawIcon:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 473
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$16;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 474
    return-void
  :L3
  .line 471
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$16;->val$pk:Lapp/personal/habits/Mind$Pack;
    iget-object v0, v0, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
    goto :L1
.end method
