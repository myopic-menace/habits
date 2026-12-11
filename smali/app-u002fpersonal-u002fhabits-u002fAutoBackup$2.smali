.class Lapp/personal/habits/AutoBackup$2;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "AutoBackup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/AutoBackup;->backupSync(Landroid/content/Context;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<[",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 138
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 138
    check-cast p1, [Ljava/lang/String;
    check-cast p2, [Ljava/lang/String;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/AutoBackup$2;->compare([Ljava/lang/String;[Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public compare([Ljava/lang/String;[Ljava/lang/String;)I
  .registers 5
  .prologue
    const/4 v1, 1
  .line 139
    aget-object v0, p2, v1
    aget-object v1, p1, v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v0
    return v0
.end method
