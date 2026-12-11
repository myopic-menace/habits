.class Lapp/personal/habits/JournalSheets$Sheet$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$addHint:Ljava/lang/String;

.field final synthetic val$draw:[Ljava/lang/Runnable;

.field final synthetic val$f:Lapp/personal/habits/Flow;

.field final synthetic val$known:Ljava/util/List;

.field final synthetic val$picked:Ljava/util/Collection;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/Flow;Ljava/util/List;Ljava/util/Collection;[Ljava/lang/Runnable;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 269
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$f:Lapp/personal/habits/Flow;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$known:Ljava/util/List;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$picked:Ljava/util/Collection;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$draw:[Ljava/lang/Runnable;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$addHint:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 8
  .prologue
    const/4 v6, -2
  .line 271
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$f:Lapp/personal/habits/Flow;
    invoke-virtual { v0 }, Lapp/personal/habits/Flow;->removeAllViews()V
  .line 272
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$known:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 273
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v2, v2, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v3, v3, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$picked:Ljava/util/Collection;
    invoke-interface { v4, v0 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v4
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v2, v3, v0, v4, v5 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v2
  .line 274
    new-instance v3, Lapp/personal/habits/JournalSheets$Sheet$7$1;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/JournalSheets$Sheet$7$1;-><init>(Lapp/personal/habits/JournalSheets$Sheet$7;Ljava/lang/String;)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 282
    new-instance v3, Lapp/personal/habits/JournalSheets$Sheet$7$2;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/JournalSheets$Sheet$7$2;-><init>(Lapp/personal/habits/JournalSheets$Sheet$7;Ljava/lang/String;)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 294
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$f:Lapp/personal/habits/Flow;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v3, v6, v6 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
  :L1
  .line 296
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, v0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v1, v1, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v2, "+ Add"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v0
  .line 297
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 298
    new-instance v1, Lapp/personal/habits/JournalSheets$Sheet$7$3;
    invoke-direct { v1, p0 }, Lapp/personal/habits/JournalSheets$Sheet$7$3;-><init>(Lapp/personal/habits/JournalSheets$Sheet$7;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 309
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$7;->val$f:Lapp/personal/habits/Flow;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v2, v6, v6 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 310
    return-void
.end method
