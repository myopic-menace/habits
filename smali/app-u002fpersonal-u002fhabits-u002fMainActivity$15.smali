.class Lapp/personal/habits/MainActivity$15;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MainActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MainActivity;->renderPage()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MainActivity;

.method constructor <init>(Lapp/personal/habits/MainActivity;)V
  .registers 2
  .prologue
  .line 570
    iput-object p1, p0, Lapp/personal/habits/MainActivity$15;->this$0:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 571
    iget-object v0, p0, Lapp/personal/habits/MainActivity$15;->this$0:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->history(Lapp/personal/habits/MainActivity;)V
    return-void
.end method
