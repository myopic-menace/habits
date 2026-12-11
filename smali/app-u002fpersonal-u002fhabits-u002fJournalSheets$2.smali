.class Lapp/personal/habits/JournalSheets$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$prompt:[Ljava/lang/String;

.field final synthetic val$pt:Landroid/widget/TextView;

.field final synthetic val$shift:[I

.method constructor <init>([I[Ljava/lang/String;Ljava/time/LocalDate;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 409
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$2;->val$shift:[I
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$2;->val$prompt:[Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$2;->val$day:Ljava/time/LocalDate;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$2;->val$pt:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
    const/4 v5, 0
  .line 411
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$2;->val$shift:[I
    aget v1, v0, v5
    add-int/lit8 v1, v1, 1
    aput v1, v0, v5
  .line 412
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$2;->val$prompt:[Ljava/lang/String;
    sget-object v1, Lapp/personal/habits/Mind;->GRATITUDE:Lapp/personal/habits/Mind$Pack;
    const-string v2, "morning"
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$2;->val$day:Ljava/time/LocalDate;
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$2;->val$shift:[I
    aget v4, v4, v5
    invoke-static { v1, v2, v3, v4 }, Lapp/personal/habits/Mind;->prompt(Lapp/personal/habits/Mind$Pack;Ljava/lang/String;Ljava/time/LocalDate;I)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v5
  .line 413
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$2;->val$pt:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$2;->val$prompt:[Ljava/lang/String;
    aget-object v1, v1, v5
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 414
    return-void
.end method
