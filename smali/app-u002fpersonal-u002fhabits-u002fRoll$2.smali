.class Lapp/personal/habits/Roll$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Roll.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Roll;->show(Lapp/personal/habits/MainActivity;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$all:Ljava/util/List;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$cur:[Lapp/personal/habits/Roll$Pick;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>([Lapp/personal/habits/Roll$Pick;Ljava/util/List;Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 78
    iput-object p1, p0, Lapp/personal/habits/Roll$2;->val$cur:[Lapp/personal/habits/Roll$Pick;
    iput-object p2, p0, Lapp/personal/habits/Roll$2;->val$all:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/Roll$2;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p4, p0, Lapp/personal/habits/Roll$2;->val$box:Landroid/widget/LinearLayout;
    iput-object p5, p0, Lapp/personal/habits/Roll$2;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 80
    iget-object v0, p0, Lapp/personal/habits/Roll$2;->val$cur:[Lapp/personal/habits/Roll$Pick;
    iget-object v1, p0, Lapp/personal/habits/Roll$2;->val$all:Ljava/util/List;
    iget-object v2, p0, Lapp/personal/habits/Roll$2;->val$cur:[Lapp/personal/habits/Roll$Pick;
    aget-object v2, v2, v4
    invoke-static { v1, v2 }, Lapp/personal/habits/Roll;->access$100(Ljava/util/List;Lapp/personal/habits/Roll$Pick;)Lapp/personal/habits/Roll$Pick;
    move-result-object v1
    aput-object v1, v0, v4
  .line 81
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Landroid/view/View;->performHapticFeedback(I)Z
  .line 82
    iget-object v0, p0, Lapp/personal/habits/Roll$2;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/Roll$2;->val$box:Landroid/widget/LinearLayout;
    iget-object v2, p0, Lapp/personal/habits/Roll$2;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v2 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
    iget-object v3, p0, Lapp/personal/habits/Roll$2;->val$cur:[Lapp/personal/habits/Roll$Pick;
    aget-object v3, v3, v4
    iget-object v4, p0, Lapp/personal/habits/Roll$2;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2, v3, v4 }, Lapp/personal/habits/Roll;->access$200(Lapp/personal/habits/MainActivity;Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .line 83
    return-void
.end method
