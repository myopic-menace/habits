.class Lapp/personal/habits/SettingsPage$18;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage;->drills(Landroid/widget/LinearLayout;Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)V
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
    "Ljava/time/LocalDate;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SettingsPage;

.method constructor <init>(Lapp/personal/habits/SettingsPage;)V
  .registers 2
  .prologue
  .line 248
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$18;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 248
    check-cast p1, [Ljava/time/LocalDate;
    check-cast p2, [Ljava/time/LocalDate;
    invoke-virtual { p0, p1, p2 }, Lapp/personal/habits/SettingsPage$18;->compare([Ljava/time/LocalDate;[Ljava/time/LocalDate;)I
    move-result v0
    return v0
.end method

.method public compare([Ljava/time/LocalDate;[Ljava/time/LocalDate;)I
  .registers 5
  .prologue
    const/4 v1, 0
  .line 249
    aget-object v0, p1, v1
    aget-object v1, p2, v1
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I
    move-result v0
    return v0
.end method
