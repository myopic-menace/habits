package app.personal.habits;

/* loaded from: classes.dex */
final class Obsidian {
    static final java.lang.String FILE = "Habits Journal.md";
    private static final java.lang.String KEY_ERR = "obsError";
    private static final java.lang.String KEY_LAST = "obsLast";
    private static final java.lang.String KEY_SINCE = "obsSince";
    private static final java.lang.String KEY_TREE = "obsTree";
    private static volatile boolean running;

    private Obsidian() {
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

    static long lastExport(android.content.Context context) {
        return app.personal.habits.Store.prefs(context).getLong(KEY_LAST, 0L);
    }

    static java.lang.String lastError(android.content.Context context) {
        return app.personal.habits.Store.prefs(context).getString(KEY_ERR, null);
    }

    static java.time.LocalDate since(android.content.Context context) {
        java.lang.String string = app.personal.habits.Store.prefs(context).getString(KEY_SINCE, null);
        if (string == null) {
            return null;
        }
        return java.time.LocalDate.parse(string);
    }

    static boolean setFolder(android.content.Context context, android.net.Uri uri) {
        try {
            context.getContentResolver().takePersistableUriPermission(uri, 3);
            app.personal.habits.Store.prefs(context).edit().putString(KEY_TREE, uri.toString()).remove(KEY_LAST).remove(KEY_ERR).apply();
            return true;
        } catch (java.lang.Exception e) {
            return false;
        }
    }

    static void turnOff(android.content.Context context) {
        android.net.Uri folder = folder(context);
        if (folder != null && !folder.equals(app.personal.habits.AutoBackup.folder(context))) {
            try {
                context.getContentResolver().releasePersistableUriPermission(folder, 3);
            } catch (java.lang.Exception e) {
            }
        }
        app.personal.habits.Store.prefs(context).edit().remove(KEY_TREE).remove(KEY_LAST).remove(KEY_ERR).apply();
    }

    static void startOver(android.content.Context context, java.lang.Runnable runnable) {
        app.personal.habits.Store.prefs(context).edit().putString(KEY_SINCE, app.personal.habits.Clock.today().toString()).putBoolean("obsWipe", true).apply();
        exportNow(context, runnable);
    }

    static void allHistory(android.content.Context context, java.lang.Runnable runnable) {
        app.personal.habits.Store.prefs(context).edit().remove(KEY_SINCE).putBoolean("obsWipe", true).apply();
        exportNow(context, runnable);
    }

    static void exportIfDue(android.content.Context context) {
        if (folder(context) != null && java.lang.System.currentTimeMillis() - lastExport(context) >= 3600000) {
            exportNow(context, null);
        }
    }

    static void exportSoon(android.content.Context context) {
        if (folder(context) != null) {
            exportNow(context, null);
        }
    }

    static void exportNow(android.content.Context context, final java.lang.Runnable runnable) {
        final android.content.Context applicationContext = context.getApplicationContext();
        if (running || folder(applicationContext) == null) {
            if (runnable != null) {
                runnable.run();
            }
        } else {
            running = true;
            new java.lang.Thread(new java.lang.Runnable() { // from class: app.personal.habits.Obsidian.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        app.personal.habits.Obsidian.exportSync(applicationContext);
                    } finally {
                        boolean unused = app.personal.habits.Obsidian.running = false;
                        if (runnable != null) {
                            new android.os.Handler(android.os.Looper.getMainLooper()).post(runnable);
                        }
                    }
                }
            }, "obsidian-export").start();
        }
    }

    static boolean exportSync(android.content.Context context) {
        android.net.Uri folder = folder(context);
        if (folder == null) {
            return false;
        }
        try {
            android.content.ContentResolver contentResolver = context.getContentResolver();
            java.lang.String treeDocumentId = android.provider.DocumentsContract.getTreeDocumentId(folder);
            android.net.Uri find = find(contentResolver, folder, treeDocumentId);
            java.lang.String read = (find == null || app.personal.habits.Store.prefs(context).getBoolean("obsWipe", false)) ? null : read(contentResolver, find);
            if (find == null) {
                find = android.provider.DocumentsContract.createDocument(contentResolver, android.provider.DocumentsContract.buildDocumentUriUsingTree(folder, treeDocumentId), "text/markdown", FILE);
            }
            if (find == null) {
                throw new java.lang.IllegalStateException("Couldn't create Habits Journal.md");
            }
            java.lang.String build = app.personal.habits.Md.build(app.personal.habits.Store.view(context), read, since(context), app.personal.habits.Clock.today());
            java.io.OutputStream openOutputStream = contentResolver.openOutputStream(find, "wt");
            if (openOutputStream == null) {
                throw new java.lang.IllegalStateException("Couldn't open Habits Journal.md");
            }
            openOutputStream.write(build.getBytes("UTF-8"));
            openOutputStream.close();
            app.personal.habits.Store.prefs(context).edit().putLong(KEY_LAST, java.lang.System.currentTimeMillis()).remove(KEY_ERR).remove("obsWipe").apply();
            return true;
        } catch (java.lang.Exception e) {
            java.lang.String message = e instanceof java.lang.SecurityException ? "Lost access to the folder. Choose it again." : e.getMessage();
            android.content.SharedPreferences.Editor edit = app.personal.habits.Store.prefs(context).edit();
            if (message == null) {
                message = e.getClass().getSimpleName();
            }
            edit.putString(KEY_ERR, message).apply();
            return false;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x002f, code lost:
    
        r3 = android.provider.DocumentsContract.buildDocumentUriUsingTree(r7, r1.getString(0));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static android.net.Uri find(android.content.ContentResolver r6, android.net.Uri r7, java.lang.String r8) {
        /*
            r5 = 1
            r4 = 0
            r3 = 0
            android.net.Uri r1 = android.provider.DocumentsContract.buildChildDocumentsUriUsingTree(r7, r8)
            r0 = 2
            java.lang.String[] r2 = new java.lang.String[r0]
            java.lang.String r0 = "document_id"
            r2[r4] = r0
            java.lang.String r0 = "_display_name"
            r2[r5] = r0
            r0 = r6
            r4 = r3
            r5 = r3
            android.database.Cursor r1 = r0.query(r1, r2, r3, r4, r5)
            if (r1 != 0) goto L1c
        L1b:
            return r3
        L1c:
            boolean r0 = r1.moveToNext()     // Catch: java.lang.Throwable -> L40
            if (r0 == 0) goto L3c
            java.lang.String r0 = "Habits Journal.md"
            r2 = 1
            java.lang.String r2 = r1.getString(r2)     // Catch: java.lang.Throwable -> L40
            boolean r0 = r0.equals(r2)     // Catch: java.lang.Throwable -> L40
            if (r0 == 0) goto L1c
            r0 = 0
            java.lang.String r0 = r1.getString(r0)     // Catch: java.lang.Throwable -> L40
            android.net.Uri r3 = android.provider.DocumentsContract.buildDocumentUriUsingTree(r7, r0)     // Catch: java.lang.Throwable -> L40
            r1.close()
            goto L1b
        L3c:
            r1.close()
            goto L1b
        L40:
            r0 = move-exception
            r1.close()
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: app.personal.habits.Obsidian.find(android.content.ContentResolver, android.net.Uri, java.lang.String):android.net.Uri");
    }

    private static java.lang.String read(android.content.ContentResolver contentResolver, android.net.Uri uri) throws java.lang.Exception {
        java.io.InputStream openInputStream = contentResolver.openInputStream(uri);
        if (openInputStream == null) {
            return null;
        }
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
        byte[] bArr = new byte[16384];
        while (true) {
            int read = openInputStream.read(bArr);
            if (read <= 0) {
                openInputStream.close();
                return byteArrayOutputStream.toString("UTF-8");
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }
}
