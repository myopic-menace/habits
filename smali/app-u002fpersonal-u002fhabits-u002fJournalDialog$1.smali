.class Lapp/personal/habits/JournalDialog$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalDialog;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$h:Lapp/personal/habits/Habit;

.field final synthetic val$pack:Lapp/personal/habits/Mind$Pack;

.field final synthetic val$prompt:[Ljava/lang/String;

.field final synthetic val$pt:Landroid/widget/TextView;

.field final synthetic val$shift:[I

.method constructor <init>([ILapp/personal/habits/Mind$Pack;Lapp/personal/habits/Habit;Ljava/time/LocalDate;[Ljava/lang/String;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 54
    iput-object p1, p0, Lapp/personal/habits/JournalDialog$1;->val$shift:[I
    iput-object p2, p0, Lapp/personal/habits/JournalDialog$1;->val$pack:Lapp/personal/habits/Mind$Pack;
    iput-object p3, p0, Lapp/personal/habits/JournalDialog$1;->val$h:Lapp/personal/habits/Habit;
    iput-object p4, p0, Lapp/personal/habits/JournalDialog$1;->val$day:Ljava/time/LocalDate;
    iput-object p5, p0, Lapp/personal/habits/JournalDialog$1;->val$prompt:[Ljava/lang/String;
    iput-object p6, p0, Lapp/personal/habits/JournalDialog$1;->val$pt:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/4 v5, 0
  .line 56
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$1;->val$shift:[I
    aget v1, v0, v5
    add-int/lit8 v1, v1, 1
    aput v1, v0, v5
  .line 57
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$1;->val$pack:Lapp/personal/habits/Mind$Pack;
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$1;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/JournalDialog$1;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalDialog$1;->val$shift:[I
    aget v3, v3, v5
    invoke-static { v0, v1, v2, v3 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v0
  .line 58
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$1;->val$prompt:[Ljava/lang/String;
    aget-object v1, v1, v5
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    iget-object v0, p0, Lapp/personal/habits/JournalDialog$1;->val$pack:Lapp/personal/habits/Mind$Pack;
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$1;->val$h:Lapp/personal/habits/Habit;
    iget-object v1, v1, Lapp/personal/habits/Habit;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/JournalDialog$1;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalDialog$1;->val$shift:[I
    aget v4, v3, v5
    add-int/lit8 v4, v4, 1
    aput v4, v3, v5
    invoke-static { v0, v1, v2, v4 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 59
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$1;->val$prompt:[Ljava/lang/String;
    aput-object v0, v1, v5
  .line 60
    iget-object v1, p0, Lapp/personal/habits/JournalDialog$1;->val$pt:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 61
    return-void
.end method
