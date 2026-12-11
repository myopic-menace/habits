.class public final Lapp/personal/habits/Mind$Insight;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Insight"
.end annotation

.field public final days:I

.field public final diff:D

.field public final text:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;DI)V
  .registers 5
  .prologue
  .line 192
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 193
    iput-object p1, p0, Lapp/personal/habits/Mind$Insight;->text:Ljava/lang/String;
  .line 194
    iput-wide p2, p0, Lapp/personal/habits/Mind$Insight;->diff:D
  .line 195
    iput p4, p0, Lapp/personal/habits/Mind$Insight;->days:I
  .line 196
    return-void
.end method
