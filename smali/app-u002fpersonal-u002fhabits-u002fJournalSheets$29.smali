.class Lapp/personal/habits/JournalSheets$29;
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

.field final synthetic val$a:Lapp/personal/habits/MainActivity;

.field final synthetic val$drawSync:Ljava/lang/Runnable;

.field final synthetic val$sync:[Z

.method constructor <init>([ZLapp/personal/habits/MainActivity;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 723
    iput-object p1, p0, Lapp/personal/habits/JournalSheets$29;->val$sync:[Z
    iput-object p2, p0, Lapp/personal/habits/JournalSheets$29;->val$a:Lapp/personal/habits/MainActivity;
    iput-object p3, p0, Lapp/personal/habits/JournalSheets$29;->val$drawSync:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 725
    iget-object v2, p0, Lapp/personal/habits/JournalSheets$29;->val$sync:[Z
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$29;->val$sync:[Z
    aget-boolean v0, v0, v1
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    aput-boolean v0, v2, v1
  .line 726
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$29;->val$a:Lapp/personal/habits/MainActivity;
    invoke-static { v0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "windSync"
    iget-object v3, p0, Lapp/personal/habits/JournalSheets$29;->val$sync:[Z
    aget-boolean v1, v3, v1
    invoke-interface { v0, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 727
    iget-object v0, p0, Lapp/personal/habits/JournalSheets$29;->val$drawSync:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 728
    return-void
  :L1
    move v0, v1
  .line 725
    goto :L0
.end method
