.class public final Lapp/personal/habits/Mind$Pack;
.super Ljava/lang/Object;
.source "Mind.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/Mind;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Pack"
.end annotation

.field public final key:Ljava/lang/String;

.field public final labels:[Ljava/lang/String;

.field public final lines:I

.field public final name:Ljava/lang/String;

.field public final prompts:[Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
  .registers 6
  .prologue
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    iput-object p1, p0, Lapp/personal/habits/Mind$Pack;->key:Ljava/lang/String;
  .line 50
    iput-object p2, p0, Lapp/personal/habits/Mind$Pack;->name:Ljava/lang/String;
  .line 51
    iput p3, p0, Lapp/personal/habits/Mind$Pack;->lines:I
  .line 52
    iput-object p4, p0, Lapp/personal/habits/Mind$Pack;->prompts:[Ljava/lang/String;
  .line 53
    iput-object p5, p0, Lapp/personal/habits/Mind$Pack;->labels:[Ljava/lang/String;
  .line 54
    return-void
.end method
