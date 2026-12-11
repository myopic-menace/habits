.class Lapp/personal/habits/MindDialogs$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindDialogs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindDialogs;->mood(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$allTags:Ljava/util/LinkedHashSet;

.field final synthetic val$draw:[Ljava/lang/Runnable;

.field final synthetic val$faceHolder:Landroid/widget/LinearLayout;

.field final synthetic val$m:Lapp/personal/habits/Mind$Mood;

.field final synthetic val$tags:Lapp/personal/habits/Flow;

.method constructor <init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;Lapp/personal/habits/Mind$Mood;[Ljava/lang/Runnable;Lapp/personal/habits/Flow;Ljava/util/LinkedHashSet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 89
    iput-object p1, p0, Lapp/personal/habits/MindDialogs$2;->val$faceHolder:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iput-object p4, p0, Lapp/personal/habits/MindDialogs$2;->val$draw:[Ljava/lang/Runnable;
    iput-object p5, p0, Lapp/personal/habits/MindDialogs$2;->val$tags:Lapp/personal/habits/Flow;
    iput-object p6, p0, Lapp/personal/habits/MindDialogs$2;->val$allTags:Ljava/util/LinkedHashSet;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 7
  .prologue
  .line 91
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$faceHolder:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 92
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$faceHolder:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iget v2, v2, Lapp/personal/habits/Mind$Mood;->score:I
    new-instance v3, Lapp/personal/habits/MindDialogs$2$1;
    invoke-direct { v3, p0 }, Lapp/personal/habits/MindDialogs$2$1;-><init>(Lapp/personal/habits/MindDialogs$2;)V
    invoke-static { v1, v2, v3 }, Lapp/personal/habits/MindDialogs;->faces(Landroid/content/Context;ILapp/personal/habits/U$IntCb;)Landroid/widget/LinearLayout;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 99
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$tags:Lapp/personal/habits/Flow;
    invoke-virtual { v0 }, Lapp/personal/habits/Flow;->removeAllViews()V
  .line 100
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$allTags:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 101
    iget-object v2, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v3, v3, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    iget-object v4, p0, Lapp/personal/habits/MindDialogs$2;->val$m:Lapp/personal/habits/Mind$Mood;
    iget-object v4, v4, Lapp/personal/habits/Mind$Mood;->tags:Ljava/util/LinkedHashSet;
    invoke-virtual { v4, v0 }, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v2, v3, v0, v4, v5 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v2
  .line 102
    new-instance v3, Lapp/personal/habits/MindDialogs$2$2;
    invoke-direct { v3, p0, v0 }, Lapp/personal/habits/MindDialogs$2$2;-><init>(Lapp/personal/habits/MindDialogs$2;Ljava/lang/String;)V
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 108
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$tags:Lapp/personal/habits/Flow;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    invoke-static { }, Lapp/personal/habits/MindDialogs;->access$000()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    invoke-direct { v3, v4 }, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual { v0, v2, v3 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
  :L1
  .line 110
    iget-object v0, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    const-string v2, "+ Tag"
    const/4 v3, 0
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v0
  .line 111
    sget v1, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 112
    new-instance v1, Lapp/personal/habits/MindDialogs$2$3;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MindDialogs$2$3;-><init>(Lapp/personal/habits/MindDialogs$2;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 137
    iget-object v1, p0, Lapp/personal/habits/MindDialogs$2;->val$tags:Lapp/personal/habits/Flow;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-static { }, Lapp/personal/habits/MindDialogs;->access$000()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    invoke-direct { v2, v3 }, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual { v1, v0, v2 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 138
    return-void
.end method
