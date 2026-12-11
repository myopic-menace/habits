.class Lapp/personal/habits/JournalSheets$Sheet$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/JournalSheets$Sheet;

.method constructor <init>(Lapp/personal/habits/JournalSheets$Sheet;)V
  .registers 2
  .prologue
  .line 153
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 155
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0, v2 }, Lapp/personal/habits/JournalSheets$Sheet;->access$002(Lapp/personal/habits/JournalSheets$Sheet;Z)Z
    move v1, v2
    move v3, v2
  :L0
  .line 157
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$100(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L4
  .line 158
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$100(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/JournalSheets$Sheet$Filled;
    invoke-interface { v0 }, Lapp/personal/habits/JournalSheets$Sheet$Filled;->is()Z
    move-result v4
  .line 159
    if-eqz v4, :L1
    add-int/lit8 v3, v3, 1
  :L1
  .line 160
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$200(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    if-eqz v4, :L3
    move v4, v2
  :L2
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 157
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 160
    const/4 v4, 4
    goto :L2
  :L4
  .line 162
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$300(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/widget/LinearLayout;
    move-result-object v0
    if-nez v0, :L6
  :L5
  .line 167
    return-void
  :L6
  .line 163
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$400(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/widget/TextView;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " of "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v2 }, Lapp/personal/habits/JournalSheets$Sheet;->access$100(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " sections"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 164
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$500(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, v3
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 165
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$600(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets$Sheet;->access$100(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    sub-int/2addr v1, v3
    int-to-float v1, v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 166
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet$3;->this$0:Lapp/personal/habits/JournalSheets$Sheet;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets$Sheet;->access$300(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->requestLayout()V
    goto :L5
.end method
