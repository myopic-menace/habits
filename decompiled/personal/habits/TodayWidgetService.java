package app.personal.habits;

/* loaded from: classes.dex */
public class TodayWidgetService extends android.widget.RemoteViewsService {
    @Override // android.widget.RemoteViewsService
    public android.widget.RemoteViewsService.RemoteViewsFactory onGetViewFactory(android.content.Intent intent) {
        return new app.personal.habits.TodayWidgetService.Factory(getApplicationContext());
    }

    static class Factory implements android.widget.RemoteViewsService.RemoteViewsFactory {
        private static final int HABIT = 1;
        private static final int HEADER = 0;
        private static final int TODO = 2;
        private final android.content.Context c;
        private app.personal.habits.Store.Data data;
        private app.personal.habits.Habit.Env env;
        private final java.util.List<java.lang.Object> items = new java.util.ArrayList();
        private java.time.LocalDate today = app.personal.habits.Clock.today();

        Factory(android.content.Context context) {
            this.c = context;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onCreate() {
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onDataSetChanged() {
            int i;
            app.personal.habits.Glass.init(this.c);
            this.data = app.personal.habits.Store.view(this.c);
            app.personal.habits.Actions.applyLive(this.data);
            this.env = this.data.env();
            this.today = app.personal.habits.Clock.today();
            this.items.clear();
            java.util.List<app.personal.habits.Habit> list = app.personal.habits.HabitsWidgetService.todays(this.data, this.today);
            if (!list.isEmpty()) {
                int i2 = 0;
                java.util.Iterator<app.personal.habits.Habit> it = list.iterator();
                while (true) {
                    i = i2;
                    if (!it.hasNext()) {
                        break;
                    } else {
                        i2 = it.next().complete(this.today) ? i + 1 : i;
                    }
                }
                this.items.add("Habits  ·  " + i + "/" + list.size());
                this.items.addAll(list);
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            boolean contains = this.data.lowDays.contains(this.today);
            java.util.Iterator<app.personal.habits.Todo> it2 = this.data.todos.iterator();
            while (it2.hasNext()) {
                app.personal.habits.Todo next = it2.next();
                if (!this.data.listOf(next).checklist() && next.isDue(this.today) && (!contains || next.flagged)) {
                    arrayList.add(next);
                }
            }
            java.util.Collections.sort(arrayList, app.personal.habits.TodoPage.ORDER);
            if (!arrayList.isEmpty()) {
                this.items.add("Tasks  ·  " + arrayList.size());
                this.items.addAll(arrayList);
            }
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onDestroy() {
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public int getCount() {
            return this.items.size();
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public android.widget.RemoteViews getViewAt(int i) {
            if (i >= this.items.size() || this.data == null) {
                return null;
            }
            java.lang.Object obj = this.items.get(i);
            if (obj instanceof java.lang.String) {
                android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(this.c.getPackageName(), app.personal.habits.R.layout.widget_item_header);
                remoteViews.setTextViewText(app.personal.habits.R.id.name, (java.lang.String) obj);
                return remoteViews;
            }
            if (obj instanceof app.personal.habits.Habit) {
                app.personal.habits.Habit habit = (app.personal.habits.Habit) obj;
                android.widget.RemoteViews remoteViews2 = new android.widget.RemoteViews(this.c.getPackageName(), app.personal.habits.R.layout.widget_item_habit);
                app.personal.habits.Widgets.image(remoteViews2, app.personal.habits.R.id.ring, app.personal.habits.Ring.bitmap(this.c, 30, app.personal.habits.Ring.Look.of(habit, this.today, this.env)));
                remoteViews2.setTextViewText(app.personal.habits.R.id.name, habit.name);
                remoteViews2.setTextViewText(app.personal.habits.R.id.extra, app.personal.habits.HabitsWidgetService.extra(habit, this.today, this.env));
                remoteViews2.setOnClickFillInIntent(app.personal.habits.R.id.item_root, new android.content.Intent().putExtra("kind", "habit").putExtra("item_id", habit.id));
                return remoteViews2;
            }
            app.personal.habits.Todo todo = (app.personal.habits.Todo) obj;
            android.widget.RemoteViews row = app.personal.habits.TodoWidgetService.row(this.c, this.data, todo, this.today, false);
            row.setOnClickFillInIntent(app.personal.habits.R.id.check_box, new android.content.Intent().putExtra("kind", "todo").putExtra("item_id", todo.id));
            return row;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public android.widget.RemoteViews getLoadingView() {
            return null;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public int getViewTypeCount() {
            return 3;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public long getItemId(int i) {
            if (i >= this.items.size()) {
                return i;
            }
            java.lang.Object obj = this.items.get(i);
            return obj instanceof app.personal.habits.Habit ? ("h" + ((app.personal.habits.Habit) obj).id).hashCode() : obj instanceof app.personal.habits.Todo ? ("t" + ((app.personal.habits.Todo) obj).id).hashCode() : ("s" + obj).hashCode();
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public boolean hasStableIds() {
            return true;
        }
    }
}
