.class final Lapp/personal/habits/Ico$Entry;
.super Ljava/lang/Object;
.source "Ico.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Ico;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Entry"
.end annotation

.field final category:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final tags:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 19
    iput-object p1, p0, Lapp/personal/habits/Ico$Entry;->name:Ljava/lang/String;
  .line 20
    iput-object p2, p0, Lapp/personal/habits/Ico$Entry;->category:Ljava/lang/String;
  .line 21
    iput-object p3, p0, Lapp/personal/habits/Ico$Entry;->tags:Ljava/lang/String;
  .line 22
    return-void
.end method
