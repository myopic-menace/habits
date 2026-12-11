.class Lapp/personal/habits/MainActivity$4;
.super Ljava/lang/Object;
.implements Landroid/window/OnBackInvokedCallback;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->updateBackCallback()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 310
    iput-object p1, p0, Lapp/personal/habits/MainActivity$4;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onBackInvoked()V
  .registers 2
  .prologue
  .line 311
    iget-object v0, p0, Lapp/personal/habits/MainActivity$4;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/MainActivity;->access$400(Lapp/personal/habits/MainActivity;)V
    return-void
.end method
