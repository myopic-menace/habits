.class Lapp/personal/habits/JournalSheets$Sheet$8;
.super Ljava/lang/Object;
.implements Lapp/personal/habits/U$IntCb;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->stepperRow(Landroid/widget/LinearLayout;Ljava/lang/String;IILapp/personal/habits/U$IntCb;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$cb:Lapp/personal/habits/U$IntCb;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/U$IntCb;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 320
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$8;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$8;->val$cb:Lapp/personal/habits/U$IntCb;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public set(I)V
  .registers 3
  .prologue
  .line 322
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$8;->val$cb:Lapp/personal/habits/U$IntCb;
    invoke-interface { v0, p1 }, Lapp/personal/habits/U$IntCb;->set(I)V
  .line 323
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$8;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-virtual { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
  .line 324
    return-void
.end method
