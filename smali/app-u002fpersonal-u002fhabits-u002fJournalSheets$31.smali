.class Lapp/personal/habits/JournalSheets$31;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnDismissListener;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->evening(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$chips:Ljava/util/Map;

.field final synthetic val$collect:Ljava/util/List;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$finished:[Z

.field final synthetic val$prefilled:I

.field final synthetic val$sync:[Z

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>(Ljava/util/List;[ZLapp/personal/habits/Mind$Day;ILapp/personal/habits/MainActivity;Ljava/time/LocalDate;Ljava/util/Map;[Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 9
  .prologue
  .line 746
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$31;->val$collect:Ljava/util/List;
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$31;->val$finished:[Z
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$31;->val$x:Lapp/personal/habits/Mind$Day;
    iput p4, p0, Lapp/personal/habits/JournalSheets$31;->val$prefilled:I
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$31;->val$day:Ljava/time/LocalDate;
    iput-object p7, p0, Lapp/personal/habits/JournalSheets$31;->val$chips:Ljava/util/Map;
    iput-object p8, p0, Lapp/personal/habits/JournalSheets$31;->val$sync:[Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 748
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$collect:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
  :L1
  .line 749
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$finished:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$x:Lapp/personal/habits/Mind$Day;
    iput-boolean v1, v0, Lapp/personal/habits/Mind$Day;->evening:Z
  :L2
  .line 751
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$finished:[Z
    aget-boolean v0, v0, v2
    if-nez v0, :L5
    iget v0, p0, Lapp/personal/habits/JournalSheets$31;->val$prefilled:I
    if-ltz v0, :L5
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-virtual { v0 }, Lapp/personal/habits/Mind$Day;->eveningFilled()I
    move-result v0
    iget v3, p0, Lapp/personal/habits/JournalSheets$31;->val$prefilled:I
    if-ne v0, v3, :L5
    move v0, v1
  :L3
  .line 752
    if-eqz v0, :L6
  .line 753
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
  .line 754
    iget-object v0, v0, Lapp/personal/habits/Store$Data;->journal:Ljava/util/TreeMap;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$31;->val$day:Ljava/time/LocalDate;
    invoke-virtual { v0, v1 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Mind$Day;
  .line 755
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$31;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$31;->val$chips:Ljava/util/Map;
    invoke-static { v1, v2, v0, v3 }, Lapp/personal/habits/Actions;->saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;)V
  :L4
  .line 763
    return-void
  :L5
    move v0, v2
  .line 751
    goto :L3
  :L6
  .line 758
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$31;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$31;->val$x:Lapp/personal/habits/Mind$Day;
    iget-object v4, p0, Lapp/personal/habits/JournalSheets$31;->val$chips:Ljava/util/Map;
    iget-object v5, p0, Lapp/personal/habits/JournalSheets$31;->val$sync:[Z
    aget-boolean v5, v5, v2
    invoke-static { v0, v1, v3, v4, v5 }, Lapp/personal/habits/Actions;->saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;Z)Ljava/util/List;
    move-result-object v0
  .line 759
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v1 }, Lapp/personal/habits/MainActivity;->changed()V
  .line 760
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L8
    iget-object v1, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Also checked off: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ", "
    invoke-static { v4, v0 }, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
  :L7
  .line 762
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$finished:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L4
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->exportSoon(Landroid/content/Context;)V
    goto :L4
  :L8
  .line 761
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$finished:[Z
    aget-boolean v0, v0, v2
    if-eqz v0, :L7
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$31;->val$a:Lapp/personal/habits/MainActivity;
    const-string v1, "Day closed out. Sleep well."
    invoke-virtual { v0, v1 }, Lapp/personal/habits/MainActivity;->toast(Ljava/lang/String;)V
    goto :L7
.end method
