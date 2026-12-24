package app.personal.habits;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.view.View;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/** The rows of the To-do widget. */
public class TodoWidgetService extends RemoteViewsService {
    @Override public RemoteViewsFactory onGetViewFactory(Intent intent) {
        return new Factory(getApplicationContext(), intent.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, 0));
    }

    /** One task as a row, used by the Today widget too. */
    static RemoteViews row(Context c, Store.Data d, Todo t, LocalDate day, boolean showList) {
        TodoList l = d.listOf(t);
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget_item_todo);
        CharSequence name = t.title;
        if (t.flagged) {
            SpannableString s = new SpannableString("⚑ " + t.title);
            s.setSpan(new ForegroundColorSpan(-3943169), 0, 1, 0);
            name = s;
        }
        WidgetWords.text(v, R.id.name, name);
        v.setInt(R.id.box, "setColorFilter", l.checklist() ? U.lighten(l.color) : Glass.ACCENT);
        ArrayList<String> parts = new ArrayList<>();
        if (!l.checklist() && t.overdue(day)) parts.add("Overdue · " + U.date(t.due, day));
        if (!l.checklist() && t.time >= 0) parts.add(U.time(c, t.time));
        if (!t.subtasks.isEmpty()) parts.add(t.subsDone() + "/" + t.subtasks.size() + (t.subtasks.size() == 1 ? " step" : " steps"));
        if (showList) parts.add(l.name);
        String sub = android.text.TextUtils.join(" · ", parts);
        WidgetWords.text(v, R.id.sub, sub);
        v.setViewVisibility(R.id.sub, sub.isEmpty() ? View.GONE : View.VISIBLE);
        return v;
    }

    /** What a tap on a row's box sends: the due date says which occurrence was on screen (see Care.done). */
    static Intent tap(Todo t) { return new Intent().putExtra("item_id", t.id).putExtra("seen", Care.seen(t)); }

    static class Factory implements RemoteViewsService.RemoteViewsFactory {
        private final Context c;
        private final int id;
        private Store.Data data;
        private boolean showList;
        private List<Todo> items = new ArrayList<>();
        private LocalDate day = Clock.today();

        Factory(Context c, int id) { this.c = c; this.id = id; }

        @Override public void onCreate() {}
        @Override public void onDestroy() {}

        @Override public void onDataSetChanged() {
            Glass.init(c);
            data = Store.view(c);
            day = Clock.today();
            String which = Widgets.validList(data, Widgets.listFor(c, id));
            items = Widgets.todoItems(data, which, day);
            showList = (which.isEmpty() || "*flagged".equals(which)) && data.lists.size() > 1;
        }

        @Override public int getCount() { return items.size(); }

        @Override public RemoteViews getViewAt(int i) {
            List<Todo> now = items;
            if (i >= now.size() || data == null) return null;
            WidgetWords.size(c, id);
            RemoteViews v = row(c, data, now.get(i), day, showList);
            v.setOnClickFillInIntent(R.id.check_box, tap(now.get(i)));
            return v;
        }

        @Override public RemoteViews getLoadingView() { return null; }
        @Override public int getViewTypeCount() { return 1; }
        @Override public long getItemId(int i) { return i < items.size() ? items.get(i).id.hashCode() : i; }
        @Override public boolean hasStableIds() { return true; }
    }
}
