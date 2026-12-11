.class Lapp/personal/habits/JournalDialog$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "JournalDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$fields:Ljava/util/List;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$habitId:Ljava/lang/String;

.field final synthetic val$n:I

.field final synthetic val$prompt:[Ljava/lang/String;

.method constructor <init>([Ljava/lang/String;Ljava/util/List;ILandroid/app/AlertDialog;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Habit;Ljava/lang/String;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 9
  .prologue
  .line 92
    iput-object p1, p0, Lapp/personal/habits/JournalDialog$2;->val$prompt:[Ljava/lang/String;
    iput-object p2, p0, Lapp/personal/habits/JournalDialog$2;->val$fields:Ljava/util/List;
    iput p3, p0, Lapp/personal/habits/JournalDialog$2;->val$n:I
    iput-object p4, p0, Lapp/personal/habits/JournalDialog$2;->val$dlg:Landroid/app/AlertDialog;
    iput-object p5, p0, Lapp/personal/habits/JournalDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p6, p0, Lapp/personal/habits/JournalDialog$2;->val$h:Lapp/personal/habits/Habit;
    iput-object p7, p0, Lapp/personal/habits/JournalDialog$2;->val$habitId:Ljava/lang/String;
    iput-object p8, p0, Lapp/personal/habits/JournalDialog$2;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 94
    new-instance v2, Lapp/personal/habits/Mind$Entry;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$Entry;-><init>()V
  .line 95
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$2;->val$prompt:[Ljava/lang/String;
    aget-object v0, v0, v1
    iput-object v0, v2, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 96
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$2;->val$fields:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iget-object v4, v2, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 97
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v0
    iget v3, p0, Lapp/personal/habits/JournalDialog$2;->val$n:I
    if-ne v0, v3, :L4
    const/4 v0, 1
  :L2
  .line 99
    const/16 v1, 16
    invoke-virtual { p1, v1 }, Landroid/view/View;->performHapticFeedback(I)Z
  .line 100
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$2;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v1 }, Landroid/app/AlertDialog;->dismiss()V
  .line 101
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$2;->val$a:Lapp/personal/habits/MainActivity;
    if-eqz v0, :L5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lapp/personal/habits/JournalDialog$2;->val$h:Lapp/personal/habits/Habit;
    iget-object v3, v3, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " \u00b7 saved"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L3
    new-instance v3, Lapp/personal/habits/JournalDialog$2$1;
    invoke-direct { v3, p0, v2 }, Lapp/personal/habits/JournalDialog$2$1;-><init>(Lapp/personal/habits/JournalDialog$2;Lapp/personal/habits/Mind$Entry;)V
    invoke-virtual { v1, v0, v3 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 104
    return-void
  :L4
    move v0, v1
  .line 97
    goto :L2
  :L5
  .line 101
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Saved \u00b7 "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Entry;->filled()I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " of "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v3, p0, Lapp/personal/habits/JournalDialog$2;->val$n:I
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L3
.end method
