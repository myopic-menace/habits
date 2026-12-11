package app.personal.habits;

/* loaded from: classes.dex */
public class JournalWidgetProvider extends android.appwidget.AppWidgetProvider {
    static final java.lang.String ACTION_MOOD = "app.personal.habits.W_MOOD";
    static final java.lang.String EXTRA_SCORE = "score";
    private static final int[] FACES = {app.personal.habits.R.id.face1, app.personal.habits.R.id.face2, app.personal.habits.R.id.face3, app.personal.habits.R.id.face4, app.personal.habits.R.id.face5};
    private static final int[] ON = {app.personal.habits.R.drawable.widget_face_1, app.personal.habits.R.drawable.widget_face_2, app.personal.habits.R.drawable.widget_face_3, app.personal.habits.R.drawable.widget_face_4, app.personal.habits.R.drawable.widget_face_5};

    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(android.content.Context context, android.appwidget.AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            appWidgetManager.updateAppWidget(i, build(context));
        }
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(android.content.Context context, android.content.Intent intent) {
        int intExtra;
        super.onReceive(context, intent);
        if (ACTION_MOOD.equals(intent.getAction()) && (intExtra = intent.getIntExtra(EXTRA_SCORE, 0)) >= 1 && intExtra <= 5) {
            java.time.LocalDate localDate = app.personal.habits.Clock.today();
            app.personal.habits.Mind.Mood mood = app.personal.habits.Store.view(context).moods.get(localDate);
            app.personal.habits.Mind.Mood mood2 = mood == null ? new app.personal.habits.Mind.Mood() : mood.copy();
            mood2.score = intExtra;
            app.personal.habits.Actions.setMood(context, localDate, mood2);
            app.personal.habits.Actions.changed(context);
            app.personal.habits.Store.flush();
        }
    }

    static android.widget.RemoteViews build(android.content.Context context) {
        int i = app.personal.habits.Pal.TEXT;
        app.personal.habits.Glass.init(context);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_journal);
        app.personal.habits.Mind.Mood mood = view.moods.get(localDate);
        remoteViews.setTextViewText(app.personal.habits.R.id.title, mood == null ? "HOW ARE YOU FEELING?" : "FEELING " + app.personal.habits.Mind.MOOD_NAMES[mood.score - 1].toUpperCase());
        remoteViews.setTextColor(app.personal.habits.R.id.title, app.personal.habits.Glass.ACCENT);
        remoteViews.setInt(app.personal.habits.R.id.hicon, "setColorFilter", app.personal.habits.Glass.ACCENT);
        int moodStreak = app.personal.habits.Mind.moodStreak(view.moods, localDate);
        remoteViews.setTextViewText(app.personal.habits.R.id.count, moodStreak > 1 ? moodStreak + " days" : "");
        for (int i2 = 0; i2 < 5; i2++) {
            boolean z = mood != null && mood.score == i2 + 1;
            remoteViews.setImageViewResource(FACES[i2], app.personal.habits.Ico.id(context, app.personal.habits.Mind.MOOD_ICONS[i2]));
            remoteViews.setInt(FACES[i2], "setColorFilter", z ? app.personal.habits.Pal.INK : app.personal.habits.Mind.MOOD_COLORS[i2]);
            remoteViews.setInt(FACES[i2], "setBackgroundResource", z ? ON[i2] : app.personal.habits.R.drawable.widget_btn);
            remoteViews.setContentDescription(FACES[i2], "Feeling " + app.personal.habits.Mind.MOOD_NAMES[i2].toLowerCase());
            remoteViews.setOnClickPendingIntent(FACES[i2], android.app.PendingIntent.getBroadcast(context, i2 + 7200, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.JournalWidgetProvider.class).setAction(ACTION_MOOD).putExtra(EXTRA_SCORE, i2 + 1), 201326592));
        }
        app.personal.habits.Mind.Day day = view.journal.get(localDate);
        boolean z2 = day != null && day.morningDone();
        boolean z3 = day != null && day.evening;
        remoteViews.setTextViewText(app.personal.habits.R.id.morning, z2 ? "Gratitude ✓" : "Morning");
        remoteViews.setTextViewText(app.personal.habits.R.id.evening, z3 ? "Wind-down ✓" : "Evening");
        remoteViews.setTextColor(app.personal.habits.R.id.morning, z2 ? app.personal.habits.Glass.ACCENT : -985862);
        if (z3) {
            i = app.personal.habits.Glass.ACCENT;
        }
        remoteViews.setTextColor(app.personal.habits.R.id.evening, i);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.morning, open(context, "@morning", 7210));
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.evening, open(context, "@evening", 7211));
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.jhead, android.app.PendingIntent.getActivity(context, 7212, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra("tab", 3).addFlags(335544320), 201326592));
        return remoteViews;
    }

    private static android.app.PendingIntent open(android.content.Context context, java.lang.String str, int i) {
        return android.app.PendingIntent.getActivity(context, i, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra("journal", str).addFlags(335544320), 201326592);
    }
}
