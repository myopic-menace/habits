.class Lapp/personal/habits/Roll$1;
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

.field final synthetic val$cur:[Lapp/personal/habits/Roll$Pick;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Landroid/app/AlertDialog;Lapp/personal/habits/MainActivity;[Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 71
    iput-object p1, p0, Lapp/personal/habits/Roll$1;->val$dlg:Landroid/app/AlertDialog;
    iput-object p2, p0, Lapp/personal/habits/Roll$1;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/Roll$1;->val$cur:[Lapp/personal/habits/Roll$Pick;
    iput-object p4, p0, Lapp/personal/habits/Roll$1;->val$today:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 73
    iget-object v0, p0, Lapp/personal/habits/Roll$1;->val$dlg:Landroid/app/AlertDialog;
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->dismiss()V
  .line 74
    iget-object v0, p0, Lapp/personal/habits/Roll$1;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/Roll$1;->val$cur:[Lapp/personal/habits/Roll$Pick;
    const/4 v2, 0
    aget-object v1, v1, v2
    iget-object v2, p0, Lapp/personal/habits/Roll$1;->val$today:Ljava/time/LocalDate;
    invoke-static { v0, v1, v2 }, Lapp/personal/habits/Roll;->access$000(Lapp/personal/habits/MainActivity;Lapp/personal/habits/Roll$Pick;Ljava/time/LocalDate;)V
  .line 75
    return-void
.end method
