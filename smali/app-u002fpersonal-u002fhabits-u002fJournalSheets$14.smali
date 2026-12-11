.class Lapp/personal/habits/JournalSheets$14;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$bf:Landroid/widget/EditText;

.field final synthetic val$di:Landroid/widget/EditText;

.field final synthetic val$dr:Landroid/widget/EditText;

.field final synthetic val$fav:Landroid/widget/EditText;

.field final synthetic val$lu:Landroid/widget/EditText;

.field final synthetic val$sn:Landroid/widget/EditText;

.field final synthetic val$vn:Landroid/widget/EditText;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 9
  .prologue
  .line 563
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$14;->val$bf:Landroid/widget/EditText;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$14;->val$lu:Landroid/widget/EditText;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$14;->val$di:Landroid/widget/EditText;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$14;->val$sn:Landroid/widget/EditText;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$14;->val$dr:Landroid/widget/EditText;
    iput-object p7, p0, Lapp/personal/habits/JournalSheets$14;->val$fav:Landroid/widget/EditText;
    iput-object p8, p0, Lapp/personal/habits/JournalSheets$14;->val$vn:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 565
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$bf:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->breakfast:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$lu:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->lunch:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$di:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->dinner:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$sn:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->snacks:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$dr:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->drinks:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$fav:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->favMeal:Ljava/lang/String;
  .line 566
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$x:Lapp/personal/habits/Mind$Day;
    iget v0, v0, Lapp/personal/habits/Mind$Day;->vegan:I
    const/4 v2, 2
    if-ne v0, v2, :L1
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$14;->val$vn:Landroid/widget/EditText;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v0
  :L0
    iput-object v0, v1, Lapp/personal/habits/Mind$Day;->veganNote:Ljava/lang/String;
  .line 567
    return-void
  :L1
  .line 566
    const-string v0, ""
    goto :L0
.end method
