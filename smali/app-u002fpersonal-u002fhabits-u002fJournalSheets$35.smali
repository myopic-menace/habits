.class Lapp/personal/habits/JournalSheets$35;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->history(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$days:Ljava/util/List;

.field final synthetic val$j:Ljava/util/TreeMap;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$more:Landroid/widget/TextView;

.field final synthetic val$s:Lapp/personal/habits/JournalSheets$Sheet;

.field final synthetic val$shown:[I

.method constructor <init>(Ljava/util/List;[ILandroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/util/TreeMap;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 8
  .prologue
  .line 835
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$35;->val$days:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$35;->val$shown:[I
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$35;->val$list:Landroid/widget/LinearLayout;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$35;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$35;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$35;->val$j:Ljava/util/TreeMap;
    iput-object p7, p0, Lapp/personal/habits/JournalSheets$35;->val$more:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 11
  .prologue
    const/4 v2, 0
  .line 837
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$35;->val$days:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$35;->val$shown:[I
    aget v1, v1, v2
    add-int/lit8 v1, v1, 20
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v7
  .line 838
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$35;->val$shown:[I
    aget v0, v0, v2
    move v6, v0
  :L0
    if-ge v6, v7, :L1
  .line 839
    iget-object v8, p0, Lapp/personal/habits/JournalSheets$35;->val$list:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$35;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$35;->val$s:Lapp/personal/habits/JournalSheets$Sheet;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$35;->val$days:Ljava/util/List;
    invoke-interface { v0, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/time/LocalDate;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$35;->val$j:Ljava/util/TreeMap;
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$35;->val$days:Ljava/util/List;
    invoke-interface { v5, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lapp/personal/habits/Mind$Day;
    invoke-static { v3, v4, v0, v1 }, Lapp/personal/habits/JournalSheets;->access$800(Lapp/personal/habits/MainActivity;Lapp/personal/habits/JournalSheets$Sheet;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;)Landroid/view/View;
    move-result-object v9
    const/4 v0, -1
    const/4 v1, -2
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$35;->val$a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16672
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v8, v9, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 838
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L0
  :L1
  .line 840
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$35;->val$shown:[I
    aput v7, v0, v2
  .line 841
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$35;->val$more:Landroid/widget/TextView;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$35;->val$days:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v7, v1, :L3
  :L2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 842
    return-void
  :L3
  .line 841
    const/16 v2, 8
    goto :L2
.end method
