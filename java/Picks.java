package app.personal.habits;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/** Files and folders picked on the phone: backups, the journal file, and restoring. */
final class Picks {
    static final int BACKUP = 11, RESTORE = 12, FOLDER = 13, OBSIDIAN = 14, UNREAD = 15;

    private Picks() {}

    static void open(MainActivity a, Intent i, int code) {
        try {
            a.startActivityForResult(i, code);
        } catch (RuntimeException e) {
            a.toast("This phone has no app for picking files");
        }
    }

    static void saveUnread(MainActivity a) {
        open(a, new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/json")
                .putExtra(Intent.EXTRA_TITLE, "habits-unread-" + Clock.today() + ".json"), UNREAD);
    }

    static void result(final MainActivity a, int code, int ok, Intent i) {
        if (ok != -1 || i == null || i.getData() == null) return;
        Uri at = i.getData();
        if (code == OBSIDIAN) obsidian(a, at);
        else if (code == FOLDER) folder(a, at);
        else if (code == BACKUP) {
            try {
                write(a, at, Store.toJson(Store.view(a)).toString(2).getBytes("UTF-8"));
                a.toast("Backup saved");
            } catch (Exception e) {
                a.toast("Couldn't save the backup" + why(e));
            }
        } else if (code == UNREAD) {
            try {
                write(a, at, all(new FileInputStream(Care.aside(a))));
                a.toast("Copy saved");
            } catch (Exception e) {
                a.toast("Couldn't save the copy" + why(e));
            }
        } else if (code == RESTORE) restore(a, at);
    }

    private static String why(Exception e) { return e.getMessage() == null ? "" : ": " + e.getMessage(); }

    private static void write(Context c, Uri at, byte[] b) throws IOException {
        OutputStream out = c.getContentResolver().openOutputStream(at, "wt");
        if (out == null) throw new IOException("that place can't be written to");
        try {
            out.write(b);
        } finally {
            out.close();
        }
    }

    private static byte[] all(InputStream in) throws IOException {
        if (in == null) throw new IOException("that file can't be opened");
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] b = new byte[8192];
            for (int n; (n = in.read(b)) > 0; ) out.write(b, 0, n);
            return out.toByteArray();
        } finally {
            in.close();
        }
    }

    private static void obsidian(final MainActivity a, Uri at) {
        if (Obsidian.setFolder(a, at)) {
            a.toast("Writing Habits Journal.md…");
            Obsidian.exportNow(a, new Runnable() {
                @Override public void run() {
                    wrote(a, "Journal file written");
                    a.render();
                }
            });
        } else a.toast("Couldn't use that folder. Try another one.");
        a.render();
    }

    /** After the journal file was written, or wasn't. */
    static void wrote(MainActivity a, String good) {
        a.toast(Obsidian.lastError(a) == null ? good : "Couldn't write the journal file. " + Obsidian.lastError(a));
    }

    private static void folder(final MainActivity a, Uri at) {
        if (AutoBackup.setFolder(a, at)) {
            a.toast("Auto-backup is on. Backing up now…");
            AutoBackup.runNow(a, new Runnable() {
                @Override public void run() {
                    String e = AutoBackup.lastError(a);
                    if (e != null) a.toast("The backup didn't work. " + e);
                    a.render();
                }
            });
        } else a.toast("Couldn't use that folder. Try another one.");
        a.render();
    }

    private static void restore(final MainActivity a, Uri at) {
        byte[] b;
        try {
            b = all(a.getContentResolver().openInputStream(at));
        } catch (Exception e) {
            a.toast("Couldn't open that file" + why(e));
            return;
        }
        final Store.Data d;
        try {
            d = Store.fromJson(new String(b, "UTF-8"));
        } catch (Exception e) {
            a.toast("That file isn't a Habits backup");
            return;
        }
        a.confirm("Restore this backup?", Care.many(d.habits.size(), "habit") + ", " + Care.many(d.todos.size(), "task") + " in "
                + Care.many(Math.max(1, d.lists.size()), "list") + ".\n\nThis replaces everything currently in the app.", "Restore", new Runnable() {
            @Override public void run() {
                a.detailId = null;
                a.setListFilter("");
                a.undoable("Backup restored", new Runnable() {
                    @Override public void run() { Store.save(a, d); }
                });
            }
        });
    }

    /** Lets go of a folder, unless the other one (the daily backup or the journal file) still uses it. */
    static void release(Context c, Uri at) {
        if (at.equals(AutoBackup.folder(c)) && at.equals(Obsidian.folder(c))) return;
        try {
            c.getContentResolver().releasePersistableUriPermission(at, 3);
        } catch (RuntimeException ignored) {}
    }

    /** Before a new folder for the journal file: the one it leaves. */
    static void leaveObsidian(Context c, Uri next) {
        Uri was = Obsidian.folder(c);
        if (was != null && !was.equals(next)) release(c, was);
    }

    /** One is still being written. Starts again when it's finished, so the newest change is in it. */
    static void later(final Context c, final Runnable done, final boolean journal) {
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override public void run() {
                if (journal) Obsidian.exportNow(c, done);
                else AutoBackup.runNow(c, done);
            }
        }, 500);
    }
}
