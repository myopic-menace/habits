.class Lapp/personal/habits/CrashLog$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.source "CrashLog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/CrashLog;->install(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

.method constructor <init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 23
    iput-object p1, p0, Lapp/personal/habits/CrashLog$1;->val$f:Ljava/io/File;
    iput-object p2, p0, Lapp/personal/habits/CrashLog$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  :L0
  .prologue
  .line 26
    new-instance v0, Ljava/io/StringWriter;
    invoke-direct { v0 }, Ljava/io/StringWriter;-><init>()V
  .line 27
    new-instance v1, Ljava/io/PrintWriter;
    invoke-direct { v1, v0 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual { p2, v1 }, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
  .line 28
    new-instance v1, Ljava/io/FileOutputStream;
    iget-object v2, p0, Lapp/personal/habits/CrashLog$1;->val$f:Ljava/io/File;
    invoke-direct { v1, v2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  .line 29
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "UTF-8"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/io/FileOutputStream;->write([B)V
  .line 30
    invoke-virtual { v1 }, Ljava/io/FileOutputStream;->close()V
  :L1
  .line 33
    iget-object v0, p0, Lapp/personal/habits/CrashLog$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :L2
    iget-object v0, p0, Lapp/personal/habits/CrashLog$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    invoke-interface { v0, p1, p2 }, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
  :L2
  .line 34
    return-void
  :L3
  .line 31
    move-exception v0
    goto :L1
.end method
