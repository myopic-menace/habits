.class Lapp/personal/habits/MainActivity$23;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.field final synthetic val$r:Ljava/lang/Runnable;

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 682
    iput-object p1, p0, Lapp/personal/habits/MainActivity$23;->this$0:Lapp/personal/habits/MainActivity;
    iput-object p2, p0, Lapp/personal/habits/MainActivity$23;->val$r:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 4
  .prologue
  .line 683
    iget-object v0, p0, Lapp/personal/habits/MainActivity$23;->val$r:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
