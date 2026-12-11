package app.personal.habits;

/* loaded from: classes.dex */
public class HabitsWidgetService extends android.widget.RemoteViewsService {
    static final java.lang.String EXTRA_MODE = "mode";

    @Override // android.widget.RemoteViewsService
    public android.widget.RemoteViewsService.RemoteViewsFactory onGetViewFactory(android.content.Intent intent) {
        java.lang.String stringExtra = intent.getStringExtra(EXTRA_MODE);
        android.content.Context applicationContext = getApplicationContext();
        if (stringExtra == null) {
            stringExtra = "list";
        }
        return new app.personal.habits.HabitsWidgetService.Factory(applicationContext, stringExtra);
    }

    static java.util.List<app.personal.habits.Habit> todays(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (int i : new int[]{1, 2, 3, 0}) {
            java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                if (next.tod == i && app.personal.habits.Widgets.showInWidget(data, next, localDate)) {
                    arrayList.add(next);
                }
            }
        }
        return arrayList;
    }

    static java.lang.String extra(app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        java.lang.String str;
        if (habit.journal && !habit.complete(localDate) && !habit.excused(localDate, env)) {
            return "write";
        }
        if (habit.timerStart > 0) {
            str = "timing " + app.personal.habits.Habit.minutes(habit.value(app.personal.habits.Actions.dateOf(habit.timerStart)));
        } else if (habit.avoid) {
            str = habit.slipped(localDate) ? "slipped" : "";
        } else if (habit.sched == 2) {
            str = habit.doneInWeek(app.personal.habits.Habit.weekOf(localDate, env)) + "/" + habit.perWeek + " wk";
        } else if (habit.sched == 3) {
            str = habit.fmt(habit.weekSum(app.personal.habits.Habit.weekOf(localDate, env))) + "/" + habit.fmt(habit.goal);
        } else if (habit.kind != 0) {
            str = app.personal.habits.Habit.num(habit.value(localDate)) + "/" + habit.fmt(habit.goal);
        } else {
            str = habit.dayTarget() > 1.0d ? habit.count(localDate) + "/" + ((int) habit.dayTarget()) : "";
        }
        int streak = habit.streak(localDate, env);
        if (streak > 0 && habit.timerStart == 0) {
            str = str.isEmpty() ? streak + "d" : str + " · " + streak + "d";
        }
        return habit.excused(localDate, env) ? "skipped" : str;
    }

    static class Factory implements android.widget.RemoteViewsService.RemoteViewsFactory {
        private final android.content.Context c;
        private app.personal.habits.Habit.Env env;
        private final boolean grid;
        private final boolean mini;
        private java.util.List<app.personal.habits.Habit> items = new java.util.ArrayList();
        private java.time.LocalDate today = app.personal.habits.Clock.today();

        Factory(android.content.Context context, java.lang.String str) {
            this.c = context;
            this.grid = str.equals("grid");
            this.mini = str.equals("mini");
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onCreate() {
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onDataSetChanged() {
            app.personal.habits.Glass.init(this.c);
            app.personal.habits.Store.Data view = app.personal.habits.Store.view(this.c);
            app.personal.habits.Actions.applyLive(view);
            this.env = view.env();
            this.today = app.personal.habits.Clock.today();
            this.items = app.personal.habits.HabitsWidgetService.todays(view, this.today);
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
            if (i >= this.items.size() || this.env == null) {
                return null;
            }
            app.personal.habits.Habit habit = this.items.get(i);
            if (this.mini) {
                android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(this.c.getPackageName(), app.personal.habits.R.layout.widget_item_mini);
                app.personal.habits.Widgets.image(remoteViews, app.personal.habits.R.id.ring, app.personal.habits.Ring.bitmap(this.c, 38, app.personal.habits.Ring.Look.of(habit, this.today, this.env)));
                remoteViews.setOnClickFillInIntent(app.personal.habits.R.id.item_root, new android.content.Intent().putExtra("item_id", habit.id));
                return remoteViews;
            }
            android.widget.RemoteViews remoteViews2 = new android.widget.RemoteViews(this.c.getPackageName(), this.grid ? app.personal.habits.R.layout.widget_item_grid : app.personal.habits.R.layout.widget_item_habit);
            app.personal.habits.Widgets.image(remoteViews2, app.personal.habits.R.id.ring, app.personal.habits.Ring.bitmap(this.c, this.grid ? 40 : 32, app.personal.habits.Ring.Look.of(habit, this.today, this.env)));
            remoteViews2.setTextViewText(app.personal.habits.R.id.name, habit.name);
            if (!this.grid) {
                remoteViews2.setTextViewText(app.personal.habits.R.id.extra, app.personal.habits.HabitsWidgetService.extra(habit, this.today, this.env));
            }
            remoteViews2.setOnClickFillInIntent(app.personal.habits.R.id.item_root, new android.content.Intent().putExtra("item_id", habit.id));
            return remoteViews2;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public android.widget.RemoteViews getLoadingView() {
            return null;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public int getViewTypeCount() {
            return 1;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public long getItemId(int i) {
            return i < this.items.size() ? this.items.get(i).id.hashCode() : i;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public boolean hasStableIds() {
            return true;
        }
    }
}
