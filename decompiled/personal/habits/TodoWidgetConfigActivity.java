package app.personal.habits;

/* loaded from: classes.dex */
public class TodoWidgetConfigActivity extends android.app.Activity {
    private int widgetId = 0;

    @Override // android.app.Activity
    protected void onCreate(android.os.Bundle bundle) {
        app.personal.habits.Glass.init(this);
        setTheme(app.personal.habits.Glass.appTheme());
        super.onCreate(bundle);
        setResult(0);
        android.content.Intent intent = getIntent();
        if (intent != null) {
            this.widgetId = intent.getIntExtra("appWidgetId", 0);
        }
        if (this.widgetId == 0) {
            finish();
            return;
        }
        getWindow().setBackgroundDrawable(app.personal.habits.Glass.background());
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().setStatusBarColor(0);
        getWindow().setNavigationBarColor(0);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(this);
        java.lang.String listFor = app.personal.habits.Widgets.listFor(this, this.widgetId);
        android.widget.ScrollView scrollView = new android.widget.ScrollView(this);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this);
        vbox.setPadding(app.personal.habits.U.dp(this, 20.0f), app.personal.habits.U.dp(this, 28.0f), app.personal.habits.U.dp(this, 20.0f), app.personal.habits.U.dp(this, 20.0f));
        scrollView.addView(vbox);
        android.widget.TextView text = app.personal.habits.U.text(this, "TO-DO WIDGET", 11.5f, app.personal.habits.Glass.ACCENT, true);
        text.setLetterSpacing(0.08f);
        vbox.addView(text);
        android.widget.TextView text2 = app.personal.habits.U.text(this, "Which list should it show?", 28.0f, app.personal.habits.Pal.TEXT, false);
        text2.setTypeface(app.personal.habits.U.light());
        vbox.addView(text2);
        android.widget.TextView text3 = app.personal.habits.U.text(this, "Task lists show what's due today or overdue. Checklists show what's left to get. Long-press the widget later to change this.", 14.0f, -4273445, false);
        text3.setLineSpacing(0.0f, 1.15f);
        text3.setPadding(0, app.personal.habits.U.dp(this, 8.0f), 0, app.personal.habits.U.dp(this, 20.0f));
        vbox.addView(text3);
        vbox.addView(option("All task lists", "", app.personal.habits.Glass.ACCENT, listFor.isEmpty(), "list-check"));
        vbox.addView(option("Flagged", "*flagged", app.personal.habits.Pal.PERI, "*flagged".equals(listFor), "flag"));
        java.util.Iterator<app.personal.habits.TodoList> it = view.lists.iterator();
        while (it.hasNext()) {
            app.personal.habits.TodoList next = it.next();
            vbox.addView(option(next.name, next.id, next.color, next.id.equals(listFor), next.checklist() ? "shopping-cart" : "checklist"));
        }
        scrollView.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() { // from class: app.personal.habits.TodoWidgetConfigActivity.1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public android.view.WindowInsets onApplyWindowInsets(android.view.View view2, android.view.WindowInsets windowInsets) {
                android.graphics.Insets insets = windowInsets.getInsets(android.view.WindowInsets.Type.systemBars());
                view2.setPadding(insets.left, insets.top, insets.right, insets.bottom);
                return android.view.WindowInsets.CONSUMED;
            }
        });
        setContentView(scrollView);
    }

    private android.view.View option(java.lang.String str, final java.lang.String str2, int i, boolean z, java.lang.String str3) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this);
        hbox.setPadding(app.personal.habits.U.dp(this, 18.0f), app.personal.habits.U.dp(this, 16.0f), app.personal.habits.U.dp(this, 18.0f), app.personal.habits.U.dp(this, 16.0f));
        hbox.setBackground(z ? app.personal.habits.Glass.selected(this, i, 20.0f) : app.personal.habits.Glass.card(this, 20.0f));
        hbox.addView(app.personal.habits.Ico.view(this, str3, app.personal.habits.U.lighten(i), 22));
        android.widget.TextView text = app.personal.habits.U.text(this, str, 17.0f, app.personal.habits.Pal.TEXT, true);
        text.setPadding(app.personal.habits.U.dp(this, 14.0f), 0, 0, 0);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        if (z) {
            hbox.addView(app.personal.habits.Ico.view(this, "check", app.personal.habits.Glass.ACCENT, 20));
        }
        hbox.setLayoutParams(app.personal.habits.U.margins(-1, -2, 0, 0, 0, app.personal.habits.U.dp(this, 10.0f)));
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodoWidgetConfigActivity.2
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodoWidgetConfigActivity.this.choose(str2);
            }
        });
        return hbox;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void choose(java.lang.String str) {
        app.personal.habits.Store.prefs(this).edit().putString("widgetList_" + this.widgetId, str).commit();
        android.appwidget.AppWidgetManager appWidgetManager = android.appwidget.AppWidgetManager.getInstance(this);
        appWidgetManager.updateAppWidget(this.widgetId, app.personal.habits.Widgets.buildTodo(this, this.widgetId));
        appWidgetManager.notifyAppWidgetViewDataChanged(new int[]{this.widgetId}, app.personal.habits.R.id.list);
        setResult(-1, new android.content.Intent().putExtra("appWidgetId", this.widgetId));
        finish();
    }
}
