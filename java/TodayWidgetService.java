package app.personal.habits;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/** The rows of the Today widget: habits, then tasks, each under a small heading with its count. */
public class TodayWidgetService extends RemoteViewsService {
    @Override public RemoteViewsFactory onGetViewFactory(Intent intent) {
        return new Factory(getApplicationContext(), intent.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, 0));
    }

    static class Factory implements RemoteViewsService.RemoteViewsFactory {
        private final Context c;
        private final int id;
        private Store.Data data;
        private Habit.Env env;
        private List<Object> items = new ArrayList<>();
        private LocalDate day = Clock.today();

        Factory(Context c, int id) { this.c = c; this.id = id; }

        @Override public void onCreate() {}
        @Override public void onDestroy() {}

        @Override public void onDataSetChanged() {
            Glass.init(c);
            Store.Data d = Store.view(c);
            Actions.applyLive(d);
            env = d.env();
            day = Clock.today();
            List<Object> out = new ArrayList<>();
            List<Habit> habits = Widgets.habits(d, day);
            if (!habits.isEmpty()) {
                String n = Tally.text(habits, day, env);
                out.add("Habits" + (n.isEmpty() ? "" : "  ·  " + n));
                out.addAll(habits);
            }
            List<Todo> tasks = Widgets.tasks(d, day);
            if (!tasks.isEmpty()) {
                out.add("Tasks  ·  " + tasks.size());
                out.addAll(tasks);
            }
            data = d;
            items = out;
        }

        @Override public int getCount() { return items.size(); }

        @Override public RemoteViews getViewAt(int i) {
            List<Object> now = items;
            if (i >= now.size() || data == null) return null;
            WidgetWords.size(c, id);
            Object o = now.get(i);
            if (o instanceof String) {
                RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_item_header);
                WidgetWords.text(v, R.id.name, (String) o);
                return v;
            }
            if (o instanceof Habit) {
                Habit h = (Habit) o;
                RemoteViews v = HabitsWidgetService.row(c, h, day, env, 32);
                v.setOnClickFillInIntent(R.id.item_root, new Intent().putExtra("kind", "habit").putExtra("item_id", h.id));
                return v;
            }
            RemoteViews v = TodoWidgetService.row(c, data, (Todo) o, day, false);
            v.setOnClickFillInIntent(R.id.check_box, TodoWidgetService.tap((Todo) o).putExtra("kind", "todo"));
            return v;
        }

        @Override public RemoteViews getLoadingView() { return null; }
        @Override public int getViewTypeCount() { return 3; }
        @Override public long getItemId(int i) {
            if (i >= items.size()) return i;
            Object o = items.get(i);
            return (o instanceof Habit ? "h" + ((Habit) o).id : o instanceof Todo ? "t" + ((Todo) o).id : "s" + o).hashCode();
        }
        @Override public boolean hasStableIds() { return true; }
    }
}
