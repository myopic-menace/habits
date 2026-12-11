package app.personal.habits;

/* loaded from: classes.dex */
public class HabitsWidgetProvider extends android.appwidget.AppWidgetProvider {
    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(android.content.Context context, android.appwidget.AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            appWidgetManager.updateAppWidget(i, app.personal.habits.Widgets.build(context, getClass(), i));
        }
        appWidgetManager.notifyAppWidgetViewDataChanged(iArr, app.personal.habits.R.id.list);
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(android.content.Context context, android.content.Intent intent) {
        java.lang.String stringExtra;
        super.onReceive(context, intent);
        if ("app.personal.habits.W_TAP_HABIT".equals(intent.getAction()) && (stringExtra = intent.getStringExtra("item_id")) != null && app.personal.habits.Actions.tapHabit(context, stringExtra, app.personal.habits.Clock.today())) {
            app.personal.habits.Actions.changed(context);
            app.personal.habits.Store.flush();
        }
    }
}
