package app.personal.habits;

/* loaded from: classes.dex */
final class Widgets {
    static final java.lang.String ACTION_DONE_TODO = "app.personal.habits.W_DONE_TODO";
    static final java.lang.String ACTION_TAP_HABIT = "app.personal.habits.W_TAP_HABIT";
    static final java.lang.String ACTION_TODAY = "app.personal.habits.W_TODAY";
    static final java.lang.String EXTRA_ID = "item_id";
    static final java.lang.String EXTRA_KIND = "kind";
    static final java.lang.String MODE_FULL = "full";
    static final java.lang.String MODE_MINI = "mini";

    private Widgets() {
    }

    static void refreshAll(android.content.Context context) {
        android.content.Context applicationContext = context.getApplicationContext();
        app.personal.habits.Glass.init(applicationContext);
        android.appwidget.AppWidgetManager appWidgetManager = android.appwidget.AppWidgetManager.getInstance(applicationContext);
        refresh(applicationContext, appWidgetManager, app.personal.habits.HabitsWidgetProvider.class);
        refresh(applicationContext, appWidgetManager, app.personal.habits.HabitsGridWidgetProvider.class);
        refresh(applicationContext, appWidgetManager, app.personal.habits.TodoWidgetProvider.class);
        refresh(applicationContext, appWidgetManager, app.personal.habits.TodayWidgetProvider.class);
        int[] appWidgetIds = appWidgetManager.getAppWidgetIds(new android.content.ComponentName(applicationContext, (java.lang.Class<?>) app.personal.habits.JournalWidgetProvider.class));
        if (appWidgetIds != null) {
            for (int i : appWidgetIds) {
                appWidgetManager.updateAppWidget(i, app.personal.habits.JournalWidgetProvider.build(applicationContext));
            }
        }
    }

    private static void refresh(android.content.Context context, android.appwidget.AppWidgetManager appWidgetManager, java.lang.Class<?> cls) {
        int[] appWidgetIds = appWidgetManager.getAppWidgetIds(new android.content.ComponentName(context, cls));
        if (appWidgetIds != null && appWidgetIds.length != 0) {
            for (int i : appWidgetIds) {
                appWidgetManager.updateAppWidget(i, build(context, cls, i));
            }
            appWidgetManager.notifyAppWidgetViewDataChanged(appWidgetIds, app.personal.habits.R.id.list);
        }
    }

    static android.widget.RemoteViews build(android.content.Context context, java.lang.Class<?> cls, int i) {
        app.personal.habits.Glass.init(context);
        if (cls == app.personal.habits.TodoWidgetProvider.class) {
            return buildTodo(context, i);
        }
        if (cls == app.personal.habits.TodayWidgetProvider.class) {
            return buildToday(context, i);
        }
        return buildHabits(context, i, cls == app.personal.habits.HabitsGridWidgetProvider.class);
    }

    static boolean showInWidget(app.personal.habits.Store.Data data, app.personal.habits.Habit habit, java.time.LocalDate localDate) {
        return showInWidget(habit, localDate) && (habit.essential || !data.lowDays.contains(localDate));
    }

    static boolean needsApp(app.personal.habits.Store.Data data) {
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (next.journal || (next.breath && next.kind == 2)) {
                return true;
            }
        }
        return false;
    }

    static boolean showInWidget(app.personal.habits.Habit habit, java.time.LocalDate localDate) {
        return habit.scheduled(localDate);
    }

    static void image(android.widget.RemoteViews remoteViews, int i, android.graphics.Bitmap bitmap) {
        remoteViews.setImageViewIcon(i, android.graphics.drawable.Icon.createWithBitmap(bitmap));
    }

    private static android.widget.RemoteViews responsive(android.widget.RemoteViews remoteViews, android.widget.RemoteViews remoteViews2, android.widget.RemoteViews remoteViews3) {
        if (android.os.Build.VERSION.SDK_INT >= 31) {
            android.util.ArrayMap arrayMap = new android.util.ArrayMap();
            arrayMap.put(new android.util.SizeF(40.0f, 40.0f), remoteViews);
            arrayMap.put(new android.util.SizeF(110.0f, 60.0f), remoteViews2);
            arrayMap.put(new android.util.SizeF(150.0f, 130.0f), remoteViews3);
            return new android.widget.RemoteViews(arrayMap);
        }
        return remoteViews3;
    }

    private static void adapter(android.content.Context context, android.widget.RemoteViews remoteViews, java.lang.Class<?> cls, int i, java.lang.String str) {
        android.content.Intent putExtra = new android.content.Intent(context, cls).putExtra("appWidgetId", i).putExtra("mode", str);
        putExtra.setData(android.net.Uri.parse(putExtra.toUri(1)));
        remoteViews.setRemoteAdapter(app.personal.habits.R.id.list, putExtra);
        remoteViews.setEmptyView(app.personal.habits.R.id.list, app.personal.habits.R.id.empty);
    }

    private static void tintHeader(android.widget.RemoteViews remoteViews, java.lang.String str, java.lang.String str2, int i) {
        remoteViews.setTextViewText(app.personal.habits.R.id.title, str);
        remoteViews.setTextColor(app.personal.habits.R.id.title, i);
        remoteViews.setTextViewText(app.personal.habits.R.id.count, str2);
        remoteViews.setInt(app.personal.habits.R.id.hicon, "setColorFilter", i);
        remoteViews.setInt(app.personal.habits.R.id.add, "setColorFilter", app.personal.habits.Glass.ACCENT);
    }

    private static android.widget.RemoteViews tiny(android.content.Context context, float f, boolean z, java.lang.String str, android.app.PendingIntent pendingIntent) {
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_tiny);
        app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(app.personal.habits.Glass.ACCENT);
        plain.progress = f;
        plain.done = z;
        image(remoteViews, app.personal.habits.R.id.ring, app.personal.habits.Ring.bitmap(context, 56, plain));
        if (z) {
            str = "";
        }
        remoteViews.setTextViewText(app.personal.habits.R.id.big, str);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.tiny_root, pendingIntent);
        return remoteViews;
    }

    private static android.widget.RemoteViews summary(android.content.Context context, java.lang.String str, int i, float f, boolean z, java.lang.String str2, java.lang.String str3, android.app.PendingIntent pendingIntent) {
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_summary);
        app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(i);
        plain.progress = f;
        plain.done = z;
        image(remoteViews, app.personal.habits.R.id.ring, app.personal.habits.Ring.bitmap(context, 44, plain));
        remoteViews.setTextViewText(app.personal.habits.R.id.title, str);
        remoteViews.setTextColor(app.personal.habits.R.id.title, i);
        remoteViews.setTextViewText(app.personal.habits.R.id.big, str2);
        remoteViews.setTextViewText(app.personal.habits.R.id.caption, str3);
        remoteViews.setViewVisibility(app.personal.habits.R.id.caption, (str3 == null || str3.isEmpty()) ? 8 : 0);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.summary_root, pendingIntent);
        return remoteViews;
    }

    static android.widget.RemoteViews buildHabits(android.content.Context context, int i, boolean z) {
        java.lang.String str;
        boolean z2 = false;
        app.personal.habits.Glass.init(context);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        java.util.Iterator<app.personal.habits.Habit> it = view.habits.iterator();
        int i2 = 0;
        int i3 = 0;
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (showInWidget(view, next, localDate)) {
                i3++;
                i2 = next.complete(localDate) ? i2 + 1 : i2;
            }
        }
        java.lang.Class cls = z ? app.personal.habits.HabitsGridWidgetProvider.class : app.personal.habits.HabitsWidgetProvider.class;
        android.app.PendingIntent open = open(context, 1, null, null);
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), z ? app.personal.habits.R.layout.widget_grid : app.personal.habits.R.layout.widget_habits);
        if (i3 == 0) {
            str = "";
        } else {
            str = i2 == i3 ? "all done" : i2 + "/" + i3;
        }
        tintHeader(remoteViews, "Habits", str, app.personal.habits.Glass.ACCENT);
        adapter(context, remoteViews, app.personal.habits.HabitsWidgetService.class, i, z ? "grid" : "list");
        boolean needsApp = needsApp(view);
        remoteViews.setPendingIntentTemplate(app.personal.habits.R.id.list, template(context, cls, ACTION_TAP_HABIT, needsApp));
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.title, open);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.add, open(context, 1, "habit", null));
        android.widget.RemoteViews remoteViews2 = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_mini);
        adapter(context, remoteViews2, app.personal.habits.HabitsWidgetService.class, i, MODE_MINI);
        remoteViews2.setPendingIntentTemplate(app.personal.habits.R.id.list, template(context, cls, ACTION_TAP_HABIT, needsApp));
        float f = i3 == 0 ? 0.0f : i2 / i3;
        if (i3 > 0 && i2 == i3) {
            z2 = true;
        }
        return responsive(tiny(context, f, z2, i2 + "/" + i3, open), remoteViews2, remoteViews);
    }

    static java.lang.String listFor(android.content.Context context, int i) {
        return app.personal.habits.Store.prefs(context).getString("widgetList_" + i, "");
    }

    static boolean showTodo(app.personal.habits.Store.Data data, app.personal.habits.Todo todo, java.lang.String str, java.time.LocalDate localDate) {
        app.personal.habits.TodoList listOf = data.listOf(todo);
        if ("*flagged".equals(str)) {
            return todo.flagged && !todo.checked && (listOf.checklist() || todo.isDue(localDate));
        }
        if (!str.isEmpty() && !str.equals(listOf.id)) {
            return false;
        }
        if (listOf.checklist()) {
            return (todo.checked || str.isEmpty()) ? false : true;
        }
        return todo.isDue(localDate);
    }

    static java.lang.String validList(app.personal.habits.Store.Data data, java.lang.String str) {
        if ("*flagged".equals(str)) {
            return str;
        }
        return (str.isEmpty() || data.list(str) == null) ? "" : str;
    }

    static java.util.List<app.personal.habits.Todo> todoItems(app.personal.habits.Store.Data data, java.lang.String str, java.time.LocalDate localDate) {
        app.personal.habits.TodoList list = (str.isEmpty() || "*flagged".equals(str)) ? null : data.list(str);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (showTodo(data, next, str, localDate)) {
                arrayList.add(next);
            }
        }
        java.util.Collections.sort(arrayList, (list == null || !list.manual()) ? app.personal.habits.TodoPage.ORDER : app.personal.habits.TodoPage.MANUAL);
        return arrayList;
    }

    static android.widget.RemoteViews buildTodo(android.content.Context context, int i) {
        java.lang.String str;
        int lighten;
        java.lang.String str2;
        java.lang.String str3;
        java.lang.String str4;
        java.lang.String sb;
        app.personal.habits.Glass.init(context);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        java.lang.String validList = validList(view, listFor(context, i));
        boolean equals = "*flagged".equals(validList);
        app.personal.habits.TodoList list = (validList.isEmpty() || equals) ? null : view.list(validList);
        java.util.List<app.personal.habits.Todo> list2 = todoItems(view, validList, app.personal.habits.Clock.today());
        int size = list2.size();
        if (equals) {
            str = "Flagged";
        } else {
            str = list == null ? "To-do" : list.name;
        }
        if (equals) {
            lighten = app.personal.habits.Pal.PERI;
        } else {
            lighten = list == null ? app.personal.habits.Glass.ACCENT : app.personal.habits.U.lighten(list.color);
        }
        if (list == null) {
            str2 = equals ? "*flagged" : null;
        } else {
            str2 = list.id;
        }
        android.app.PendingIntent open = open(context, 2, str2 == null ? null : "show", str2);
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_todo);
        if (size == 0) {
            str3 = "";
        } else {
            str3 = (list == null || !list.checklist()) ? size + " due" : java.lang.String.valueOf(size);
        }
        tintHeader(remoteViews, str, str3, lighten);
        adapter(context, remoteViews, app.personal.habits.TodoWidgetService.class, i, MODE_FULL);
        remoteViews.setPendingIntentTemplate(app.personal.habits.R.id.list, template(context, app.personal.habits.TodoWidgetProvider.class, ACTION_DONE_TODO));
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.title, open);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.add, open(context, 2, "todo", equals ? null : str2));
        java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= java.lang.Math.min(3, list2.size())) {
                break;
            }
            if (i3 > 0) {
                sb2.append(", ");
            }
            sb2.append(list2.get(i3).title);
            i2 = i3 + 1;
        }
        if (size == 0) {
            sb = "All caught up";
        } else {
            java.lang.StringBuilder append = new java.lang.StringBuilder().append(size);
            if (list != null && list.checklist()) {
                str4 = size == 1 ? " item" : " items";
            } else {
                str4 = " due";
            }
            sb = append.append(str4).toString();
        }
        return responsive(tiny(context, 0.0f, size == 0, java.lang.String.valueOf(size), open), summary(context, str, lighten, size == 0 ? 1.0f : 0.0f, size == 0, sb, sb2.toString(), open), remoteViews);
    }

    static android.widget.RemoteViews buildToday(android.content.Context context, int i) {
        float f;
        java.lang.String str;
        app.personal.habits.Glass.init(context);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        java.util.Iterator<app.personal.habits.Habit> it = view.habits.iterator();
        int i2 = 0;
        int i3 = 0;
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (showInWidget(view, next, localDate)) {
                i3++;
                i2 = next.complete(localDate) ? i2 + 1 : i2;
            }
        }
        boolean contains = view.lowDays.contains(localDate);
        java.util.Iterator<app.personal.habits.Todo> it2 = view.todos.iterator();
        int i4 = 0;
        while (it2.hasNext()) {
            app.personal.habits.Todo next2 = it2.next();
            if (!view.listOf(next2).checklist() && next2.isDue(localDate) && (!contains || next2.flagged)) {
                i4++;
            }
            i4 = i4;
        }
        int i5 = (i3 - i2) + i4;
        android.app.PendingIntent open = open(context, 0, null, null);
        android.widget.RemoteViews remoteViews = new android.widget.RemoteViews(context.getPackageName(), app.personal.habits.R.layout.widget_today);
        tintHeader(remoteViews, "Today", i5 == 0 ? "" : i5 + " left", app.personal.habits.Glass.ACCENT);
        adapter(context, remoteViews, app.personal.habits.TodayWidgetService.class, i, MODE_FULL);
        remoteViews.setPendingIntentTemplate(app.personal.habits.R.id.list, template(context, app.personal.habits.TodayWidgetProvider.class, ACTION_TODAY, needsApp(view)));
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.title, open);
        remoteViews.setOnClickPendingIntent(app.personal.habits.R.id.add, open(context, 0, "quick", null));
        if (i3 == 0) {
            f = i4 == 0 ? 1 : 0;
        } else {
            f = i2 / i3;
        }
        java.lang.StringBuilder append = new java.lang.StringBuilder().append(i3 > 0 ? i2 + "/" + i3 + " habits" : "").append((i3 <= 0 || i4 <= 0) ? "" : " · ");
        if (i4 > 0) {
            str = i4 + (i4 == 1 ? " task" : " tasks");
        } else {
            str = "";
        }
        return responsive(tiny(context, f, i5 == 0, java.lang.String.valueOf(i5), open), summary(context, "Today", app.personal.habits.Glass.ACCENT, f, i5 == 0, i5 == 0 ? "All done" : i5 + " left", append.append(str).toString(), open), remoteViews);
    }

    private static android.app.PendingIntent template(android.content.Context context, java.lang.Class<?> cls, java.lang.String str, boolean z) {
        if (!z) {
            return template(context, cls, str);
        }
        return android.app.PendingIntent.getActivity(context, ("tap" + str).hashCode(), new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.TapActivity.class).setAction(str).addFlags(268500992), 167772160);
    }

    private static android.app.PendingIntent template(android.content.Context context, java.lang.Class<?> cls, java.lang.String str) {
        return android.app.PendingIntent.getBroadcast(context, str.hashCode(), new android.content.Intent(context, cls).setAction(str), 167772160);
    }

    private static android.app.PendingIntent open(android.content.Context context, int i, java.lang.String str, java.lang.String str2) {
        android.content.Intent addFlags = new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra("tab", i).addFlags(335544320);
        if ("quick".equals(str)) {
            addFlags.putExtra("quick", true);
        } else if ("habit".equals(str) || "todo".equals(str)) {
            addFlags.putExtra("add", str);
        }
        if (str2 != null) {
            addFlags.putExtra("list", str2);
        }
        return android.app.PendingIntent.getActivity(context, ("open" + i + str + str2).hashCode(), addFlags, 201326592);
    }
}
