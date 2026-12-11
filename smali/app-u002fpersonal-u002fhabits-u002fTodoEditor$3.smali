.class Lapp/personal/habits/TodoEditor$3;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$every:[I

.field final synthetic val$rep:[Lapp/personal/habits/Repeat;

.field final synthetic val$unitText:Landroid/widget/TextView;

.method constructor <init>([ILandroid/widget/TextView;[Lapp/personal/habits/Repeat;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 155
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$3;->val$every:[I
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$3;->val$unitText:Landroid/widget/TextView;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$3;->val$rep:[Lapp/personal/habits/Repeat;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 156
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$3;->val$every:[I
    aput p1, v0, v2
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$3;->val$unitText:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$3;->val$rep:[Lapp/personal/habits/Repeat;
    aget-object v1, v1, v2
    invoke-static { v1, p1 }, Lapp/personal/habits/TodoEditor;->access$000(Lapp/personal/habits/Repeat;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
