.class final Lapp/personal/habits/CrashLog;
.super Ljava/lang/Object;
.source "CrashLog.java"

.field private static installed:Z

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static install(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 19
    sget-boolean v0, Lapp/personal/habits/CrashLog;->installed:Z
    if-eqz v0, :L1
  :L0
  .line 36
    return-void
  :L1
  .line 20
    const/4 v0, 1
    sput-boolean v0, Lapp/personal/habits/CrashLog;->installed:Z
  .line 21
    new-instance v0, Ljava/io/File;
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "last_crash.txt"
    invoke-direct { v0, v1, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 22
    invoke-static { }, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v1
  .line 23
    new-instance v2, Lapp/personal/habits/CrashLog$1;
    invoke-direct { v2, v0, v1 }, Lapp/personal/habits/CrashLog$1;-><init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static { v2 }, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    goto :L0
.end method

.method static showIfAny(Landroid/app/Activity;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 7
  .prologue
  .line 39
    new-instance v1, Ljava/io/File;
    invoke-virtual { p0 }, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v0
    const-string v2, "last_crash.txt"
    invoke-direct { v1, v0, v2 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 40
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 57
    return-void
  :L1
  .line 43
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct { v0, v1 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  .line 44
    invoke-virtual { v1 }, Ljava/io/File;->length()J
    move-result-wide v2
    const-wide/16 v4, 8000
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v2
    long-to-int v2, v2
    new-array v2, v2, [B
  .line 45
    invoke-virtual { v0, v2 }, Ljava/io/FileInputStream;->read([B)I
    move-result v3
  .line 46
    invoke-virtual { v0 }, Ljava/io/FileInputStream;->close()V
  .line 47
    new-instance v0, Ljava/lang/String;
    const/4 v4, 0
    const/4 v5, 0
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v3
    const-string v5, "UTF-8"
    invoke-direct { v0, v2, v4, v3, v5 }, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
  :L2
  .line 51
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  .line 52
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct { v1, p0 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Habits crashed last time"
  .line 53
    invoke-virtual { v1, v2 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v1
  .line 54
    invoke-virtual { v1, v0 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "OK"
    const/4 v2, 0
  .line 55
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 56
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    goto :L0
  :L3
  .line 48
    move-exception v0
  .line 49
    const-string v0, "(couldn't read crash log)"
    goto :L2
.end method
