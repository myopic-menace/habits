.class Lapp/personal/habits/MindDialogs$3;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->mood(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 148
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$3;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$3;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 6
  .prologue
  .line 150
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$3;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Check-in cleared"
    new-instance v2, Lapp/personal/habits/MindDialogs$3$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MindDialogs$3$1;-><init>(Lapp/personal/habits/MindDialogs$3;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 153
    return-void
.end method
