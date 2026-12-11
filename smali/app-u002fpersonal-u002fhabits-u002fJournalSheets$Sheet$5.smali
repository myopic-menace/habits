.class Lapp/personal/habits/JournalSheets$Sheet$5;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;)V
  .registers 2
  .prologue
  .line 224
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$5;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 3
  .prologue
  .line 227
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$5;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-virtual { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 225
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
  .prologue
  .line 226
    return-void
.end method
