package app.personal.habits;

/* loaded from: classes.dex */
public class TodayWidgetProvider extends android.appwidget.AppWidgetProvider {
    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(android.content.Context context, android.appwidget.AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            appWidgetManager.updateAppWidget(i, app.personal.habits.Widgets.buildToday(context, i));
        }
        appWidgetManager.notifyAppWidgetViewDataChanged(iArr, app.personal.habits.R.id.list);
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(android.content.Context context, android.content.Intent intent) {
        boolean z;
        super.onReceive(context, intent);
        if ("app.personal.habits.W_TODAY".equals(intent.getAction())) {
            java.lang.String stringExtra = intent.getStringExtra("item_id");
            java.lang.String stringExtra2 = intent.getStringExtra("kind");
            if (stringExtra != null && stringExtra2 != null) {
                if (stringExtra2.equals("habit")) {
                    z = app.personal.habits.Actions.tapHabit(context, stringExtra, app.personal.habits.Clock.today());
                } else {
                    app.personal.habits.Actions.completeTodo(context, stringExtra, app.personal.habits.Clock.today());
                    z = true;
                }
                if (z) {
                    app.personal.habits.Actions.changed(context);
                    app.personal.habits.Store.flush();
                }
            }
        }
    }
}
