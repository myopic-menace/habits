package app.personal.habits;

/* loaded from: classes.dex */
final class AutoBackup {
    static final int KEEP = 14;
    private static final java.lang.String KEY_ERR = "backupError";
    private static final java.lang.String KEY_LAST = "backupLast";
    private static final java.lang.String KEY_TREE = "backupTree";
    private static final java.lang.String PREFIX = "habits-backup-";
    private static volatile boolean running;

    private AutoBackup() {
    }

    static android.net.Uri folder(android.content.Context context) {
        java.lang.String string = app.personal.habits.Store.prefs(context).getString(KEY_TREE, null);
        if (string == null) {
            return null;
        }
        return android.net.Uri.parse(string);
    }

    static java.lang.String folderName(android.content.Context context) {
        android.net.Uri folder = folder(context);
        if (folder == null) {
            return null;
        }
        try {
            java.lang.String treeDocumentId = android.provider.DocumentsContract.getTreeDocumentId(folder);
            int indexOf = treeDocumentId.indexOf(58);
            if (indexOf >= 0) {
                treeDocumentId = treeDocumentId.substring(indexOf + 1);
            }
            return treeDocumentId.isEmpty() ? "Internal storage" : treeDocumentId;
        } catch (java.lang.Exception e) {
            return "chosen folder";
        }
    }

    static long lastBackup(android.content.Context context) {
        return app.personal.habits.Store.prefs(context).getLong(KEY_LAST, 0L);
    }

    static java.lang.String lastError(android.content.Context context) {
        return app.personal.habits.Store.prefs(context).getString(KEY_ERR, null);
    }

    static boolean setFolder(android.content.Context context, android.net.Uri uri) {
        try {
            context.getContentResolver().takePersistableUriPermission(uri, 3);
            android.net.Uri folder = folder(context);
            if (folder != null && !folder.equals(uri)) {
                release(context, folder);
            }
            app.personal.habits.Store.prefs(context).edit().putString(KEY_TREE, uri.toString()).remove(KEY_LAST).remove(KEY_ERR).apply();
            return true;
        } catch (java.lang.Exception e) {
            return false;
        }
    }

    static void turnOff(android.content.Context context) {
        android.net.Uri folder = folder(context);
        if (folder != null) {
            release(context, folder);
        }
        app.personal.habits.Store.prefs(context).edit().remove(KEY_TREE).remove(KEY_LAST).remove(KEY_ERR).apply();
    }

    private static void release(android.content.Context context, android.net.Uri uri) {
        try {
            context.getContentResolver().releasePersistableUriPermission(uri, 3);
        } catch (java.lang.Exception e) {
        }
    }

    static boolean due(android.content.Context context) {
        if (folder(context) == null) {
            return false;
        }
        long lastBackup = lastBackup(context);
        return lastBackup == 0 || !app.personal.habits.Actions.dateOf(lastBackup).equals(app.personal.habits.Clock.today());
    }

    static void runIfDue(android.content.Context context) {
        if (due(context)) {
            runNow(context, null);
        }
    }

    static void runNow(android.content.Context context, final java.lang.Runnable runnable) {
        final android.content.Context applicationContext = context.getApplicationContext();
        if (!running) {
            running = true;
            new java.lang.Thread(new java.lang.Runnable() { // from class: app.personal.habits.AutoBackup.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        app.personal.habits.AutoBackup.backupSync(applicationContext);
                    } finally {
                        boolean unused = app.personal.habits.AutoBackup.running = false;
                        if (runnable != null) {
                            new android.os.Handler(android.os.Looper.getMainLooper()).post(runnable);
                        }
                    }
                }
            }, "auto-backup").start();
        }
    }

    static boolean backupSync(android.content.Context context) {
        android.net.Uri folder = folder(context);
        if (folder == null) {
            return false;
        }
        android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(context);
        try {
            android.content.ContentResolver contentResolver = context.getContentResolver();
            java.lang.String treeDocumentId = android.provider.DocumentsContract.getTreeDocumentId(folder);
            android.net.Uri buildDocumentUriUsingTree = android.provider.DocumentsContract.buildDocumentUriUsingTree(folder, treeDocumentId);
            java.lang.String str = PREFIX + app.personal.habits.Clock.today() + ".json";
            android.net.Uri uri = null;
            for (java.lang.String[] strArr : list(contentResolver, folder, treeDocumentId)) {
                uri = strArr[1].equals(str) ? android.provider.DocumentsContract.buildDocumentUriUsingTree(folder, strArr[0]) : uri;
            }
            if (uri == null) {
                uri = android.provider.DocumentsContract.createDocument(contentResolver, buildDocumentUriUsingTree, "application/json", str);
            }
            if (uri == null) {
                throw new java.lang.IllegalStateException("Couldn't create the backup file");
            }
            java.lang.String jSONObject = app.personal.habits.Store.toJson(app.personal.habits.Store.view(context)).toString(2);
            java.io.OutputStream openOutputStream = contentResolver.openOutputStream(uri, "wt");
            if (openOutputStream == null) {
                throw new java.lang.IllegalStateException("Couldn't open the backup file");
            }
            openOutputStream.write(jSONObject.getBytes("UTF-8"));
            openOutputStream.close();
            java.util.ArrayList arrayList = new java.util.ArrayList();
            for (java.lang.String[] strArr2 : list(contentResolver, folder, treeDocumentId)) {
                if (strArr2[1].matches("habits-backup-\\d{4}-\\d{2}-\\d{2}( \\(\\d+\\))?\\.json")) {
                    arrayList.add(strArr2);
                }
            }
            java.util.Collections.sort(arrayList, new java.util.Comparator<java.lang.String[]>() { // from class: app.personal.habits.AutoBackup.2
                @Override // java.util.Comparator
                public int compare(java.lang.String[] strArr3, java.lang.String[] strArr4) {
                    return strArr4[1].compareTo(strArr3[1]);
                }
            });
            int i = KEEP;
            while (true) {
                int i2 = i;
                if (i2 < arrayList.size()) {
                    try {
                        android.provider.DocumentsContract.deleteDocument(contentResolver, android.provider.DocumentsContract.buildDocumentUriUsingTree(folder, ((java.lang.String[]) arrayList.get(i2))[0]));
                    } catch (java.lang.Exception e) {
                    }
                    i = i2 + 1;
                } else {
                    prefs.edit().putLong(KEY_LAST, java.lang.System.currentTimeMillis()).remove(KEY_ERR).apply();
                    return true;
                }
            }
        } catch (java.lang.Exception e2) {
            java.lang.String message = e2.getMessage();
            if (e2 instanceof java.lang.SecurityException) {
                message = "Lost access to the folder. Choose it again.";
            }
            android.content.SharedPreferences.Editor edit = prefs.edit();
            if (message == null) {
                message = e2.getClass().getSimpleName();
            }
            edit.putString(KEY_ERR, message).apply();
            return false;
        }
    }

    private static java.util.List<java.lang.String[]> list(android.content.ContentResolver contentResolver, android.net.Uri uri, java.lang.String str) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        android.database.Cursor query = contentResolver.query(android.provider.DocumentsContract.buildChildDocumentsUriUsingTree(uri, str), new java.lang.String[]{"document_id", "_display_name"}, null, null, null);
        if (query == null) {
            return arrayList;
        }
        while (query.moveToNext()) {
            try {
                java.lang.String string = query.getString(0);
                java.lang.String string2 = query.getString(1);
                if (string != null && string2 != null) {
                    arrayList.add(new java.lang.String[]{string, string2});
                }
            } finally {
                query.close();
            }
        }
        return arrayList;
    }
}
