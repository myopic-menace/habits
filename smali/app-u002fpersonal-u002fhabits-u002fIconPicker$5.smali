.class Lapp/personal/habits/IconPicker$5;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "IconPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/IconPicker;->show(Lapp/personal/habits/MainActivity;ILapp/personal/habits/IconPicker$Picked;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$cb:Lapp/personal/habits/IconPicker$Picked;

.method constructor <init>(Lapp/personal/habits/IconPicker$Picked;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 109
    iput-object p1, p0, Lapp/personal/habits/IconPicker$5;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 6
  .prologue
  .line 110
    iget-object v0, p0, Lapp/personal/habits/IconPicker$5;->val$cb:Lapp/personal/habits/IconPicker$Picked;
    const-string v1, ""
    const-string v2, ""
    invoke-interface { v0, v1, v2 }, Lapp/personal/habits/IconPicker$Picked;->on(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
