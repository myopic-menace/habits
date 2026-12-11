package app.personal.habits;

/* loaded from: classes.dex */
public class TapActivity extends android.app.Activity {
    @Override // android.app.Activity
    protected void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        try {
            handle(getIntent());
        } finally {
            finish();
            overridePendingTransition(0, 0);
        }
    }

    private void handle(android.content.Intent intent) {
        java.lang.String stringExtra;
        if (intent != null && (stringExtra = intent.getStringExtra("item_id")) != null) {
            java.lang.String stringExtra2 = intent.getStringExtra("kind");
            java.time.LocalDate localDate = app.personal.habits.Clock.today();
            app.personal.habits.Glass.init(this);
            if (stringExtra2 == null || stringExtra2.equals("habit")) {
                app.personal.habits.Habit habit = app.personal.habits.Store.view(this).habit(stringExtra);
                if (habit != null) {
                    if (habit.journal || (habit.breath && habit.kind == 2 && habit.timerStart == 0)) {
                        startActivity(new android.content.Intent(this, (java.lang.Class<?>) app.personal.habits.MainActivity.class).putExtra(habit.journal ? "journal" : "breathe", habit.id).addFlags(335544320));
                        return;
                    } else {
                        if (app.personal.habits.Actions.tapHabit(this, stringExtra, localDate)) {
                            app.personal.habits.Actions.changed(this);
                            app.personal.habits.Store.flush();
                            return;
                        }
                        return;
                    }
                }
                return;
            }
            app.personal.habits.Actions.completeTodo(this, stringExtra, localDate);
            app.personal.habits.Actions.changed(this);
            app.personal.habits.Store.flush();
        }
    }
}
