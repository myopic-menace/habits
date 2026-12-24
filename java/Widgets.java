package app.personal.habits;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Build;
import android.util.ArrayMap;
import android.util.SizeF;
import android.view.View;
import android.widget.RemoteViews;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * Builds the Today, Habits, Habits grid and To-do widgets. Each has three layouts and Android picks by size: a ring
 * alone, one line, and the full list. The words are sized for the copy being built (WidgetWords.size).
 */
final class Widgets {
    static final String ACTION_DONE_TODO = "app.personal.habits.W_DONE_TODO";
    static final String ACTION_TAP_HABIT = "app.personal.habits.W_TAP_HABIT";
    static final String ACTION_TODAY = "app.personal.habits.W_TODAY";
    static final String EXTRA_ID = "item_id";
    static final String EXTRA_KIND = "kind";
    static final String MODE_FULL = "full";
    static final String MODE_MINI = "mini";
    private static final int OPEN = Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP;
    private static final int FIXED = PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE;
    private static final int FILLED_IN = PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 31 ? PendingIntent.FLAG_MUTABLE : 0);

    private Widgets() {}

    static void refreshAll(Context context) {
        Context c = context.getApplicationContext();
        Glass.init(c);
        AppWidgetManager m = AppWidgetManager.getInstance(c);
        refresh(c, m, HabitsWidgetProvider.class);
        refresh(c, m, HabitsGridWidgetProvider.class);
        refresh(c, m, TodoWidgetProvider.class);
        refresh(c, m, TodayWidgetProvider.class);
        int[] ids = m.getAppWidgetIds(new ComponentName(c, JournalWidgetProvider.class));
        if (ids != null) for (int id : ids) m.updateAppWidget(id, JournalWidgetProvider.build(c, id));
    }

    private static void refresh(Context c, AppWidgetManager m, Class<?> kind) {
        int[] ids = m.getAppWidgetIds(new ComponentName(c, kind));
        if (ids == null || ids.length == 0) return;
        for (int id : ids) m.updateAppWidget(id, build(c, kind, id));
        m.notifyAppWidgetViewDataChanged(ids, R.id.list);
    }

    static RemoteViews build(Context c, Class<?> kind, int id) {
        Glass.init(c);
        if (kind == TodoWidgetProvider.class) return buildTodo(c, id);
        if (kind == TodayWidgetProvider.class) return buildToday(c, id);
        return buildHabits(c, id, kind == HabitsGridWidgetProvider.class);
    }

    static boolean showInWidget(Store.Data d, Habit h, LocalDate day) {
        return h.scheduled(day) && (h.essential || !d.lowDays.contains(day));
    }

    static boolean needsApp(Store.Data d) {
        for (Habit h : d.habits) if (h.journal || (h.breath && h.kind == 2)) return true;
        return false;
    }

    static void image(RemoteViews v, int id, Bitmap b) { v.setImageViewIcon(id, Icon.createWithBitmap(b)); }

    private static RemoteViews responsive(RemoteViews tiny, RemoteViews line, RemoteViews full) {
        if (Build.VERSION.SDK_INT < 31) return full;
        ArrayMap<SizeF, RemoteViews> m = new ArrayMap<>();
        m.put(new SizeF(40, 40), tiny);
        m.put(new SizeF(110, 60), line);
        m.put(new SizeF(150, 130), full);
        return new RemoteViews(m);
    }

    private static RemoteViews layout(Context c, int layout) {
        RemoteViews v = new RemoteViews(c.getPackageName(), layout);
        Dusk.widget(v);
        return v;
    }

    private static void adapter(Context c, RemoteViews v, Class<?> service, int id, String mode) {
        Intent i = new Intent(c, service).putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id).putExtra("mode", mode);
        i.setData(Uri.parse(i.toUri(Intent.URI_INTENT_SCHEME)));
        v.setRemoteAdapter(R.id.list, i);
        v.setEmptyView(R.id.list, R.id.empty);
    }

    private static void header(RemoteViews v, String title, String count, int color) {
        WidgetWords.header(v, title, count, color, 38);
        v.setInt(R.id.add, "setColorFilter", Glass.ACCENT);
    }

    private static RemoteViews tiny(Context c, float progress, boolean done, String words, PendingIntent open) {
        RemoteViews v = layout(c, R.layout.widget_tiny);
        Ring.Look k = Ring.Look.plain(Glass.ACCENT);
        k.progress = progress;
        k.done = done;
        image(v, R.id.ring, Ring.bitmap(c, 56, k));
        WidgetWords.text(v, R.id.big, done ? "" : words);
        v.setOnClickPendingIntent(R.id.tiny_root, open);
        return v;
    }

    private static RemoteViews summary(Context c, String title, int color, float progress, boolean done, String big, String caption, PendingIntent open) {
        RemoteViews v = layout(c, R.layout.widget_summary);
        Ring.Look k = Ring.Look.plain(color);
        k.progress = progress;
        k.done = done;
        image(v, R.id.ring, Ring.bitmap(c, 44, k));
        v.setViewVisibility(R.id.ring, WidgetWords.summaryRing() ? View.VISIBLE : View.GONE);
        WidgetWords.text(v, R.id.title, title);
        WidgetWords.color(v, R.id.title, color);
        WidgetWords.text(v, R.id.big, big);
        WidgetWords.text(v, R.id.caption, caption);
        v.setViewVisibility(R.id.caption, caption.isEmpty() || !WidgetWords.summaryCaption() ? View.GONE : View.VISIBLE);
        v.setOnClickPendingIntent(R.id.summary_root, open);
        return v;
    }

    /** The habits a widget lists. */
    static List<Habit> habits(Store.Data d, LocalDate day) { return HabitsWidgetService.todays(d, day); }

    static RemoteViews buildHabits(Context c, int id, boolean grid) {
        Dusk.widgetId(c, id);
        WidgetWords.size(c, id);
        Glass.init(c);
        Store.Data d = Store.view(c);
        LocalDate day = Clock.today();
        Tally t = Tally.of(habits(d, day), day, d.env());
        Class<?> kind = grid ? HabitsGridWidgetProvider.class : HabitsWidgetProvider.class;
        PendingIntent open = open(c, 1, null, null);
        boolean app = needsApp(d);

        RemoteViews full = layout(c, grid ? R.layout.widget_grid : R.layout.widget_habits);
        header(full, "Habits", t.due == 0 ? "" : t.left() == 0 ? "all done" : t.done + "/" + t.due, Glass.ACCENT);
        adapter(c, full, HabitsWidgetService.class, id, grid ? "grid" : "list");
        full.setPendingIntentTemplate(R.id.list, template(c, kind, ACTION_TAP_HABIT, app));
        full.setOnClickPendingIntent(R.id.title, open);
        full.setOnClickPendingIntent(R.id.add, open(c, 1, "habit", null));

        RemoteViews mini = layout(c, R.layout.widget_mini);
        adapter(c, mini, HabitsWidgetService.class, id, MODE_MINI);
        mini.setPendingIntentTemplate(R.id.list, template(c, kind, ACTION_TAP_HABIT, app));

        boolean done = t.left() == 0;
        return responsive(tiny(c, t.due == 0 ? 1 : t.done / (float) t.due, done, t.done + "/" + t.due, open), mini, full);
    }

    static String listFor(Context c, int id) { return Store.prefs(c).getString("widgetList_" + id, ""); }

    static boolean showTodo(Store.Data d, Todo t, String list, LocalDate day) {
        TodoList l = d.listOf(t);
        if ("*flagged".equals(list)) return t.flagged && !t.checked && (l.checklist() || t.isDue(day));
        if (!list.isEmpty() && !list.equals(l.id)) return false;
        if (l.checklist()) return !t.checked && !list.isEmpty();
        return t.isDue(day);
    }

    static String validList(Store.Data d, String list) {
        if ("*flagged".equals(list)) return list;
        return list.isEmpty() || d.list(list) == null ? "" : list;
    }

    static List<Todo> todoItems(Store.Data d, String list, LocalDate day) {
        TodoList l = list.isEmpty() || "*flagged".equals(list) ? null : d.list(list);
        ArrayList<Todo> out = new ArrayList<>();
        for (Todo t : d.todos) if (showTodo(d, t, list, day)) out.add(t);
        Collections.sort(out, l == null || !l.manual() ? TodoPage.ORDER : TodoPage.MANUAL);
        return out;
    }

    static RemoteViews buildTodo(Context c, int id) {
        Dusk.widgetId(c, id);
        WidgetWords.size(c, id);
        Glass.init(c);
        Store.Data d = Store.view(c);
        String which = validList(d, listFor(c, id));
        boolean flagged = "*flagged".equals(which);
        TodoList l = which.isEmpty() || flagged ? null : d.list(which);
        List<Todo> items = todoItems(d, which, Clock.today());
        int n = items.size();
        String title = flagged ? "Flagged" : l == null ? "To-do" : l.name;
        int color = flagged ? -3943169 : l == null ? Glass.ACCENT : U.lighten(l.color);
        String key = flagged ? "*flagged" : l == null ? null : l.id;
        boolean checklist = l != null && l.checklist();
        PendingIntent open = open(c, 2, key == null ? null : "show", key);

        RemoteViews full = layout(c, R.layout.widget_todo);
        header(full, title, n == 0 ? "" : checklist ? String.valueOf(n) : n + " due", color);
        adapter(c, full, TodoWidgetService.class, id, MODE_FULL);
        full.setPendingIntentTemplate(R.id.list, template(c, TodoWidgetProvider.class, ACTION_DONE_TODO));
        full.setOnClickPendingIntent(R.id.title, open);
        full.setOnClickPendingIntent(R.id.add, open(c, 2, "todo", flagged ? null : key));

        StringBuilder names = new StringBuilder();
        for (int i = 0; i < Math.min(3, n); i++) names.append(i > 0 ? ", " : "").append(items.get(i).title);
        String big = n == 0 ? "All caught up" : n + (checklist ? n == 1 ? " item" : " items" : " due");
        return responsive(tiny(c, n == 0 ? 1 : 0, n == 0, String.valueOf(n), open),
                summary(c, title, color, n == 0 ? 1 : 0, n == 0, big, names.toString(), open), full);
    }

    /** What's due today outside of checklists; on a low day, only what is flagged. */
    static List<Todo> tasks(Store.Data d, LocalDate day) {
        boolean low = d.lowDays.contains(day);
        ArrayList<Todo> out = new ArrayList<>();
        for (Todo t : d.todos) if (!d.listOf(t).checklist() && t.isDue(day) && (!low || t.flagged)) out.add(t);
        Collections.sort(out, TodoPage.ORDER);
        return out;
    }

    static RemoteViews buildToday(Context c, int id) {
        Dusk.widgetId(c, id);
        WidgetWords.size(c, id);
        Glass.init(c);
        Store.Data d = Store.view(c);
        LocalDate day = Clock.today();
        Tally t = Tally.of(habits(d, day), day, d.env());
        int tasks = tasks(d, day).size(), left = t.left() + tasks;
        PendingIntent open = open(c, 0, null, null);

        RemoteViews full = layout(c, R.layout.widget_today);
        header(full, "Today", left == 0 ? "" : left + " left", Glass.ACCENT);
        adapter(c, full, TodayWidgetService.class, id, MODE_FULL);
        full.setPendingIntentTemplate(R.id.list, template(c, TodayWidgetProvider.class, ACTION_TODAY, needsApp(d)));
        full.setOnClickPendingIntent(R.id.title, open);
        full.setOnClickPendingIntent(R.id.add, open(c, 0, "quick", null));

        float progress = t.due == 0 ? tasks == 0 ? 1 : 0 : t.done / (float) t.due;
        String caption = (t.due > 0 ? t.done + "/" + t.due + " habits" : "") + (t.due > 0 && tasks > 0 ? " · " : "")
                + (tasks > 0 ? tasks + (tasks == 1 ? " task" : " tasks") : "");
        return responsive(tiny(c, progress, left == 0, String.valueOf(left), open),
                summary(c, "Today", Glass.ACCENT, progress, left == 0, left == 0 ? "All done" : left + " left", caption, open), full);
    }

    private static PendingIntent template(Context c, Class<?> kind, String action, boolean app) {
        if (!app) return template(c, kind, action);
        return PendingIntent.getActivity(c, ("tap" + action).hashCode(), new Intent(c, TapActivity.class).setAction(action).addFlags(268500992), FILLED_IN);
    }

    private static PendingIntent template(Context c, Class<?> kind, String action) {
        return PendingIntent.getBroadcast(c, action.hashCode(), new Intent(c, kind).setAction(action), FILLED_IN);
    }

    private static PendingIntent open(Context c, int tab, String what, String list) {
        Intent i = new Intent(c, MainActivity.class).putExtra("tab", tab).addFlags(OPEN);
        if ("quick".equals(what)) i.putExtra("quick", true);
        else if ("habit".equals(what) || "todo".equals(what)) i.putExtra("add", what);
        if (list != null) i.putExtra("list", list);
        return PendingIntent.getActivity(c, ("open" + tab + what + list).hashCode(), i, FIXED);
    }
}
