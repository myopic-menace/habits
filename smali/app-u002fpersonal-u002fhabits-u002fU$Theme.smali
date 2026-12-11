.class final Lapp/personal/habits/U$Theme;
.super Ljava/lang/Object;
.source "U.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lapp/personal/habits/U;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Theme"
.end annotation

.field final accent:I

.field final bg:I

.field final card:I

.field final danger:I

.field final good:I

.field final night:Z

.field final onAccent:I

.field final outline:I

.field final sub:I

.field final text:I

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    const/4 v0, 1
    iput-boolean v0, p0, Lapp/personal/habits/U$Theme;->night:Z
  .line 30
    const v0, -15986144
    iput v0, p0, Lapp/personal/habits/U$Theme;->bg:I
    const v0, -1004920000
    iput v0, p0, Lapp/personal/habits/U$Theme;->card:I
    const v0, -985862
    iput v0, p0, Lapp/personal/habits/U$Theme;->text:I
    const v0, -4273445
    iput v0, p0, Lapp/personal/habits/U$Theme;->sub:I
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    iput v0, p0, Lapp/personal/habits/U$Theme;->accent:I
    const v0, -15260098
    iput v0, p0, Lapp/personal/habits/U$Theme;->onAccent:I
    const v0, -1723640720
    iput v0, p0, Lapp/personal/habits/U$Theme;->outline:I
    const v0, -1070904
    iput v0, p0, Lapp/personal/habits/U$Theme;->danger:I
    const v0, -7938869
    iput v0, p0, Lapp/personal/habits/U$Theme;->good:I
  .line 33
    return-void
.end method
