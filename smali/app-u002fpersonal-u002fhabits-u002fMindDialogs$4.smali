.class Lapp/personal/habits/MindDialogs$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->mood(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$m:Lapp/personal/habits/Mind$Mood;

.field final synthetic val$note:Landroid/widget/EditText;

.method constructor <init>(Lapp/personal/habits/Mind$Mood;Lapp/personal/habits/MainActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 158
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$4;->val$m:Lapp/personal/habits/Mind$Mood;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$4;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/MindDialogs$4;->val$note:Landroid/widget/EditText;
    iput-object p4, p0, Lapp/personal/habits/MindDialogs$4;->val$dlg:Landroid/app/AlertDialog;
    iput-object p5, p0, Lapp/personal/habits/MindDialogs$4;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 6
  .prologue
  .line 160
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$m:Lapp/personal/habits/Mind$Mood;
    iget v0, v0, Lapp/personal/habits/Mind$Mood;->score:I
    const/4 v1, 1
    if-ge v0, v1, :L1
  .line 161
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Pick a face first"
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L0
  .line 170
    return-void
  :L1
  .line 164
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$m:Lapp/personal/habits/Mind$Mood;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$4;->val$note:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Mood;->note:Ljava/lang/String;
  .line 165
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 166
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Checked in \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-object v2, Lapp/personal/habits/Mind;->MOOD_NAMES:[Ljava/lang/String;
    iget-object v3, p0, Lapp/personal/habits/MindDialogs$4;->val$m:Lapp/personal/habits/Mind$Mood;
    iget v3, v3, Lapp/personal/habits/Mind$Mood;->score:I
    add-int/lit8 v3, v3, -1
    aget-object v2, v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lapp/personal/habits/MindDialogs$4$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/MindDialogs$4$1;-><init>(Lapp/personal/habits/MindDialogs$4;)V
    invoke-virtual { v0, v1, v2 }, Lapp/personal/habits/MainActivity;->undoable(Ljava/lang/String;Ljava/lang/Runnable;)V
  .line 169
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$4;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$4;->val$day:Ljava/time/LocalDate;
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$4;->val$m:Lapp/personal/habits/Mind$Mood;
    iget v2, v2, Lapp/personal/habits/Mind$Mood;->score:I
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/MindDialogs;->offerLowDay(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
    goto :L0
.end method
