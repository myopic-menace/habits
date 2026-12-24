package app.personal.habits;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.widget.RemoteViews;

import java.time.LocalDate;

/** The journal widget: five faces for the mood, and buttons for the morning and evening pages. */
public class JournalWidgetProvider extends AppWidgetProvider {
    static final String ACTION_MOOD = "app.personal.habits.W_MOOD";
    static final String EXTRA_SCORE = "score";
    private static final int[] FACES = {R.id.face1, R.id.face2, R.id.face3, R.id.face4, R.id.face5};
    private static final int[] ON = {R.drawable.widget_face_1, R.drawable.widget_face_2, R.drawable.widget_face_3, R.drawable.widget_face_4, R.drawable.widget_face_5};
    private static final int OPEN = Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP;
    private static final int FIXED = PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE;

    @Override public void onAppWidgetOptionsChanged(Context c, AppWidgetManager m, int id, Bundle options) { Widgets.refreshAll(c); }

    @Override public void onUpdate(Context c, AppWidgetManager m, int[] ids) {
        for (int id : ids) m.updateAppWidget(id, build(c, id));
    }

    @Override public void onReceive(Context c, Intent intent) {
        super.onReceive(c, intent);
        int score = intent.getIntExtra(EXTRA_SCORE, 0);
        if (!ACTION_MOOD.equals(intent.getAction()) || score < 1 || score > 5) return;
        LocalDate day = Clock.today();
        Mind.Mood was = Store.view(c).moods.get(day), now = was == null ? new Mind.Mood() : was.copy();
        now.score = score;
        Actions.setMood(c, day, now);
        Actions.changed(c);
        Store.flush();
    }

    static RemoteViews build(Context c, int id) {
        Dusk.widgetId(c, id);
        int[] size = WidgetWords.size(c, id);
        Glass.init(c);
        Store.Data d = Store.view(c);
        LocalDate day = Clock.today();
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_journal);
        Dusk.widget(v);

        // Two launcher rows can be too low for the title, the faces and the buttons: the title goes first.
        boolean head = size[1] >= 138 || size[1] < 106, buttons = size[1] >= 106;
        int side = size[0] < 250 ? 8 : 20, top = head ? 10 : 6;
        float dp = c.getResources().getDisplayMetrics().density;
        v.setViewPadding(R.id.journal_root, Math.round(side * dp), Math.round(top * dp), Math.round(side * dp), Math.round(top * dp));
        v.setViewVisibility(R.id.jhead, head ? View.VISIBLE : View.GONE);
        v.setViewVisibility(R.id.jbuttons, buttons ? View.VISIBLE : View.GONE);

        Mind.Mood mood = d.moods.get(day);
        int streak = Mind.moodStreak(d.moods, day);
        WidgetWords.header(v, mood == null ? "How are you feeling?" : "Feeling " + Mind.MOOD_NAMES[mood.score - 1], streak > 1 ? streak + " days" : "", Glass.ACCENT, 0);
        int cell = (size[0] - 2 * side) / 5;
        for (int i = 0; i < 5; i++) {
            boolean on = mood != null && mood.score == i + 1;
            v.setImageViewResource(FACES[i], Ico.id(c, Mind.MOOD_ICONS[i]));
            v.setInt(FACES[i], "setColorFilter", on ? Pal.INK : Mind.MOOD_COLORS[i]);
            v.setInt(FACES[i], "setBackgroundResource", on ? ON[i] : R.drawable.widget_btn);
            v.setContentDescription(FACES[i], "Feeling " + Mind.MOOD_NAMES[i].toLowerCase());
            if (Build.VERSION.SDK_INT >= 31) {
                v.setViewLayoutWidth(FACES[i], Math.min(40, cell - 2), TypedValue.COMPLEX_UNIT_DIP);
                v.setViewLayoutHeight(FACES[i], Math.min(40, cell - 2), TypedValue.COMPLEX_UNIT_DIP);
            }
            v.setOnClickPendingIntent(FACES[i], PendingIntent.getBroadcast(c, i + 7200, new Intent(c, JournalWidgetProvider.class).setAction(ACTION_MOOD).putExtra(EXTRA_SCORE, i + 1), FIXED));
        }
        Mind.Day page = d.journal.get(day);
        boolean morning = page != null && page.morningDone(), evening = page != null && page.evening;
        WidgetWords.text(v, R.id.morning, morning ? "Gratitude ✓" : "Morning");
        WidgetWords.text(v, R.id.evening, evening ? "Wind-down ✓" : "Evening");
        WidgetWords.color(v, R.id.morning, morning ? Glass.ACCENT : Dusk.TEXT);
        WidgetWords.color(v, R.id.evening, evening ? Glass.ACCENT : Dusk.TEXT);
        v.setOnClickPendingIntent(R.id.morning, open(c, "@morning", 7210));
        v.setOnClickPendingIntent(R.id.evening, open(c, "@evening", 7211));
        v.setOnClickPendingIntent(R.id.jhead, PendingIntent.getActivity(c, 7212, new Intent(c, MainActivity.class).putExtra("tab", 3).addFlags(OPEN), FIXED));
        return v;
    }

    private static PendingIntent open(Context c, String page, int code) {
        return PendingIntent.getActivity(c, code, new Intent(c, MainActivity.class).putExtra("journal", page).addFlags(OPEN), FIXED);
    }
}
