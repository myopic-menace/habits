.class final Lapp/personal/habits/U;
.super Ljava/lang/Object;
.source "U.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/U$Theme;,
    Lapp/personal/habits/U$IntCb;
  }
.end annotation

.field final static MATCH:I = -1

.field final static WRAP:I = -2

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static chip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;ZI)Landroid/widget/TextView;
  .registers 10
  .prologue
    const/high16 v4, 16640
    const/high16 v3, 16736
  .line 138
    if-eqz p3, :L1
    move v0, p4
  :L0
    const/4 v1, 1
    invoke-static { p0, p2, v3, v0, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 139
    const/16 v1, 17
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 140
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 141
    invoke-static { p0, p1, v0, p3, p4 }, Lapp/personal/habits/U;->styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .line 142
    return-object v0
  :L1
  .line 138
    const v0, -985862
    goto :L0
.end method

.method static collapse(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 193
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v0
  .line 194
    if-gtz v0, :L1
  .line 195
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 212
    return-void
  :L1
  .line 198
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 199
    const/4 v2, 2
    new-array v2, v2, [I
    aput v0, v2, v3
    const/4 v0, 1
    aput v3, v2, v0
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 200
    const-wide/16 v2, 170
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 201
    new-instance v2, Lapp/personal/habits/U$3;
    invoke-direct { v2, v1, p0 }, Lapp/personal/habits/U$3;-><init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 208
    new-instance v1, Lapp/personal/habits/U$4;
    invoke-direct { v1, p1 }, Lapp/personal/habits/U$4;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 211
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
.end method

.method static date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
  .registers 6
  .prologue
    const-wide/16 v2, 1
  .line 121
    invoke-virtual { p0, p1 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "Today"
  :L0
  .line 125
    return-object v0
  :L1
  .line 122
    invoke-virtual { p1, v2, v3 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "Tomorrow"
    goto :L0
  :L2
  .line 123
    invoke-virtual { p1, v2, v3 }, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "Yesterday"
    goto :L0
  :L3
  .line 124
    invoke-virtual { p0 }, Ljava/time/LocalDate;->getYear()I
    move-result v0
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getYear()I
    move-result v1
    if-ne v0, v1, :L5
    const-string v0, "EEE, MMM d"
  :L4
  .line 125
    invoke-static { v0 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L5
  .line 124
    const-string v0, "EEE, MMM d, yyyy"
    goto :L4
.end method

.method static describe(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .prologue
  .line 174
    const/4 v0, -1
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    sparse-switch v1, :L26
  :L0
    packed-switch v0, :L27
  .line 187
    const/16 v0, 45
    const/16 v1, 32
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 174
    const-string v1, "x"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 0
    goto :L0
  :L3
    const-string v1, "plus"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
    goto :L0
  :L4
    const-string v1, "minus"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 2
    goto :L0
  :L5
    const-string v1, "chevron-left"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 3
    goto :L0
  :L6
    const-string v1, "chevron-right"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 4
    goto :L0
  :L7
    const-string v1, "dots-vertical"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 5
    goto :L0
  :L8
    const-string v1, "pencil"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 6
    goto :L0
  :L9
    const-string v1, "check"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 7
    goto :L0
  :L10
    const-string v1, "trash"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/16 v0, 8
    goto :L0
  :L11
    const-string v1, "arrows-shuffle"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/16 v0, 9
    goto :L0
  :L12
    const-string v1, "dice-5"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/16 v0, 10
    goto :L0
  :L13
    const-string v1, "history"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/16 v0, 11
    goto/16 :L0
  :L14
  .line 175
    const-string v0, "Close"
    goto :L1
  :L15
  .line 176
    const-string v0, "Add"
    goto/16 :L1
  :L16
  .line 177
    const-string v0, "Less"
    goto/16 :L1
  :L17
  .line 178
    const-string v0, "Back"
    goto/16 :L1
  :L18
  .line 179
    const-string v0, "Next"
    goto/16 :L1
  :L19
  .line 180
    const-string v0, "More options"
    goto/16 :L1
  :L20
  .line 181
    const-string v0, "Edit"
    goto/16 :L1
  :L21
  .line 182
    const-string v0, "Done"
    goto/16 :L1
  :L22
  .line 183
    const-string v0, "Delete"
    goto/16 :L1
  :L23
  .line 184
    const-string v0, "Different prompt"
    goto/16 :L1
  :L24
  .line 185
    const-string v0, "Pick one for me"
    goto/16 :L1
  :L25
  .line 186
    const-string v0, "History"
    goto/16 :L1
  .line 174
  :L26
  .sparse-switch
    -1365045834 -> :L11
    -1332034673 -> :L12
    -991851251 -> :L8
    -734622710 -> :L6
    120 -> :L2
    3444122 -> :L3
    94627080 -> :L9
    103901296 -> :L4
    110621496 -> :L10
    530309209 -> :L5
    926934164 -> :L13
    1335359897 -> :L7
  .end sparse-switch
  :L27
  .packed-switch 0
    :L14
    :L15
    :L16
    :L17
    :L18
    :L19
    :L20
    :L21
    :L22
    :L23
    :L24
    :L25
  .end packed-switch
.end method

.method static dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
  .registers 3
  .prologue
  .line 270
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-static { }, Lapp/personal/habits/Glass;->dialogTheme()I
    move-result v1
    invoke-direct { v0, p0, v1 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V
    return-object v0
.end method

.method static dp(Landroid/content/Context;F)I
  .registers 4
  .prologue
  .line 39
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    const/high16 v1, 16128
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method static glassDialog(Landroid/content/Context;Landroid/app/AlertDialog;)V
  .registers 4
  .prologue
  .line 265
    invoke-virtual { p1 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/high16 v1, 16848
    invoke-static { p0, v1 }, Lapp/personal/habits/Glass;->panel(Landroid/content/Context;F)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 266
    return-void
.end method

.method static hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
  .registers 3
  .prologue
  .line 74
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 75
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 76
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 77
    return-object v0
.end method

.method static header(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
  .registers 11
  .prologue
    const/4 v1, 0
    const/high16 v4, 16512
  .line 248
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 249
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v3, 16736
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16640
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v2, v0, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 250
    if-eqz p1, :L0
  .line 251
    const/16 v0, 16
    invoke-static { p0, p1, p4, v0 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
  .line 252
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 254
    invoke-virtual { p2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    const/high16 v3, 16696
    const/4 v4, 1
    invoke-static { p0, v0, v3, p4, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v3
  .line 255
    const v0, 1034147594
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 256
    const/high16 v0, 16256
    invoke-static { v0 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
  .line 257
    if-eqz p1, :L3
    const/high16 v0, 16576
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  :L1
    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 258
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 259
    if-eqz p3, :L2
    const/high16 v0, 16704
    const v3, -2695445
    invoke-static { p0, p3, v0, v3, v1 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L2
  .line 260
    return-object v2
  :L3
    move v0, v1
  .line 257
    goto :L1
.end method

.method static hold(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 107
    new-instance v0, Lapp/personal/habits/U$2;
    invoke-direct { v0, p1 }, Lapp/personal/habits/U$2;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 113
    return-void
.end method

.method static iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
  .registers 9
  .prologue
  .line 161
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 162
    if-eqz p4, :L2
    const v0, -15260098
  :L0
    invoke-static { p0, p1, v0 }, Lapp/personal/habits/Ico;->get(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 163
    int-to-float v0, p3
    const v2, 1048911544
    mul-float/2addr v0, v2
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
  .line 164
    invoke-virtual { v1, v0, v0, v0, v0 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 165
    if-eqz p4, :L3
    const/4 v0, 0
    int-to-float v2, p3
    invoke-static { p0, p2, v0, v2 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 166
    int-to-float v0, p3
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    int-to-float v2, p3
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { v0, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
  .line 167
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 168
    invoke-static { p1 }, Lapp/personal/habits/U;->describe(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 169
    return-object v1
  :L2
    move v0, p2
  .line 162
    goto :L0
  :L3
  .line 165
    const v0, -787540439
    const v2, 701755383
    int-to-float v3, p3
    invoke-static { p0, v0, v2, v3 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
.end method

.method static label(Landroid/content/Context;Lapp/personal/habits/U$Theme;Ljava/lang/String;)Landroid/widget/TextView;
  .registers 8
  .prologue
    const/4 v4, 0
  .line 240
    invoke-virtual { p2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    const/high16 v1, 16696
    sget v2, Lapp/personal/habits/Glass;->ACCENT:I
    const/4 v3, 1
    invoke-static { p0, v0, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 241
    const v1, 1034147594
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 242
    const/high16 v1, 16784
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16640
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v4, v1, v4, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 243
    return-object v0
.end method

.method static light()Landroid/graphics/Typeface;
  .registers 2
  .prologue
  .line 47
    const-string v0, "sans-serif-light"
    const/4 v1, 0
    invoke-static { v0, v1 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method static lighten(I)I
  .registers 5
  .prologue
  .line 152
    shr-int/lit8 v0, p0, 16
    and-int/lit16 v0, v0, 255
    shr-int/lit8 v1, p0, 8
    and-int/lit16 v1, v1, 255
    and-int/lit16 v2, p0, 255
  .line 153
    rsub-int v3, v0, 255
    mul-int/lit8 v3, v3, 35
    div-int/lit8 v3, v3, 100
    add-int/2addr v0, v3
  .line 154
    rsub-int v3, v1, 255
    mul-int/lit8 v3, v3, 35
    div-int/lit8 v3, v3, 100
    add-int/2addr v1, v3
  .line 155
    rsub-int v3, v2, 255
    mul-int/lit8 v3, v3, 35
    div-int/lit8 v3, v3, 100
    add-int/2addr v2, v3
  .line 156
    const/high16 v3, -256
    shl-int/lit8 v0, v0, 16
    or-int/2addr v0, v3
    shl-int/lit8 v1, v1, 8
    or-int/2addr v0, v1
    or-int/2addr v0, v2
    return v0
.end method

.method static lp(II)Landroid/widget/LinearLayout$LayoutParams;
  .registers 3
  .prologue
  .line 87
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method static margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
  .registers 7
  .prologue
  .line 95
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 96
    invoke-virtual { v0, p2, p3, p4, p5 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 97
    return-object v0
.end method

.method static medium()Landroid/graphics/Typeface;
  .registers 2
  .prologue
  .line 43
    const-string v0, "sans-serif-medium"
    const/4 v1, 0
    invoke-static { v0, v1 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method static oval(I)Landroid/graphics/drawable/GradientDrawable;
  .registers 3
  .prologue
  .line 67
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 68
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 69
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 70
    return-object v0
.end method

.method static round(IF)Landroid/graphics/drawable/GradientDrawable;
  .registers 3
  .prologue
  .line 60
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 61
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 62
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 63
    return-object v0
.end method

.method static short1(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .prologue
    const/4 v1, 1
  .line 133
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-gt v0, v1, :L1
  :L0
    return-object p0
  :L1
    const/4 v0, 0
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    goto :L0
.end method

.method static short2(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .prologue
    const/4 v1, 2
  .line 129
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-gt v0, v1, :L1
  :L0
    return-object p0
  :L1
    const/4 v0, 0
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    goto :L0
.end method

.method static stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .registers 14
  .prologue
    const/16 v7, 38
    const/4 v5, 1
    const/4 v6, 0
  .line 216
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 217
    new-array v1, v5, [I
    aput p2, v1, v6
  .line 218
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const/high16 v3, 16776
    const v4, -985862
    invoke-static { p0, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
  .line 219
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 220
    const-string v3, "minus"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v3, v4, v7, v6 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v3
  .line 221
    const-string v4, "plus"
    sget v5, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { p0, v4, v5, v7, v6 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v4
  .line 222
    new-instance v5, Lapp/personal/habits/U$5;
    invoke-direct { v5, v1, p3, v2, p5 }, Lapp/personal/habits/U$5;-><init>([IILandroid/widget/TextView;Lapp/personal/habits/U$IntCb;)V
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 227
    new-instance v5, Lapp/personal/habits/U$6;
    invoke-direct { v5, v1, p4, v2, p5 }, Lapp/personal/habits/U$6;-><init>([IILandroid/widget/TextView;Lapp/personal/habits/U$IntCb;)V
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 232
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 233
    const/high16 v1, 16976
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v3, -2
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 234
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 235
    return-object v0
.end method

.method static styleChip(Landroid/content/Context;Lapp/personal/habits/U$Theme;Landroid/widget/TextView;ZI)V
  .registers 8
  .prologue
    const/high16 v2, 16800
  .line 146
    if-eqz p3, :L2
    invoke-static { p4 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v0
  :L0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 147
    if-eqz p3, :L3
    invoke-static { p0, p4, v2 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 148
    return-void
  :L2
  .line 146
    const v0, -985862
    goto :L0
  :L3
  .line 147
    const v0, -787540439
    const v1, 701755383
    invoke-static { p0, v0, v1, v2 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
.end method

.method static tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 101
    new-instance v0, Lapp/personal/habits/U$1;
    invoke-direct { v0, p1 }, Lapp/personal/habits/U$1;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 104
    return-void
.end method

.method static text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
  .registers 7
  .prologue
  .line 51
    new-instance v0, Lapp/personal/habits/Glyph$Text;
    invoke-direct { v0, p0 }, Lapp/personal/habits/Glyph$Text;-><init>(Landroid/content/Context;)V
  .line 52
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 53
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 54
    invoke-virtual { v0, p3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 55
    if-eqz p4, :L0
    invoke-static { }, Lapp/personal/habits/U;->medium()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 56
    return-object v0
.end method

.method static time(Landroid/content/Context;I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 116
    div-int/lit8 v0, p1, 60
    rem-int/lit8 v0, v0, 24
    rem-int/lit8 v1, p1, 60
    invoke-static { v0, v1 }, Ljava/time/LocalTime;->of(II)Ljava/time/LocalTime;
    move-result-object v1
  .line 117
    invoke-static { p0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "H:mm"
  :L0
    invoke-static { v0 }, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/time/LocalTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    const-string v0, "h:mm a"
    goto :L0
.end method

.method static vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
  .registers 3
  .prologue
  .line 81
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 82
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 83
    return-object v0
.end method

.method static weight(F)Landroid/widget/LinearLayout$LayoutParams;
  .registers 4
  .prologue
  .line 91
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0
    const/4 v2, -2
    invoke-direct { v0, v1, v2, p0 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    return-object v0
.end method
