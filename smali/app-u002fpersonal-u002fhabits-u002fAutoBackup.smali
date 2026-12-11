.class final Lapp/personal/habits/AutoBackup;
.super Ljava/lang/Object;
.source "AutoBackup.java"

.field final static KEEP:I = 14

.field private final static KEY_ERR:Ljava/lang/String; = "backupError"

.field private final static KEY_LAST:Ljava/lang/String; = "backupLast"

.field private final static KEY_TREE:Ljava/lang/String; = "backupTree"

.field private final static PREFIX:Ljava/lang/String; = "habits-backup-"

.field private static volatile running:Z

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$002(Z)Z
  .registers 1
  .prologue
  .line 22
    sput-boolean p0, Lapp/personal/habits/AutoBackup;->running:Z
    return p0
.end method

.method static backupSync(Landroid/content/Context;)Z
  .catch Ljava/lang/Exception; { :L2 .. :L7 } :L7
  .catch Ljava/lang/Exception; { :L10 .. :L15 } :L7
  .catch Ljava/lang/Exception; { :L16 .. :L17 } :L20
  .catch Ljava/lang/Exception; { :L18 .. :L19 } :L7
  .registers 13
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 116
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v4
  .line 117
    if-nez v4, :L1
    move v0, v2
  :L0
  .line 154
    return v0
  :L1
  .line 118
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v5
  :L2
  .line 120
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v6
  .line 121
    invoke-static { v4 }, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v7
  .line 122
    invoke-static { v4, v7 }, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v8
  .line 123
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "habits-backup-"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ".json"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
  .line 124
    invoke-static { v6, v4, v7 }, Lapp/personal/habits/AutoBackup;->list(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
  .line 125
    const/4 v1, 0
  .line 126
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v10
  :L3
    invoke-interface { v10 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v10 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    const/4 v11, 1
    aget-object v11, v0, v11
    invoke-virtual { v11, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-eqz v11, :L21
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { v4, v0 }, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
  :L4
    move-object v1, v0
    goto :L3
  :L5
  .line 127
    if-nez v1, :L6
    const-string v0, "application/json"
    invoke-static { v6, v8, v0, v9 }, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
  :L6
  .line 128
    if-nez v1, :L10
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Couldn't create the backup file"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
  .line 150
    move-exception v0
    move-object v1, v0
  .line 151
    invoke-virtual { v1 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
  .line 152
    instance-of v3, v1, Ljava/lang/SecurityException;
    if-eqz v3, :L8
    const-string v0, "Lost access to the folder. Choose it again."
  :L8
  .line 153
    invoke-interface { v5 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    const-string v4, "backupError"
    if-nez v0, :L9
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
  :L9
    invoke-interface { v3, v4, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    move v0, v2
  .line 154
    goto/16 :L0
  :L10
  .line 129
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/Store;->toJson(Lapp/personal/habits/Store$Data;)Lorg/json/JSONObject;
    move-result-object v0
    const/4 v8, 2
    invoke-virtual { v0, v8 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object v0
  .line 130
    const-string v8, "wt"
    invoke-virtual { v6, v1, v8 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v1
  .line 131
    if-nez v1, :L11
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Couldn't open the backup file"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L11
  .line 132
    const-string v8, "UTF-8"
    invoke-virtual { v0, v8 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/io/OutputStream;->write([B)V
  .line 133
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  .line 136
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8 }, Ljava/util/ArrayList;-><init>()V
  .line 137
    invoke-static { v6, v4, v7 }, Lapp/personal/habits/AutoBackup;->list(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L12
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    const/4 v7, 1
    aget-object v7, v0, v7
    const-string v9, "habits-backup-\\d{4}-\\d{2}-\\d{2}( \\(\\d+\\))?\\.json"
    invoke-virtual { v7, v9 }, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L12
    invoke-interface { v8, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L12
  :L13
  .line 138
    new-instance v0, Lapp/personal/habits/AutoBackup$2;
    invoke-direct { v0 }, Lapp/personal/habits/AutoBackup$2;-><init>()V
    invoke-static { v8, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 141
    const/16 v0, 14
    move v1, v0
  :L14
    invoke-interface { v8 }, Ljava/util/List;->size()I
  :L15
    move-result v0
    if-ge v1, v0, :L18
  :L16
  .line 143
    invoke-interface { v8, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    const/4 v7, 0
    aget-object v0, v0, v7
    invoke-static { v4, v0 }, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-static { v6, v0 }, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
  :L17
  .line 141
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L14
  :L18
  .line 148
    invoke-interface { v5 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupLast"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    invoke-interface { v0, v1, v6, v7 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupError"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L19
    move v0, v3
  .line 149
    goto/16 :L0
  :L20
  .line 144
    move-exception v0
    goto :L17
  :L21
    move-object v0, v1
    goto/16 :L4
.end method

.method static due(Landroid/content/Context;)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 87
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v1
    if-nez v1, :L1
  :L0
  .line 89
    return v0
  :L1
  .line 88
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->lastBackup(Landroid/content/Context;)J
    move-result-wide v2
  .line 89
    const-wide/16 v4, 0
    cmp-long v1, v2, v4
    if-eqz v1, :L2
    invoke-static { v2, v3 }, Lapp/personal/habits/Actions;->dateOf(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
  :L2
    const/4 v0, 1
    goto :L0
.end method

.method static folder(Landroid/content/Context;)Landroid/net/Uri;
  .registers 4
  .prologue
    const/4 v0, 0
  .line 31
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "backupTree"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 32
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
  .line 37
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
  .line 38
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 46
    return-object v0
  :L1
  .line 40
    invoke-static { v0 }, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
  .line 41
    const/16 v1, 58
    invoke-virtual { v0, v1 }, Ljava/lang/String;->indexOf(I)I
    move-result v1
  .line 42
    if-ltz v1, :L2
    add-int/lit8 v1, v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 43
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    const-string v0, "Internal storage"
  :L3
    goto :L0
  :L4
  .line 45
    move-exception v0
  .line 46
    const-string v0, "chosen folder"
    goto :L0
.end method

.method static lastBackup(Landroid/content/Context;)J
  .registers 5
  .prologue
  .line 51
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "backupLast"
    const-wide/16 v2, 0
    invoke-interface { v0, v1, v2, v3 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v0
    return-wide v0
.end method

.method static lastError(Landroid/content/Context;)Ljava/lang/String;
  .registers 4
  .prologue
  .line 55
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "backupError"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static list(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/ContentResolver;",
      "Landroid/net/Uri;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List",
      "<[",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L3
  .registers 10
  .prologue
    const/4 v0, 2
    const/4 v3, 0
    const/4 v5, 1
    const/4 v4, 0
  .line 160
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
  .line 161
    invoke-static { p1, p2 }, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
  .line 162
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
  .line 164
    if-nez v1, :L1
    move-object v0, v6
  :L0
  .line 173
    return-object v0
  :L1
  .line 166
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v0
    if-eqz v0, :L4
  .line 167
    const/4 v0, 0
    invoke-interface { v1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v2, 1
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
  .line 168
    if-eqz v0, :L1
    if-eqz v2, :L1
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0
    aput-object v0, v3, v4
    const/4 v0, 1
    aput-object v2, v3, v0
    invoke-interface { v6, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 171
    move-exception v0
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 172
    throw v0
  :L4
  .line 171
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    move-object v0, v6
  .line 173
    goto :L0
.end method

.method private static release(Landroid/content/Context;Landroid/net/Uri;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 79
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const/4 v1, 3
    invoke-virtual { v0, p1, v1 }, Landroid/content/ContentResolver;->releasePersistableUriPermission(Landroid/net/Uri;I)V
  :L1
  .line 84
    return-void
  :L2
  .line 81
    move-exception v0
    goto :L1
.end method

.method static runIfDue(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 94
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->due(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
    invoke-static { p0, v0 }, Lapp/personal/habits/AutoBackup;->runNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  :L0
  .line 95
    return-void
.end method

.method static runNow(Landroid/content/Context;Ljava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 99
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
  .line 100
    sget-boolean v1, Lapp/personal/habits/AutoBackup;->running:Z
    if-eqz v1, :L1
  :L0
  .line 112
    return-void
  :L1
  .line 101
    const/4 v1, 1
    sput-boolean v1, Lapp/personal/habits/AutoBackup;->running:Z
  .line 102
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lapp/personal/habits/AutoBackup$1;
    invoke-direct { v2, v0, p1 }, Lapp/personal/habits/AutoBackup$1;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    const-string v0, "auto-backup"
    invoke-direct { v1, v2, v0 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
  .line 111
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
    goto :L0
.end method

.method static setFolder(Landroid/content/Context;Landroid/net/Uri;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L4
  .registers 5
  :L0
  .prologue
  .line 60
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const/4 v1, 3
    invoke-virtual { v0, p1, v1 }, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
  :L1
  .line 65
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
  .line 66
    if-eqz v0, :L2
    invoke-virtual { v0, p1 }, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    invoke-static { p0, v0 }, Lapp/personal/habits/AutoBackup;->release(Landroid/content/Context;Landroid/net/Uri;)V
  :L2
  .line 67
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupTree"
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupLast"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupError"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 68
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 62
    move-exception v0
  .line 63
    const/4 v0, 0
    goto :L3
.end method

.method static turnOff(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 72
    invoke-static { p0 }, Lapp/personal/habits/AutoBackup;->folder(Landroid/content/Context;)Landroid/net/Uri;
    move-result-object v0
  .line 73
    if-eqz v0, :L0
    invoke-static { p0, v0 }, Lapp/personal/habits/AutoBackup;->release(Landroid/content/Context;Landroid/net/Uri;)V
  :L0
  .line 74
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupTree"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupLast"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "backupError"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 75
    return-void
.end method
