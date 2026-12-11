package app.personal.habits;

/* loaded from: classes.dex */
public class TodoWidgetService extends android.widget.RemoteViewsService {
    @Override // android.widget.RemoteViewsService
    public android.widget.RemoteViewsService.RemoteViewsFactory onGetViewFactory(android.content.Intent intent) {
        return new app.personal.habits.TodoWidgetService.Factory(getApplicationContext(), intent.getIntExtra("appWidgetId", 0));
    }

    static android.widget.RemoteViews row(android.content.Context context, app.personal.habits.Store.Data data, app.personal.habits.Todo todo, java.time.LocalDate localDate, boolean z) {
        app.personal.habits.TodoList listOf = data.listOf(todo);
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_item_todo);
        if (todo.flagged) {
            android.text.SpannableString spannableString = new android.text.SpannableString("⚑ " + todo.title);
            spannableString.setSpan(new android.text.style.ForegroundColorSpan(app.personal.habits.Pal.PERI), 0, 1, 0);
            remoteViews.setTextViewText(app.personal.habits.R.id.name, spannableString);
        } else {
            remoteViews.setTextViewText(app.personal.habits.R.id.name, todo.title);
        }
        remoteViews.setInt(app.personal.habits.R.id.box, "setColorFilter", listOf.checklist() ? app.personal.habits.U.lighten(listOf.color) : app.personal.habits.Glass.ACCENT);
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        if (todo.overdue(localDate)) {
            sb.append("Overdue · ").append(app.personal.habits.U.date(todo.due, localDate));
        }
        if (todo.time >= 0 && !listOf.checklist()) {
            if (sb.length() > 0) {
                sb.append(" · ");
            }
            sb.append(app.personal.habits.U.time(context, todo.time));
        }
        if (!todo.subtasks.isEmpty()) {
            if (sb.length() > 0) {
                sb.append(" · ");
            }
            sb.append(todo.subsDone()).append('/').append(todo.subtasks.size()).append(" steps");
        }
        if (z) {
            if (sb.length() > 0) {
                sb.append(" · ");
            }
            sb.append(listOf.name);
        }
        remoteViews.setTextViewText(app.personal.habits.R.id.sub, sb.toString());
        remoteViews.setViewVisibility(app.personal.habits.R.id.sub, sb.length() > 0 ? 0 : 8);
        return remoteViews;
    }

    static class Factory implements android.widget.RemoteViewsService.RemoteViewsFactory {
        private final android.content.Context c;
        private app.personal.habits.Store.Data data;
        private boolean showList;
        private final int widgetId;
        private java.util.List<app.personal.habits.Todo> items = new java.util.ArrayList();
        private java.time.LocalDate today = app.personal.habits.Clock.today();

        Factory(android.content.Context context, int i) {
            this.c = context;
            this.widgetId = i;
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onCreate() {
        }

        @Override // android.widget.RemoteViewsService.RemoteViewsFactory
        public void onDataSetChanged() {
            app.personal.habits.Glass.init(this.c);
            this.data = app.personal.habits.Store.view(this.c);
            this.today = app.personal.habits.Clock.today();
            java.lang.String validList = app.personal.habits.Widgets.validList(this.data, app.personal.habits.Widgets.listFor(this.c, this.widgetId));
            this.items = app.personal.habits.Widgets.todoItems(this.data, validList, this.today);
            this.showList = (validList.isEmpty() || "*flagged".equals(validList)) && this.data.lists.size() > 1;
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
            app.personal.habits.Todo todo = this.items.get(i);
            android.widget.RemoteViews row = app.personal.habits.TodoWidgetService.row(this.c, this.data, todo, this.today, this.showList);
            row.setOnClickFillInIntent(app.personal.habits.R.id.check_box, new android.content.Intent().putExtra("item_id", todo.id));
            return row;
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
