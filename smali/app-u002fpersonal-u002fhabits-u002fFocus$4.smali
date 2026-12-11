.class Lapp/personal/habits/Focus$4;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus;->show(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 267
    iput-object p1, p0, Lapp/personal/habits/Focus$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 4
  .prologue
  .line 269
    iget-object v0, p0, Lapp/personal/habits/Focus$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Focus;->skip(Landroid/content/Context;)V
  .line 270
    iget-object v0, p0, Lapp/personal/habits/Focus$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->render()V
  .line 271
    return-void
.end method
