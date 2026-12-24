package app.personal.habits;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.HashSet;
import java.util.Set;

/** Reminders: when they are due, taking them down again, and saying so when the phone won't show them. */
final class Nudge {
    private static final String ALLOW = "android.permission.POST_NOTIFICATIONS";

    private Nudge() {}

    /** Minutes after midnight on the wall clock: 8 AM is 8 AM on the days the clocks change too. */
    static long at(LocalDate day, int minutes) {
        return day.atTime(LocalTime.MIDNIGHT).plusMinutes(minutes).atZone(ZoneId.systemDefault()).toInstant().toEpochMilli();
    }

    /** The last look for reminders. It can't be ahead of now: that happens when the phone's clock was wrong for a while. */
    static long last(long saved) { return Math.min(saved, System.currentTimeMillis() + 60000); }

    /** A button on a task's reminder. It carries which occurrence it is about. */
    static PendingIntent act(Context c, String action, Todo t) {
        Intent i = new Intent(c, ReminderReceiver.class).setAction(action).putExtra("item_id", t.id).putExtra("seen", Care.seen(t));
        return PendingIntent.getBroadcast(c, (action + t.id).hashCode(), i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    /** Takes down reminders for things that have been done, moved or deleted since. */
    static void tidy(Context c) {
        NotificationManager nm = c.getSystemService(NotificationManager.class);
        StatusBarNotification[] up;
        try {
            up = nm.getActiveNotifications();
        } catch (RuntimeException e) {
            return;
        }
        if (up == null || up.length == 0) return;
        Store.Data d = Store.view(c);
        LocalDate day = Clock.today();
        long soon = System.currentTimeMillis() + 60000;
        Set<Integer> keep = new HashSet<>();
        for (Habit h : d.habits) {
            boolean met = h.weekly() ? h.weekProgress(day, d.env()) >= 0.9999 : h.complete(day);
            if (!met && !h.excused(day, d.env())) keep.add(Scheduler.habitNotifId(h.id));
        }
        for (Todo t : d.todos) {
            long at = Scheduler.todoAt(t);
            if (!t.checked && at >= 0 && at <= soon) keep.add(Scheduler.todoNotifId(t.id));
        }
        Mind.Day j = d.journal.get(day);
        if (j == null || !j.morningDone()) keep.add(7101);
        if (j == null || !j.evening) keep.add(7102);
        for (StatusBarNotification s : up) {
            if (Scheduler.CHANNEL.equals(s.getNotification().getChannelId()) && !keep.contains(s.getId())) nm.cancel(s.getId());
        }
    }

    static boolean shown(Context c) {
        NotificationManager nm = c.getSystemService(NotificationManager.class);
        if (!nm.areNotificationsEnabled()) return false;
        NotificationChannel ch = nm.getNotificationChannel(Scheduler.CHANNEL);
        return ch == null || ch.getImportance() != NotificationManager.IMPORTANCE_NONE;
    }

    /** Asks for notifications when something needs them. If the phone no longer asks, says where they are turned on. */
    static void allow(final MainActivity a) {
        if (shown(a)) return;
        SharedPreferences p = Store.prefs(a);
        if (Build.VERSION.SDK_INT >= 33 && a.checkSelfPermission(ALLOW) != 0
                && (!p.getBoolean("askedNotif", false) || a.shouldShowRequestPermissionRationale(ALLOW))) {
            p.edit().putBoolean("askedNotif", true).apply();
            a.requestPermissions(new String[]{ALLOW}, 5);
            return;
        }
        String day = Clock.today().toString();
        if (day.equals(p.getString("notifTold", ""))) return;      // once a day is enough
        p.edit().putString("notifTold", day).apply();
        U.dialog(a).setTitle("Reminders are turned off")
                .setMessage("This phone isn't letting Habits show notifications, so reminders and timers will stay quiet.")
                .setPositiveButton("Open settings", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) {
                        try {
                            a.startActivity(new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, a.getPackageName()));
                        } catch (RuntimeException e) {
                            a.toast("Open the phone's settings, then Apps, Habits, Notifications");
                        }
                    }
                }).setNegativeButton("Not now", null).create().show();
    }
}
