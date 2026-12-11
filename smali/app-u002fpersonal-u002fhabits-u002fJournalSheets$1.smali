.class Lapp/personal/habits/JournalSheets$1;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->ask(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Lapp/personal/habits/JournalSheets$Str;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$cb:Lapp/personal/habits/JournalSheets$Str;

.field final synthetic val$e:Landroid/widget/EditText;

.method constructor <init>(Landroid/widget/EditText;Lapp/personal/habits/JournalSheets$Str;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 370
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$1;->val$e:Landroid/widget/EditText;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$1;->val$cb:Lapp/personal/habits/JournalSheets$Str;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 5
  .prologue
  .line 372
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$1;->val$e:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  .line 373
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$1;->val$cb:Lapp/personal/habits/JournalSheets$Str;
    invoke-interface { v1, v0 }, Lapp/personal/habits/JournalSheets$Str;->set(Ljava/lang/String;)V
  :L0
  .line 374
    return-void
.end method
