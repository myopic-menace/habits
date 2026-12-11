.class Lapp/personal/habits/JournalSheets$Sheet$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$chev:Landroid/widget/ImageView;

.field final synthetic val$content:Landroid/widget/LinearLayout;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 195
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->val$content:Landroid/widget/LinearLayout;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->val$chev:Landroid/widget/ImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 197
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->val$content:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getVisibility()I
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L0
  .line 198
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->val$content:Landroid/widget/LinearLayout;
    if-eqz v0, :L4
  :L1
    invoke-virtual { v2, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 199
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->val$chev:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    if-eqz v0, :L5
    const/high16 v0, 17204
  :L2
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 160
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 200
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$4;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-virtual { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
  .line 201
    return-void
  :L3
    move v0, v1
  .line 197
    goto :L0
  :L4
  .line 198
    const/16 v1, 8
    goto :L1
  :L5
  .line 199
    const/4 v0, 0
    goto :L2
.end method
