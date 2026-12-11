package app.personal.habits;

/* loaded from: classes.dex */
final class CrashLog {
    private static boolean installed;

    private CrashLog() {
    }

    static void install(android.content.Context context) {
        if (!installed) {
            installed = true;
            final java.io.File file = new java.io.File(context.getApplicationContext().getFilesDir(), "last_crash.txt");
            final java.lang.Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = java.lang.Thread.getDefaultUncaughtExceptionHandler();
            java.lang.Thread.setDefaultUncaughtExceptionHandler(new java.lang.Thread.UncaughtExceptionHandler() { // from class: app.personal.habits.CrashLog.1
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public void uncaughtException(java.lang.Thread thread, java.lang.Throwable th) {
                    try {
                        java.io.StringWriter stringWriter = new java.io.StringWriter();
                        th.printStackTrace(new java.io.PrintWriter(stringWriter));
                        java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(file);
                        fileOutputStream.write(stringWriter.toString().getBytes("UTF-8"));
                        fileOutputStream.close();
                    } catch (java.lang.Throwable th2) {
                    }
                    if (defaultUncaughtExceptionHandler != null) {
                        defaultUncaughtExceptionHandler.uncaughtException(thread, th);
                    }
                }
            });
        }
    }

    static void showIfAny(android.app.Activity activity) {
        java.lang.String str;
        java.io.File file = new java.io.File(activity.getFilesDir(), "last_crash.txt");
        if (file.exists()) {
            try {
                java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
                byte[] bArr = new byte[(int) java.lang.Math.min(file.length(), 8000L)];
                int read = fileInputStream.read(bArr);
                fileInputStream.close();
                str = new java.lang.String(bArr, 0, java.lang.Math.max(read, 0), "UTF-8");
            } catch (java.lang.Exception e) {
                str = "(couldn't read crash log)";
            }
            file.delete();
            new android.app.AlertDialog.Builder(activity).setTitle("Habits crashed last time").setMessage(str).setPositiveButton("OK", (android.content.DialogInterface.OnClickListener) null).show();
        }
    }
}
