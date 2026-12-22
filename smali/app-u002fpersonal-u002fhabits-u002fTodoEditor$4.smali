.class Lapp/personal/habits/TodoEditor$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "TodoEditor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/TodoEditor;->show(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$drawSubs:[Ljava/lang/Runnable;

.field final synthetic val$subList:Landroid/widget/LinearLayout;

.field final synthetic val$subs:Ljava/util/ArrayList;

.method constructor <init>(Landroid/widget/LinearLayout;Ljava/util/ArrayList;Lapp/personal/habits/MainActivity;[Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 277
    iput-object p1, p0, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    iput-object p2, p0, Lapp/personal/habits/TodoEditor$4;->val$subs:Ljava/util/ArrayList;
    iput-object p3, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/TodoEditor$4;->val$drawSubs:[Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 13
  .prologue
    const/4 v11, 1
    const v3, -0x342c18
    const/high16 v10, 16752
    const/high16 v9, 16640
    const/high16 v8, 16256
  .line 279
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 280
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4;->val$subs:Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo$Sub;
  .line 281
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 282
    iget-object v6, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    iget-boolean v1, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-eqz v1, :L3
    const-string v1, "square-check"
  :L1
    iget-boolean v2, v0, Lapp/personal/habits/Todo$Sub;->done:Z
    if-eqz v2, :L4
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
  :L2
    const/16 v7, 20
    invoke-static { v6, v1, v2, v7 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
  .line 283
    new-instance v2, Lapp/personal/habits/TodoEditor$4$1;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/TodoEditor$4$1;-><init>(Lapp/personal/habits/TodoEditor$4;Lapp/personal/habits/Todo$Sub;)V
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 286
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 287
    new-instance v1, Landroid/widget/EditText;
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v2 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 288
    iget-object v2, v0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 289
    invoke-virtual { v1, v11 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 290
    invoke-virtual { v1, v10 }, Landroid/widget/EditText;->setTextSize(F)V
  .line 291
    const/16 v2, 16385
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setInputType(I)V
  .line 292
    new-instance v2, Lapp/personal/habits/TodoEditor$4$2;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/TodoEditor$4$2;-><init>(Lapp/personal/habits/TodoEditor$4;Lapp/personal/habits/Todo$Sub;)V
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 297
    invoke-static { v8 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
  .line 298
    iget-object v6, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v6, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 299
    invoke-virtual { v5, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 300
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    const-string v2, "x"
    const/16 v6, 32
    const/4 v7, 0
    invoke-static { v1, v2, v3, v6, v7 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v1
  .line 301
    new-instance v2, Lapp/personal/habits/TodoEditor$4$3;
    invoke-direct { v2, p0, v0 }, Lapp/personal/habits/TodoEditor$4$3;-><init>(Lapp/personal/habits/TodoEditor$4;Lapp/personal/habits/Todo$Sub;)V
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 304
    invoke-virtual { v5, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 305
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L0
  :L3
  .line 282
    const-string v1, "square"
    goto :L1
  :L4
    move v2, v3
    goto :L2
  :L5
  .line 307
    iget-object v0, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 308
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    const-string v2, "plus"
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v4, 20
    invoke-static { v1, v2, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 309
    new-instance v1, Landroid/widget/EditText;
    iget-object v2, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v2 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 310
    const-string v2, "Add a step"
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 311
    invoke-virtual { v1, v11 }, Landroid/widget/EditText;->setSingleLine(Z)V
  .line 312
    invoke-virtual { v1, v10 }, Landroid/widget/EditText;->setTextSize(F)V
  .line 313
    const/4 v2, 5
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setImeOptions(I)V
  .line 314
    const/16 v2, 16385
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setInputType(I)V
  .line 315
    invoke-static { v8 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
  .line 316
    iget-object v3, p0, Lapp/personal/habits/TodoEditor$4;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 317
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 318
    new-instance v2, Lapp/personal/habits/TodoEditor$4$4;
    invoke-direct { v2, p0, v1 }, Lapp/personal/habits/TodoEditor$4$4;-><init>(Lapp/personal/habits/TodoEditor$4;Landroid/widget/EditText;)V
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V
  .line 334
    iget-object v1, p0, Lapp/personal/habits/TodoEditor$4;->val$subList:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 335
    return-void
.end method
