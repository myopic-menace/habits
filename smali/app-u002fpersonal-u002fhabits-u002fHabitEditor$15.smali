.class Lapp/personal/habits/HabitEditor$15;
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

.field final synthetic val$emoji:[Ljava/lang/String;

.field final synthetic val$gentle:[Z

.field final synthetic val$icon:[Ljava/lang/String;

.field final synthetic val$journal:[Z

.field final synthetic val$kind:[I

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$pack:[Ljava/lang/String;

.field final synthetic val$src:Lapp/personal/habits/Habit;

.method constructor <init>([ZLapp/personal/habits/Habit;[Z[ILandroid/widget/EditText;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 11
  .prologue
  .line 448
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$15;->val$journal:[Z
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$15;->val$src:Lapp/personal/habits/Habit;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$15;->val$gentle:[Z
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$15;->val$kind:[I
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$15;->val$name:Landroid/widget/EditText;
    iput-object p6, p0, Lapp/personal/habits/HabitEditor$15;->val$pack:[Ljava/lang/String;
    iput-object p7, p0, Lapp/personal/habits/HabitEditor$15;->val$icon:[Ljava/lang/String;
    iput-object p8, p0, Lapp/personal/habits/HabitEditor$15;->val$emoji:[Ljava/lang/String;
    iput-object p9, p0, Lapp/personal/habits/HabitEditor$15;->val$drawIcon:Ljava/lang/Runnable;
    iput-object p10, p0, Lapp/personal/habits/HabitEditor$15;->val$draw:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 1
    const/4 v3, 0
  .line 450
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$journal:[Z
    aget-boolean v0, v0, v3
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$src:Lapp/personal/habits/Habit;
    if-nez v0, :L0
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$gentle:[Z
    aput-boolean v1, v0, v3
  :L0
  .line 451
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$kind:[I
    aput v3, v0, v3
  .line 452
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$journal:[Z
    aput-boolean v1, v0, v3
  .line 453
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$name:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
  .line 454
    iget-object v1, p0, Lapp/personal/habits/HabitEditor$15;->val$name:Landroid/widget/EditText;
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$pack:[Ljava/lang/String;
    aget-object v0, v0, v3
    invoke-static { v0 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v0
    sget-object v2, Lapp/personal/habits/Mind;->CUSTOM:Lapp/personal/habits/Mind$Pack;
    if-ne v0, v2, :L4
    const-string v0, "Journal"
  :L1
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 455
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$icon:[Ljava/lang/String;
    aget-object v0, v0, v3
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$emoji:[Ljava/lang/String;
    aget-object v0, v0, v3
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$icon:[Ljava/lang/String;
    const-string v1, "notebook"
    aput-object v1, v0, v3
  :L2
  .line 456
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$drawIcon:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L3
  .line 458
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$draw:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 459
    return-void
  :L4
  .line 454
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$15;->val$pack:[Ljava/lang/String;
    aget-object v0, v0, v3
    invoke-static { v0 }, Lapp/personal/habits/Mind;->pack(Ljava/lang/String;)Lapp/personal/habits/Mind$Pack;
    move-result-object v0
    iget-object v0, v0, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
    goto :L1
.end method
