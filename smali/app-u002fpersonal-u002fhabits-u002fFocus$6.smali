.class Lapp/personal/habits/Focus$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Focus.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Focus;->show(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$draw:[Ljava/lang/Runnable;

.field final synthetic val$presets:Landroid/widget/LinearLayout;

.field final synthetic val$steps:Landroid/widget/LinearLayout;

.field final synthetic val$sum:Landroid/widget/TextView;

.field final synthetic val$v:[I

.method constructor <init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;[I[Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 296
    iput-object p1, p0, Lapp/personal/habits/Focus$6;->val$presets:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    iput-object p4, p0, Lapp/personal/habits/Focus$6;->val$draw:[Ljava/lang/Runnable;
    iput-object p5, p0, Lapp/personal/habits/Focus$6;->val$steps:Landroid/widget/LinearLayout;
    iput-object p6, p0, Lapp/personal/habits/Focus$6;->val$sum:Landroid/widget/TextView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 14
  .prologue
    const/high16 v12, 16640
    const/4 v11, 2
    const/4 v3, 1
    const/4 v7, 0
  .line 298
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$presets:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 299
    const/4 v0, 0
    move v4, v7
  :L0
  .line 300
    invoke-static { }, Lapp/personal/habits/Focus;->access$000()[[I
    move-result-object v1
    array-length v1, v1
    if-ge v4, v1, :L9
  .line 301
    rem-int/lit8 v1, v4, 2
    if-nez v1, :L2
  .line 302
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 303
    if-nez v4, :L6
    move v0, v7
  :L1
    invoke-virtual { v1, v7, v0, v7, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 304
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$presets:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v0, v1
  :L2
  .line 306
    invoke-static { }, Lapp/personal/habits/Focus;->access$000()[[I
    move-result-object v1
    aget-object v5, v1, v4
  .line 307
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v1, v1, v7
    aget v2, v5, v7
    if-ne v1, v2, :L7
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v1, v1, v3
    aget v2, v5, v3
    if-ne v1, v2, :L7
    move v1, v3
  :L3
  .line 308
    iget-object v6, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v8, v2, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Lapp/personal/habits/Focus;->access$100()[Ljava/lang/String;
    move-result-object v9
    aget-object v9, v9, v4
    invoke-virtual { v2, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v9, " \u00b7 "
    invoke-virtual { v2, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    aget v2, v5, v3
    if-nez v2, :L8
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "every "
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget v10, v5, v7
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  :L4
    invoke-virtual { v9, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    sget v9, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v6, v8, v2, v1, v9 }, Lapp/personal/habits/U;->chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
    move-result-object v1
  .line 310
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
    invoke-static { v1 }, Lapp/personal/habits/Glyph;->tight(Landroid/widget/TextView;)V
  .line 311
    new-instance v2, Lapp/personal/habits/Focus$6$1;
    invoke-direct { v2, p0, v5 }, Lapp/personal/habits/Focus$6$1;-><init>(Lapp/personal/habits/Focus$6;[I)V
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 318
    const/high16 v2, 16256
    invoke-static { v2 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
  .line 319
    rem-int/lit8 v5, v4, 2
    if-ne v5, v3, :L5
    iget-object v5, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v5, v12 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  :L5
  .line 320
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 300
    add-int/lit8 v1, v4, 1
    move v4, v1
    goto/16 :L0
  :L6
  .line 303
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v12 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    goto/16 :L1
  :L7
    move v1, v7
  .line 307
    goto :L3
  :L8
  .line 308
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    aget v10, v5, v7
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v10, "/"
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget v10, v5, v3
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L4
  :L9
  .line 322
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$steps:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 323
    iget-object v6, p0, Lapp/personal/habits/Focus$6;->val$steps:Landroid/widget/LinearLayout;
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v1, v1, v3
    if-nez v1, :L13
    const-string v1, "Nudge every (min)"
  :L10
    iget-object v2, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v2, v2, v7
    const/16 v4, 120
    new-instance v5, Lapp/personal/habits/Focus$6$2;
    invoke-direct { v5, p0 }, Lapp/personal/habits/Focus$6$2;-><init>(Lapp/personal/habits/Focus$6;)V
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/Focus;->access$200(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 326
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$steps:Landroid/widget/LinearLayout;
    iget-object v4, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    const-string v5, "Break (min, 0 = just a nudge)"
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v6, v1, v3
    const/16 v8, 30
    new-instance v9, Lapp/personal/habits/Focus$6$3;
    invoke-direct { v9, p0 }, Lapp/personal/habits/Focus$6$3;-><init>(Lapp/personal/habits/Focus$6;)V
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/Focus;->access$200(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 329
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$steps:Landroid/widget/LinearLayout;
    iget-object v4, p0, Lapp/personal/habits/Focus$6;->val$a:Lapp/personal/habits/MainActivity;
    const-string v5, "Rounds (0 = until you stop)"
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v6, v1, v11
    const/16 v8, 12
    new-instance v9, Lapp/personal/habits/Focus$6$4;
    invoke-direct { v9, p0 }, Lapp/personal/habits/Focus$6$4;-><init>(Lapp/personal/habits/Focus$6;)V
    invoke-static/range { v4 .. v9 }, Lapp/personal/habits/Focus;->access$200(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 332
    iget-object v1, p0, Lapp/personal/habits/Focus$6;->val$sum:Landroid/widget/TextView;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v2, v2, v7
    iget-object v4, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v4, v4, v3
    invoke-static { v2, v4 }, Lapp/personal/habits/FocusPlan;->describe(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v7 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v2, v2, v7
    iget-object v4, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v4, v4, v3
  .line 333
    invoke-static { v2, v4 }, Lapp/personal/habits/FocusPlan;->describe(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 334
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v0, v0, v11
    if-lez v0, :L15
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, ", "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v4, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v4, v4, v11
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    iget-object v0, p0, Lapp/personal/habits/Focus$6;->val$v:[I
    aget v0, v0, v11
    if-ne v0, v3, :L14
    const-string v0, " round."
  :L11
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L12
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 332
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 335
    return-void
  :L13
  .line 323
    const-string v1, "Focus (min)"
    goto/16 :L10
  :L14
  .line 334
    const-string v0, " rounds."
    goto :L11
  :L15
    const-string v0, ", until you stop."
    goto :L12
.end method
