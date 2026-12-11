.class public final Lapp/personal/habits/Mind$Memory;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Memory"
.end annotation

.field public final color:I

.field public final habitId:Ljava/lang/String;

.field public final lines:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final title:Ljava/lang/String;

.field public final when:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List",
      "<",
      "Ljava/lang/String;",
      ">;I",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 449
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 450
    iput-object p1, p0, Lapp/personal/habits/Mind$Memory;->when:Ljava/lang/String;
  .line 451
    iput-object p2, p0, Lapp/personal/habits/Mind$Memory;->title:Ljava/lang/String;
  .line 452
    iput-object p3, p0, Lapp/personal/habits/Mind$Memory;->lines:Ljava/util/List;
  .line 453
    iput p4, p0, Lapp/personal/habits/Mind$Memory;->color:I
  .line 454
    iput-object p5, p0, Lapp/personal/habits/Mind$Memory;->habitId:Ljava/lang/String;
  .line 455
    return-void
.end method
