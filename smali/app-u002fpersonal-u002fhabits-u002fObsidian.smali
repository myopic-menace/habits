.class final Lapp/personal/habits/Obsidian;
.super Ljava/lang/Object;
.source "Obsidian.java"

.field final static FILE:Ljava/lang/String; = "Habits Journal.md"

.field private final static KEY_ERR:Ljava/lang/String; = "obsError"

.field private final static KEY_LAST:Ljava/lang/String; = "obsLast"

.field private final static KEY_SINCE:Ljava/lang/String; = "obsSince"

.field private final static KEY_TREE:Ljava/lang/String; = "obsTree"

.field private static volatile running:Z

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$002(Z)Z
  .registers 1
  .prologue
  .line 21
    sput-boolean p0, Lapp/personal/habits/Obsidian;->running:Z
    return p0
.end method

.method static allHistory(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 92
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsSince"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsWipe"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 93
    invoke-static { p0, p1 }, Lapp/personal/habits/Obsidian;->exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  .line 94
    return-void
.end method

.method static exportIfDue(Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 98
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :L1
  :L0
  .line 101
    return-void
  :L1
  .line 99
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->lastExport(Landroid/content/Context;)J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/32 v2, 3600000
    cmp-long v0, v0, v2
    if-ltz v0, :L0
  .line 100
    const/4 v0, 0
    invoke-static { p0, v0 }, Lapp/personal/habits/Obsidian;->exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
    goto :L0
.end method

.method static exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 109
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
  .line 110
    sget-boolean v1, Lapp/personal/habits/Obsidian;->running:Z
    if-nez v1, :LL
    invoke-static { v0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v1
    if-nez v1, :L2
  :L0
  .line 111
    if-eqz p1, :L1
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 125
    return-void
  :LL
    const/4 v1, 1
    invoke-static { v0, p1, v1 }, Lapp/personal/habits/Picks;->later(Landroid/content/Context;Ljava/lang/Runnable;Z)V
    goto :L1
  :L2
  .line 114
    const/4 v1, 1
    sput-boolean v1, Lapp/personal/habits/Obsidian;->running:Z
  .line 115
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lapp/personal/habits/Obsidian$1;
    invoke-direct { v2, v0, p1 }, Lapp/personal/habits/Obsidian$1;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    const-string v0, "obsidian-export"
    invoke-direct { v1, v2, v0 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
  .line 124
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
    goto :L1
.end method

.method static exportSoon(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 105
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 0
    invoke-static { p0, v0 }, Lapp/personal/habits/Obsidian;->exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  :L0
  .line 106
    return-void
.end method

.method static exportSync(Landroid/content/Context;)Z
  .catch Ljava/lang/Exception; { :L1 .. :L5 } :L5
  .catch Ljava/lang/Exception; { :L8 .. :L11 } :L5
  .registers 9
  .prologue
    const/4 v1, 0
  .line 128
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v3
  .line 129
    if-nez v3, :L1
    move v0, v1
  :L0
  .line 151
    return v0
  :L1
  .line 131
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
  .line 132
    invoke-static { v3 }, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v5
  .line 133
    invoke-static { v4, v3, v5 }, Lapp/personal/habits/Obsidian;->find(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
  .line 134
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v6, "obsWipe"
    const/4 v7, 0
    invoke-interface { v2, v6, v7 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
  .line 135
    if-eqz v0, :L2
    if-eqz v2, :L8
  :L2
    const/4 v2, 0
  :L3
  .line 136
    if-nez v0, :L4
  .line 137
    invoke-static { v3, v5 }, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
  .line 138
    const-string v3, "text/markdown"
    const-string v5, "Habits Journal.md"
    invoke-static { v4, v0, v3, v5 }, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
  :L4
  .line 140
    if-nez v0, :L9
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v2, "Couldn't create Habits Journal.md"
    invoke-direct { v0, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
  .line 148
    move-exception v0
    move-object v2, v0
  .line 149
    nop
    instance-of v0, v2, Ljava/lang/SecurityException;
    if-eqz v0, :L12
    const-string v0, "Lost access to the folder. Choose it again."
  :L6
  .line 150
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-interface { v3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    const-string v4, "obsError"
    if-nez v0, :L7
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
  :L7
    invoke-interface { v3, v4, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    move v0, v1
  .line 151
    goto :L0
  :L8
  .line 135
    invoke-static { v4, v0 }, Lapp/personal/habits/Obsidian;->read(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v2
    goto :L3
  :L9
  .line 141
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v3
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->since(Landroid/content/Context;)Ljava/time/LocalDate;
    move-result-object v5
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v6
    invoke-static { v3, v2, v5, v6 }, Lapp/personal/habits/Md;->build(Lapp/personal/habits/Store$Data;Ljava/lang/String;Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v2
  .line 142
    const-string v3, "wt"
    invoke-virtual { v4, v0, v3 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v0
  .line 143
    if-nez v0, :L10
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v2, "Couldn't open Habits Journal.md"
    invoke-direct { v0, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L10
  .line 144
    const-string v3, "UTF-8"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/io/OutputStream;->write([B)V
  .line 145
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  .line 146
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "obsLast"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-interface { v0, v2, v4, v5 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "obsError"
    invoke-interface { v0, v2 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "obsWipe"
    invoke-interface { v0, v2 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L11
  .line 147
    const/4 v0, 1
    goto/16 :L0
  :L12
  .line 149
    invoke-virtual { v2 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    goto :L6
.end method

.method private static find(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
  .catchall { :L1 .. :L2 } :L4
  .registers 9
  .prologue
    const/4 v5, 1
    const/4 v4, 0
    const/4 v3, 0
  .line 156
    invoke-static { p1, p2 }, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
  .line 157
    const/4 v0, 2
    new-array v2, v0, [Ljava/lang/String;
    const-string v0, "document_id"
    aput-object v0, v2, v4
    const-string v0, "_display_name"
    aput-object v0, v2, v5
    move-object v0, p0
    move-object v4, v3
    move-object v5, v3
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
  .line 159
    if-nez v1, :L1
  :L0
  .line 166
    return-object v3
  :L1
  .line 161
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v0
    if-eqz v0, :L3
  .line 162
    const-string v0, "Habits Journal.md"
    const/4 v2, 1
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
    invoke-interface { v1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
  :L2
    move-result-object v3
  .line 164
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    goto :L0
  :L3
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    goto :L0
  :L4
    move-exception v0
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 165
    throw v0
.end method

.method static folder(Landroid/content/Context;)Landroid/net/Uri;
  .registers 4
  .prologue
    const/4 v0, 0
  .line 29
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "obsTree"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 30
    if-nez v1, :L1
  :L0
    return-object v0
  :L1
    invoke-static { v1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    goto :L0
.end method

.method static folderName(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L1 .. :L3 } :L4
  .registers 3
  .prologue
  .line 34
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
  .line 35
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 42
    return-object v0
  :L1
  .line 37
    invoke-static { v0 }, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 38
    const/16 v1, 58
    invoke-virtual { v0, v1 }, Ljava/lang/String;->indexOf(I)I
    move-result v1
  .line 39
    if-ltz v1, :L2
    add-int/lit8 v1, v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 40
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    const-string v0, "Internal storage"
  :L3
    goto :L0
  :L4
  .line 41
    move-exception v0
  .line 42
    const-string v0, "chosen folder"
    goto :L0
.end method

.method static lastError(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 51
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "obsError"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static lastExport(Landroid/content/Context;)J
  .registers 5
  .prologue
  .line 47
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "obsLast"
    const-wide/16 v2, 0
    invoke-interface { v0, v1, v2, v3 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v0
    return-wide v0
.end method

.method private static read(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 7
  .prologue
  .line 170
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 171
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 177
    return-object v0
  :L1
  .line 172
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 173
    const/16 v2, 16384
    new-array v2, v2, [B
  :L2
  .line 175
    invoke-virtual { v0, v2 }, Ljava/io/InputStream;->read([B)I
    move-result v3
    if-lez v3, :L3
    const/4 v4, 0
    invoke-virtual { v1, v2, v4, v3 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L2
  :L3
  .line 176
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  .line 177
    const-string v0, "UTF-8"
    invoke-virtual { v1, v0 }, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method static setFolder(Landroid/content/Context;Landroid/net/Uri;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 62
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const/4 v1, 3
    invoke-virtual { v0, p1, v1 }, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    invoke-static { p0, p1 }, Lapp/personal/habits/Picks;->leaveObsidian(Landroid/content/Context;Landroid/net/Uri;)V
  :L1
  .line 67
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsTree"
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsLast"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsError"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 68
    const/4 v0, 1
  :L2
    return v0
  :L3
  .line 64
    move-exception v0
  .line 65
    const/4 v0, 0
    goto :L2
.end method

.method static since(Landroid/content/Context;)Ljava/time/LocalDate;
  .registers 4
  .prologue
    const/4 v0, 0
  .line 56
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "obsSince"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 57
    if-nez v1, :L1
  :L0
    return-object v0
  :L1
    invoke-static { v1 }, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
.end method

.method static startOver(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 86
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsSince"
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsWipe"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 87
    invoke-static { p0, p1 }, Lapp/personal/habits/Obsidian;->exportNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  .line 88
    return-void
.end method

.method static turnOff(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  .prologue
  .line 72
    invoke-static { p0 }, Lapp/personal/habits/Obsidian;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
  .line 73
    if-eqz v0, :L1
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 75
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v2, 3
    invoke-virtual { v1, v0, v2 }, Landroid/content/ContentResolver;->releasePersistableUriPermission(Landroid/net/Uri;I)V
  :L1
  .line 81
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsTree"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsLast"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "obsError"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 82
    return-void
  :L2
  .line 77
    move-exception v0
    goto :L1
.end method
