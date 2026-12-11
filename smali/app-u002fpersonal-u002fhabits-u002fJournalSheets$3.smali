.class Lapp/personal/habits/JournalSheets$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "JournalSheets.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/JournalSheets;->morning(Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$day:Ljava/time/LocalDate;

.field final synthetic val$fields:Ljava/util/List;

.field final synthetic val$prompt:[Ljava/lang/String;

.field final synthetic val$saved:[Z

.field final synthetic val$x:Lapp/personal/habits/Mind$Day;

.method constructor <init>([Z[Ljava/lang/String;Ljava/util/List;Lapp/personal/habits/Mind$Day;Lapp/personal/habits/MainActivity;Ljava/time/LocalDate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 426
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$3;->val$saved:[Z
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$3;->val$prompt:[Ljava/lang/String;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$3;->val$fields:Ljava/util/List;
    iput-object p4, p0, Lapp/personal/habits/JournalSheets$3;->val$x:Lapp/personal/habits/Mind$Day;
    iput-object p5, p0, Lapp/personal/habits/JournalSheets$3;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p6, p0, Lapp/personal/habits/JournalSheets$3;->val$day:Ljava/time/LocalDate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v3, 0
  .line 428
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$saved:[Z
    aget-boolean v0, v0, v3
    if-eqz v0, :L1
  :L0
  .line 436
    return-void
  :L1
  .line 429
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$saved:[Z
    const/4 v2, 1
    aput-boolean v2, v0, v3
  .line 430
    new-instance v2, Lapp/personal/habits/Mind$Entry;
    invoke-direct { v2 }, Lapp/personal/habits/Mind$Entry;-><init>()V
  .line 431
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$prompt:[Ljava/lang/String;
    aget-object v0, v0, v3
    iput-object v0, v2, Lapp/personal/habits/Mind$Entry;->prompt:Ljava/lang/String;
  .line 432
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$fields:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iget-object v4, v2, Lapp/personal/habits/Mind$Entry;->lines:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface { v0 }, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 433
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$3;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-virtual { v2 }, Lapp/personal/habits/Mind$Entry;->isEmpty()Z
    move-result v0
    if-eqz v0, :L5
    move-object v0, v1
  :L4
    iput-object v0, v3, Lapp/personal/habits/Mind$Day;->gratitude:Lapp/personal/habits/Mind$Entry;
  .line 434
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$a:Lapp/personal/habits/MainActivity;
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$3;->val$day:Ljava/time/LocalDate;
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$3;->val$x:Lapp/personal/habits/Mind$Day;
    invoke-static { v0, v2, v3, v1 }, Lapp/personal/habits/Actions;->saveDay(Landroid/content/Context;Ljava/time/LocalDate;Lapp/personal/habits/Mind$Day;Ljava/util/Map;)V
  .line 435
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$3;->val$a:Lapp/personal/habits/MainActivity;
    invoke-virtual { v0 }, Lapp/personal/habits/MainActivity;->changed()V
    goto :L0
  :L5
    move-object v0, v2
  .line 433
    goto :L4
.end method
