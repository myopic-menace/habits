package app.personal.habits;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/** The rows of the Habits widgets: a list, a grid of rings with names, or rings alone on a small one. */
public class HabitsWidgetService extends RemoteViewsService {
    @Override public RemoteViewsFactory onGetViewFactory(Intent intent) {
        String mode = intent.getStringExtra("mode");
        return new Factory(getApplicationContext(), mode == null ? "list" : mode, intent.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, 0));
    }

    /** Today's habits in the order of the day: morning, afternoon, evening, anytime. */
    static List<Habit> todays(Store.Data d, LocalDate day) {
        ArrayList<Habit> out = new ArrayList<>();
        for (int part : new int[]{1, 2, 3, 0}) for (Habit h : d.habits) if (h.tod == part && Widgets.showInWidget(d, h, day)) out.add(h);
        return out;
    }

    /** The few words at the end of a row. With little room it is only the amount, or else only the streak. */
    static String extra(Habit h, LocalDate day, Habit.Env env, boolean little) {
        if (h.excused(day, env)) return "skipped";
        if (h.journal && !h.complete(day)) return "write";
        if (h.timerStart > 0) return "timing " + Habit.minutes(h.value(Actions.dateOf(h.timerStart)));
        String s = "";
        if (h.avoid) s = h.slipped(day) ? "slipped" : "";
        else if (h.sched == Habit.PER_WEEK) s = h.doneInWeek(Habit.weekOf(day, env)) + "/" + h.perWeek + (little ? "" : " wk");
        else if (h.sched == Habit.WEEK_TOTAL) s = amount(h, h.weekSum(Habit.weekOf(day, env)), little);
        else if (h.kind != Habit.CHECK) s = amount(h, h.value(day), little);
        else if (h.dayTarget() > 1) s = h.count(day) + "/" + (int) h.dayTarget();
        int n = h.streak(day, env);
        if (n <= 0 || (little && !s.isEmpty())) return s;
        String streak = n + (h.weekly() ? " wk" : "d");
        return s.isEmpty() ? streak : s + " · " + streak;
    }

    private static String amount(Habit h, double v, boolean little) {
        return (h.kind == Habit.TIMER ? h.fmt(v) : Habit.num(v)) + "/" + (little && h.kind == Habit.AMOUNT ? Habit.num(h.goal) : h.fmt(h.goal));
    }

    /** One habit as a row, used by the Today widget too. */
    static RemoteViews row(Context c, Habit h, LocalDate day, Habit.Env env, int ring) {
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_item_habit);
        Widgets.image(v, R.id.ring, Ring.bitmap(c, ring, Ring.Look.of(h, day, env)));
        WidgetWords.row(v, h.name, extra(h, day, env, WidgetWords.little()));
        return v;
    }

    static class Factory implements RemoteViewsService.RemoteViewsFactory {
        private final Context c;
        private final boolean grid, mini;
        private final int id;
        private List<Habit> items = new ArrayList<>();
        private LocalDate day = Clock.today();
        private Habit.Env env;

        Factory(Context c, String mode, int id) { this.c = c; this.id = id; grid = mode.equals("grid"); mini = mode.equals("mini"); }

        @Override public void onCreate() {}
        @Override public void onDestroy() {}

        @Override public void onDataSetChanged() {
            Glass.init(c);
            Store.Data d = Store.view(c);
            Actions.applyLive(d);
            env = d.env();
            day = Clock.today();
            items = todays(d, day);
        }

        @Override public int getCount() { return items.size(); }

        @Override public RemoteViews getViewAt(int i) {
            List<Habit> now = items;
            if (i >= now.size() || env == null) return null;
            WidgetWords.size(c, id);
            Habit h = now.get(i);
            RemoteViews v;
            if (mini || grid) {
                v = new RemoteViews(c.getPackageName(), mini ? R.layout.widget_item_mini : R.layout.widget_item_grid);
                Widgets.image(v, R.id.ring, Ring.bitmap(c, mini ? 38 : 40, Ring.Look.of(h, day, env)));
                if (grid) WidgetWords.text(v, R.id.name, h.name);
                else v.setContentDescription(R.id.ring, h.name);
            } else {
                v = row(c, h, day, env, 32);
            }
            v.setOnClickFillInIntent(R.id.item_root, new Intent().putExtra("item_id", h.id));
            return v;
        }

        @Override public RemoteViews getLoadingView() { return null; }
        @Override public int getViewTypeCount() { return 1; }
        @Override public long getItemId(int i) { return i < items.size() ? items.get(i).id.hashCode() : i; }
        @Override public boolean hasStableIds() { return true; }
    }
}
