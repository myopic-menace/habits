.class Lapp/personal/habits/JournalSheets$20;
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

.field final synthetic val$kb:Landroid/widget/EditText;

.field final synthetic val$kt:Landroid/widget/EditText;

.field final synthetic val$la:Landroid/widget/EditText;

.field final synthetic val$pl:Landroid/widget/EditText;

.field final synthetic val$wins:Ljava/util/List;

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Lapp/personal/habits/Mind$Day;Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 651
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$20;->val$wins:Ljava/util/List;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$20;->val$pl:Landroid/widget/EditText;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$20;->val$la:Landroid/widget/EditText;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$20;->val$kb:Landroid/widget/EditText;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$20;->val$kt:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 653
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v0, v0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 654
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$wins:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v2, v2, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-static { v0 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 655
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v0, v0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v0, v0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, v1, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v0, v0, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, v1, Lapp/personal/habits/Mind$Day;->wins:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :L1
  :L2
  .line 656
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$pl:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->pleasure:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$la:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->laughed:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$kb:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->kindBy:Ljava/lang/String;
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$20;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$20;->val$kt:Landroid/widget/EditText;
    invoke-static { v1 }, Lapp/personal/habits/JournalSheets;->access$700(Landroid/widget/EditText;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lapp/personal/habits/Mind$Day;->kindTo:Ljava/lang/String;
  .line 657
    return-void
.end method
