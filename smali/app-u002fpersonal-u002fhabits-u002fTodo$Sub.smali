.class public final Lapp/personal/habits/Todo$Sub;
.super Ljava/lang/Object;
.source "Todo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Todo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Sub"
.end annotation

.field public done:Z

.field public text:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Z)V
  .registers 3
  .prologue
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 87
    iput-object p1, p0, Lapp/personal/habits/Todo$Sub;->text:Ljava/lang/String;
  .line 88
    iput-boolean p2, p0, Lapp/personal/habits/Todo$Sub;->done:Z
  .line 89
    return-void
.end method
