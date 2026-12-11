.class Lapp/personal/habits/HabitEditor$1;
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

.field final synthetic val$color:[I

.field final synthetic val$emoji:[Ljava/lang/String;

.field final synthetic val$icon:[Ljava/lang/String;

.field final synthetic val$iconBtn:Lapp/personal/habits/Ring$RingView;

.field final synthetic val$name:Landroid/widget/EditText;

.method constructor <init>([I[Ljava/lang/String;[Ljava/lang/String;Landroid/widget/EditText;Lapp/personal/habits/Ring$RingView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 103
    iput-object p1, p0, Lapp/personal/habits/HabitEditor$1;->val$color:[I
    iput-object p2, p0, Lapp/personal/habits/HabitEditor$1;->val$icon:[Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/HabitEditor$1;->val$emoji:[Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/HabitEditor$1;->val$name:Landroid/widget/EditText;
    iput-object p5, p0, Lapp/personal/habits/HabitEditor$1;->val$iconBtn:Lapp/personal/habits/Ring$RingView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 105
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$1;->val$color:[I
    aget v0, v0, v3
    invoke-static { v0 }, Lapp/personal/habits/Ring$Look;->plain(I)Lapp/personal/habits/Ring$Look;
    move-result-object v1
  .line 106
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$1;->val$icon:[Ljava/lang/String;
    aget-object v0, v0, v3
    iput-object v0, v1, Lapp/personal/habits/Ring$Look;->icon:Ljava/lang/String;
  .line 107
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$1;->val$emoji:[Ljava/lang/String;
    aget-object v0, v0, v3
    iput-object v0, v1, Lapp/personal/habits/Ring$Look;->emoji:Ljava/lang/String;
  .line 108
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$1;->val$name:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 109
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
    const-string v0, "+"
  :L0
    iput-object v0, v1, Lapp/personal/habits/Ring$Look;->letter:Ljava/lang/String;
  .line 110
    iget-object v0, p0, Lapp/personal/habits/HabitEditor$1;->val$iconBtn:Lapp/personal/habits/Ring$RingView;
    invoke-virtual { v0, v1 }, Lapp/personal/habits/Ring$RingView;->set(Lapp/personal/habits/Ring$Look;)V
  .line 111
    return-void
  :L1
  .line 109
    const/4 v2, 1
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->offsetByCodePoints(II)I
    move-result v2
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method
