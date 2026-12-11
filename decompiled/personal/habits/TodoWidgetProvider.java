package app.personal.habits;

/* loaded from: classes.dex */
public class TodoWidgetProvider extends android.appwidget.AppWidgetProvider {
    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(android.content.Context context, android.appwidget.AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            appWidgetManager.updateAppWidget(i, app.personal.habits.Widgets.buildTodo(context, i));
        }
        appWidgetManager.notifyAppWidgetViewDataChanged(iArr, app.personal.habits.R.id.list);
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onDeleted(android.content.Context context, int[] iArr) {
        android.content.SharedPreferences.Editor edit = app.personal.habits.Store.prefs(context).edit();
        for (int i : iArr) {
            edit.remove("widgetList_" + i);
        }
        edit.apply();
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(android.content.Context context, android.content.Intent intent) {
        java.lang.String stringExtra;
        super.onReceive(context, intent);
        if ("app.personal.habits.W_DONE_TODO".equals(intent.getAction()) && (stringExtra = intent.getStringExtra("item_id")) != null) {
            app.personal.habits.Actions.completeTodo(context, stringExtra, app.personal.habits.Clock.today());
            app.personal.habits.Actions.changed(context);
            app.personal.habits.Store.flush();
        }
    }
}
