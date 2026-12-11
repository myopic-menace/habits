.class Lapp/personal/habits/JournalSheets$Sheet$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;-><init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;)V
  .registers 2
  .prologue
  .line 80
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$2;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 81
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$2;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
    return-void
.end method
