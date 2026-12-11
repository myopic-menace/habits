.class Lapp/personal/habits/JournalSheets$Sheet$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$cb:Lapp/personal/habits/U$IntCb;

.field final synthetic val$draw:[Ljava/lang/Runnable;

.field final synthetic val$f:Lapp/personal/habits/Flow;

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$sel:[I

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/Flow;[Ljava/lang/String;[ILapp/personal/habits/U$IntCb;[Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 239
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$f:Lapp/personal/habits/Flow;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$labels:[Ljava/lang/String;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$sel:[I
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$cb:Lapp/personal/habits/U$IntCb;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$draw:[Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .prologue
    const/4 v7, -2
    const/4 v1, 0
  .line 241
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$f:Lapp/personal/habits/Flow;
    invoke-virtual { v0 }, Lapp/personal/habits/Flow;->removeAllViews()V
    move v0, v1
  :L0
  .line 242
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$labels:[Ljava/lang/String;
    array-length v2, v2
    if-ge v0, v2, :L3
  .line 244
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v3, v2, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v4, v2, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$labels:[Ljava/lang/String;
    aget-object v5, v2, v0
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$sel:[I
    aget v2, v2, v1
    if-ne v2, v0, :L2
    const/4 v2, 1
  :L1
    sget v6, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3, v4, v5, v2, v6 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v2
  .line 245
    new-instance v3, Lapp/personal/habits/JournalSheets$Sheet$6$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/JournalSheets$Sheet$6$1;-><init>(Lapp/personal/habits/JournalSheets$Sheet$6;I)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 254
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet$6;->val$f:Lapp/personal/habits/Flow;
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v4, v7, v7 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v2, v4 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 242
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    move v2, v1
  .line 244
    goto :L1
  :L3
  .line 256
    return-void
.end method
