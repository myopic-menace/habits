.class public final Lapp/personal/habits/Mind$Done;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Done"
.end annotation

.field public final date:Ljava/time/LocalDate;

.field public final list:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.method public constructor <init>(Ljava/time/LocalDate;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 302
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 303
    iput-object p1, p0, Lapp/personal/habits/Mind$Done;->date:Ljava/time/LocalDate;
  .line 304
    iput-object p2, p0, Lapp/personal/habits/Mind$Done;->title:Ljava/lang/String;
  .line 305
    if-nez p3, :L0
    const-string p3, ""
  :L0
    iput-object p3, p0, Lapp/personal/habits/Mind$Done;->list:Ljava/lang/String;
  .line 306
    return-void
.end method
