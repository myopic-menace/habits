.class final Lapp/personal/habits/JournalSheets$Sheet;
.super Ljava/lang/Object;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/JournalSheets;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Sheet"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/JournalSheets$Sheet$Filled;
  }
.end annotation

.field final a:Lapp/personal/habits/MainActivity;

.field private bar:Landroid/widget/LinearLayout;

.field private barOff:Landroid/view/View;

.field private barOn:Landroid/view/View;

.field private barText:Landroid/widget/TextView;

.field final body:Landroid/widget/LinearLayout;

.field final dlg:Landroid/app/Dialog;

.field final done:Landroid/widget/TextView;

.field private refreshQueued:Z

.field private final tests:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Lapp/personal/habits/JournalSheets$Sheet$Filled;",
      ">;"
    }
  .end annotation
.end field

.field private final ticks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Landroid/widget/ImageView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lapp/personal/habits/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
  .registers 13
  .prologue
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 125
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->ticks:Ljava/util/List;
  .line 126
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->tests:Ljava/util/List;
  .line 47
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
  .line 48
    new-instance v0, Landroid/app/Dialog;
    invoke-static { }, Lapp/personal/habits/Glass;->appTheme()I
    move-result v1
    invoke-direct { v0, p1, v1 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
  .line 49
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
  .line 50
    if-eqz v0, :L0
  .line 51
    invoke-static { }, Lapp/personal/habits/Glass;->background()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 52
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setSoftInputMode(I)V
  .line 53
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 54
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 55
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V
  :L0
  .line 57
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 58
    invoke-static { p1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 59
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -1
    const/4 v4, -1
    invoke-direct { v2, v3, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 60
    new-instance v2, Lapp/personal/habits/JournalSheets$Sheet$1;
    invoke-direct { v2, p0 }, Lapp/personal/habits/JournalSheets$Sheet$1;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
  .line 68
    invoke-static { p1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 69
    const/high16 v3, 16800
    invoke-static { p1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16672
    invoke-static { p1, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16640
    invoke-static { p1, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v6, 0
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 70
    invoke-static { p1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
  .line 71
    invoke-virtual { p2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v4
    const/high16 v5, 16696
    const/4 v6, 1
    invoke-static { p1, v4, v5, p4, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 72
    const v5, 1034147594
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setLetterSpacing(F)V
  .line 73
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 74
    const/high16 v4, 16864
    const v5, -0xb0906
    const/4 v6, 0
    invoke-static { p1, p3, v4, v5, v6 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 75
    invoke-static { }, Lapp/personal/habits/U;->light()Landroid/graphics/Typeface;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 76
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 77
    const/high16 v4, 16256
    invoke-static { v4 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v4
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 78
    const-string v3, "x"
    const v4, -0x342c18
    const/16 v5, 44
    const/4 v6, 0
    invoke-static { p1, v3, v4, v5, v6 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v3
  .line 79
    const-string v4, "Close"
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 80
    new-instance v4, Lapp/personal/habits/JournalSheets$Sheet$2;
    invoke-direct { v4, p0 }, Lapp/personal/habits/JournalSheets$Sheet$2;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 83
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 84
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 86
    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct { v2, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
  .line 87
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/widget/ScrollView;->setClipToPadding(Z)V
  .line 88
    invoke-static { p1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v3
    iput-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
  .line 89
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    const/high16 v4, 16800
    invoke-static { p1, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16576
    invoke-static { p1, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16800
    invoke-static { p1, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v7, 16832
    invoke-static { p1, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual { v3, v4, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 90
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v3 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
  .line 91
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -1
    const/4 v5, 0
    const/high16 v6, 16256
    invoke-direct { v3, v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 93
    const-string v2, "Done"
    const/high16 v3, 16768
    const v4, -0xf9f5ec
    const/4 v5, 1
    invoke-static { p1, v2, v3, v4, v5 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
  .line 94
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    const/16 v3, 17
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 95
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    const/high16 v3, 16848
    invoke-static { p1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    int-to-float v3, v3
    invoke-static { p4, v3 }, Lapp/personal/habits/U;->round(IF)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 96
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -1
    const/high16 v4, 16976
    invoke-static { p1, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v2, v3, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 97
    const/high16 v3, 16800
    invoke-static { p1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16576
    invoke-static { p1, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 16800
    invoke-static { p1, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v6, 16704
    invoke-static { p1, v6 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 98
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->done:Landroid/widget/TextView;
    invoke-virtual { v1, v3, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 99
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v1, v0 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 100
    return-void
.end method

.method static synthetic access$002(Lapp/personal/habits/JournalSheets$Sheet;Z)Z
  .registers 2
  .prologue
  .line 40
    iput-boolean p1, p0, Lapp/personal/habits/JournalSheets$Sheet;->refreshQueued:Z
    return p1
.end method

.method static synthetic access$100(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->tests:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$200(Lapp/personal/habits/JournalSheets$Sheet;)Ljava/util/List;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->ticks:Ljava/util/List;
    return-object v0
.end method

.method static synthetic access$300(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$400(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->barText:Landroid/widget/TextView;
    return-object v0
.end method

.method static synthetic access$500(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/view/View;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOn:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$600(Lapp/personal/habits/JournalSheets$Sheet;)Landroid/view/View;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOff:Landroid/view/View;
    return-object v0
.end method

.method choice(Landroid/widget/LinearLayout;[Ljava/lang/String;ILapp/personal/habits/U$IntCb;)Lapp/personal/habits/Flow;
  .registers 13
  .prologue
    const/4 v5, 1
    const/4 v7, 0
  .line 235
    new-instance v2, Lapp/personal/habits/Flow;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16640
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v2, v0, v1 }, Lapp/personal/habits/Flow;-><init>(Landroid/content/Context;I)V
  .line 236
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16576
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v2, v7, v0, v7, v7 }, Lapp/personal/habits/Flow;->setPadding(IIII)V
  .line 237
    new-array v4, v5, [I
    aput p3, v4, v7
  .line 238
    new-array v6, v5, [Ljava/lang/Runnable;
  .line 239
    new-instance v0, Lapp/personal/habits/JournalSheets$Sheet$6;
    move-object v1, p0
    move-object v3, p2
    move-object v5, p4
    invoke-direct/range { v0 .. v6 }, Lapp/personal/habits/JournalSheets$Sheet$6;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/Flow;[Ljava/lang/String;[ILapp/personal/habits/U$IntCb;[Ljava/lang/Runnable;)V
    aput-object v0, v6, v7
  .line 258
    aget-object v0, v6, v7
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 259
    const/4 v0, -1
    const/4 v1, -2
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 260
    return-object v2
.end method

.method field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
  .registers 8
  .prologue
  .line 217
    if-eqz p2, :L0
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/JournalSheets$Sheet;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  :L0
  .line 218
    new-instance v0, Landroid/widget/EditText;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
  .line 219
    invoke-virtual { v0, p3 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 220
    invoke-virtual { v0, p4 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 221
    const/high16 v1, 16760
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setTextSize(F)V
  .line 222
    const v1, 147457
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setInputType(I)V
  .line 223
    const/4 v1, 6
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setMaxLines(I)V
  .line 224
    new-instance v1, Lapp/personal/habits/JournalSheets$Sheet$5;
    invoke-direct { v1, p0 }, Lapp/personal/habits/JournalSheets$Sheet$5;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 229
    const/4 v1, -1
    const/4 v2, -2
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 230
    return-object v0
.end method

.method fold(Ljava/lang/String;Ljava/lang/String;ILapp/personal/habits/JournalSheets$Sheet$Filled;Z)Landroid/widget/LinearLayout;
  .registers 16
  .prologue
    const/high16 v9, 16672
    const/high16 v7, 16512
    const/high16 v5, 16768
    const/high16 v8, 16704
    const/4 v2, 0
  .line 173
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 174
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 175
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v6, v0, v1, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 176
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 177
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v2, v0, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 178
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/16 v3, 18
    invoke-static { v0, p1, p3, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 179
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const v3, -0xb0906
    const/4 v4, 1
    invoke-static { v0, p2, v5, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 180
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v3, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 181
    const/high16 v3, 16256
    invoke-static { v3 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 182
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const-string v3, "circle-check"
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
    const/16 v5, 18
    invoke-static { v0, v3, v4, v5 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v3
  .line 183
    const-string v0, "Filled in"
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 184
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 185
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const-string v4, "chevron-down"
    const v5, -0x342c18
    const/16 v7, 20
    invoke-static { v0, v4, v5, v7 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v4
  .line 186
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v7, 16640
    invoke-static { v5, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 187
    if-eqz p5, :L2
    const/high16 v0, 17204
  :L0
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setRotation(F)V
  .line 188
    invoke-virtual { v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 189
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 190
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 191
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v7, v2, v2, v2, v0 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 192
    if-eqz p5, :L3
    move v0, v2
  :L1
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 193
    invoke-virtual { v6, v7 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 194
    invoke-virtual { v1, p2 }, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 195
    new-instance v0, Lapp/personal/habits/JournalSheets$Sheet$4;
    invoke-direct { v0, p0, v7, v4 }, Lapp/personal/habits/JournalSheets$Sheet$4;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V
    invoke-static { v1, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 203
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->ticks:Ljava/util/List;
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 204
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->tests:Ljava/util/List;
    invoke-interface { v0, p4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 205
    iget-object v8, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    const/4 v0, -1
    const/4 v1, -2
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v9 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v8, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 206
    return-object v7
  :L2
  .line 187
    const/4 v0, 0
    goto :L0
  :L3
  .line 192
    const/16 v0, 8
    goto :L1
.end method

.method multi(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Collection;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/LinearLayout;",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/Collection",
      "<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 13
  .prologue
    const/4 v7, 0
  .line 265
    new-instance v2, Lapp/personal/habits/Flow;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16640
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v2, v0, v1 }, Lapp/personal/habits/Flow;-><init>(Landroid/content/Context;I)V
  .line 266
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16576
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v2, v7, v0, v7, v7 }, Lapp/personal/habits/Flow;->setPadding(IIII)V
  .line 267
    invoke-interface { p3 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-interface { p2, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
    invoke-interface { p2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 268
    const/4 v0, 1
    new-array v5, v0, [Ljava/lang/Runnable;
  .line 269
    new-instance v0, Lapp/personal/habits/JournalSheets$Sheet$7;
    move-object v1, p0
    move-object v3, p2
    move-object v4, p3
    move-object v6, p4
    invoke-direct/range { v0 .. v6 }, Lapp/personal/habits/JournalSheets$Sheet$7;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/Flow;Ljava/util/List;Ljava/util/Collection;[Ljava/lang/Runnable;Ljava/lang/String;)V
    aput-object v0, v5, v7
  .line 312
    aget-object v0, v5, v7
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 313
    const/4 v0, -1
    const/4 v1, -2
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 314
    return-void
.end method

.method progress()V
  .registers 10
  .prologue
    const/high16 v8, 16448
    const/4 v0, -1
    const/high16 v5, 16512
    const/4 v2, 0
  .line 134
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 135
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v7, 16384
    invoke-static { v5, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v6, v1, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 136
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const-string v3, ""
    const/high16 v4, 16704
    const v5, -0x342c18
    const/4 v7, 1
    invoke-static { v1, v3, v4, v5, v7 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->barText:Landroid/widget/TextView;
  .line 137
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->barText:Landroid/widget/TextView;
    invoke-virtual { v6, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 138
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
    iput-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
  .line 139
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
    const v3, 0x1affffff
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    int-to-float v4, v4
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->round(IF)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 140
    new-instance v1, Landroid/view/View;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOn:Landroid/view/View;
  .line 141
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOn:Landroid/view/View;
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    int-to-float v4, v4
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->round(IF)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 142
    new-instance v1, Landroid/view/View;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-direct { v1, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOff:Landroid/view/View;
  .line 143
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOn:Landroid/view/View;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0
    invoke-direct { v4, v2, v0, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 144
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->barOff:Landroid/view/View;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 16256
    invoke-direct { v4, v2, v0, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 145
    iget-object v7, p0, Lapp/personal/habits/JournalSheets$Sheet;->bar:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16544
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v4, 16576
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v6, v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 146
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 147
    return-void
.end method

.method refresh()V
  .registers 5
  .prologue
  .line 151
    iget-boolean v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->refreshQueued:Z
    if-eqz v0, :L1
  :L0
  .line 169
    return-void
  :L1
  .line 152
    const/4 v0, 1
    iput-boolean v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->refreshQueued:Z
  .line 153
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    new-instance v1, Lapp/personal/habits/JournalSheets$Sheet$3;
    invoke-direct { v1, p0 }, Lapp/personal/habits/JournalSheets$Sheet$3;-><init>(Lapp/personal/habits/JournalSheets$Sheet;)V
    const-wide/16 v2, 120
    invoke-virtual { v0, v1, v2, v3 }, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method section(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;
  .registers 14
  .prologue
    const/high16 v7, 16736
    const/high16 v8, 16672
    const/high16 v5, 16768
    const/4 v2, 0
  .line 104
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 105
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Glass;->card(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 106
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v4, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v6, v0, v1, v3, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 107
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
  .line 108
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/16 v3, 18
    invoke-static { v1, p1, p4, v3 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 109
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const v3, -0xb0906
    const/4 v4, 1
    invoke-static { v1, p2, v5, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 110
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v1, v3, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 111
    const/high16 v3, 16256
    invoke-static { v3 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v0, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 112
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 113
    if-eqz p3, :L0
  .line 114
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16712
    const v3, -0x342c18
    invoke-static { v0, p3, v1, v3, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 115
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16512
    invoke-static { v1, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v2, v1, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 116
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 118
    iget-object v7, p0, Lapp/personal/habits/JournalSheets$Sheet;->body:Landroid/widget/LinearLayout;
    const/4 v0, -1
    const/4 v1, -2
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v3, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    move v4, v2
    move v5, v2
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->margins(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { v7, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 119
    return-object v6
.end method

.method show()V
  .registers 2
  .prologue
  .line 354
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->show()V
  .line 355
    invoke-virtual { p0 }, Lapp/personal/habits/JournalSheets$Sheet;->refresh()V
  .line 356
    return-void
.end method

.method small(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
  .registers 8
  .prologue
    const/4 v4, 0
  .line 210
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16720
    const v2, -0x342c18
    const/4 v3, 1
    invoke-static { v0, p2, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 211
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16704
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v3, 16384
    invoke-static { v2, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v4, v1, v4, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 212
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 213
    return-object v0
.end method

.method stepperRow(Landroid/widget/LinearLayout;Ljava/lang/String;IILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .registers 13
  .prologue
    const/4 v3, 0
  .line 317
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 318
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16640
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v6, v3, v0, v3, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 319
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16752
    const v2, -0xb0906
    invoke-static { v0, p2, v1, v2, v3 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 320
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, v1, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    invoke-static { v3, p3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    new-instance v5, Lapp/personal/habits/JournalSheets$Sheet$8;
    invoke-direct { v5, p0, p5 }, Lapp/personal/habits/JournalSheets$Sheet$8;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Lapp/personal/habits/U$IntCb;)V
    move v4, p4
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 326
    invoke-virtual { p1, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 327
    return-object v6
.end method

.method suggest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/LinearLayout;",
      "Landroid/widget/EditText;",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 16
  .prologue
    const/high16 v11, 16672
    const/high16 v10, 16544
    const/4 v9, 0
    const/4 v8, -2
  .line 332
    invoke-interface { p3 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 351
    return-void
  :L1
  .line 333
    new-instance v4, Lapp/personal/habits/Flow;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16576
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v4, v0, v1 }, Lapp/personal/habits/Flow;-><init>(Landroid/content/Context;I)V
  .line 334
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v1, 16384
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const/high16 v2, 16512
    invoke-static { v1, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v4, v9, v0, v9, v1 }, Lapp/personal/habits/Flow;->setPadding(IIII)V
  .line 335
    invoke-interface { p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L2
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
  .line 336
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "+ "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/high16 v2, 16720
    const v5, -0x342c18
    invoke-static { v0, v1, v2, v5, v9 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v5
  .line 337
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v0, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v1, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v2, v11 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    iget-object v7, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    invoke-static { v7, v10 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual { v5, v0, v1, v2, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 338
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$Sheet;->a:Lapp/personal/habits/MainActivity;
    const v1, 0x14ffffff
    const v2, 0x21ffffff
    const/high16 v7, 16768
    invoke-static { v0, v1, v2, v7 }, Lapp/personal/habits/Glass;->pill(Landroid/content/Context;IIF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 339
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Add "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 340
    new-instance v0, Lapp/personal/habits/JournalSheets$Sheet$9;
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lapp/personal/habits/JournalSheets$Sheet$9;-><init>(Lapp/personal/habits/JournalSheets$Sheet;Landroid/widget/EditText;Ljava/lang/String;Lapp/personal/habits/Flow;Landroid/widget/TextView;)V
    invoke-static { v5, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 348
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v0, v8, v8 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v5, v0 }, Lapp/personal/habits/Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L2
  :L3
  .line 350
    const/4 v0, -1
    invoke-static { v0, v8 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v0
    invoke-virtual { p1, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L0
.end method
