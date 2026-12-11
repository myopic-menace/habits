.class Lapp/personal/habits/JournalSheets$28;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$sync:[Z

.field final synthetic val$syncChip:Landroid/widget/TextView;

.method constructor <init>(Landroid/widget/TextView;[ZLapp/personal/habits/MainActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 716
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$28;->val$syncChip:Landroid/widget/TextView;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$28;->val$sync:[Z
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$28;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 718
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$28;->val$syncChip:Landroid/widget/TextView;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$28;->val$sync:[Z
    aget-boolean v0, v0, v4
    if-eqz v0, :L1
    const-string v0, "\ue00b  Check off matching habits"
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 719
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$28;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$28;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$28;->val$syncChip:Landroid/widget/TextView;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$28;->val$sync:[Z
    aget-boolean v3, v3, v4
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 720
    return-void
  :L1
  .line 718
    const-string v0, "Check off matching habits"
    goto :L0
.end method
