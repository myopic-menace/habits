package app.personal.habits;

/* loaded from: classes.dex */
public class MainActivity extends android.app.Activity {
    static final java.lang.String EXTRA_ADD = "add";
    static final java.lang.String EXTRA_BREATHE = "breathe";
    static final java.lang.String EXTRA_CHECKIN = "checkin";
    static final java.lang.String EXTRA_JOURNAL = "journal";
    static final java.lang.String EXTRA_LIST = "list";
    static final java.lang.String EXTRA_QUICK = "quick";
    static final java.lang.String EXTRA_TAB = "tab";
    static final int M_ABOUT = 8;
    static final int M_BACKUP = 4;
    static final int M_CLEAR_GOT = 10;
    static final int M_EDIT_LIST = 7;
    static final int M_FOLDER = 13;
    static final int M_NEW_LIST = 6;
    static final int M_OBSIDIAN = 14;
    static final int M_REORDER = 1;
    static final int M_REORDER_TASKS = 12;
    static final int M_RESTORE = 5;
    static final int M_SETTINGS = 11;
    static final int M_SHARE = 9;
    static final int M_VACATION = 2;
    static final int M_WEEK = 3;
    private static final int REQ_BACKUP = 11;
    private static final int REQ_FOLDER = 13;
    private static final int REQ_OBSIDIAN = 14;
    private static final int REQ_RESTORE = 12;
    static final int TABS = 4;
    static final int TAB_HABITS = 1;
    static final int TAB_MIND = 3;
    static final int TAB_TODAY = 0;
    static final int TAB_TODO = 2;
    private android.widget.LinearLayout actions;
    private java.lang.Object backCallback;
    private android.widget.ImageView backView;
    private android.widget.LinearLayout content;
    java.lang.String detailId;
    private app.personal.habits.HabitDetailPage detailPage;
    private android.widget.TextView eyebrow;
    boolean focusQuickAdd;
    private app.personal.habits.HabitsPage habitsPage;
    private app.personal.habits.MindPage mindPage;
    private android.view.View pill;
    private boolean pillPlaced;
    boolean reorder;
    boolean reorderTasks;
    private boolean resumed;
    private android.widget.FrameLayout root;
    private app.personal.habits.PageScroll scroll;
    boolean settings;
    private app.personal.habits.SettingsPage settingsPage;
    private android.widget.LinearLayout tabRow;
    app.personal.habits.U.Theme th;
    private android.widget.TextView titleView;
    private app.personal.habits.TodayPage todayPage;
    private app.personal.habits.TodoPage todoPage;
    private android.widget.LinearLayout undoBar;
    int tab = 0;
    private java.lang.String lastKey = "";
    java.lang.String listFilter = "";
    private final android.widget.LinearLayout[] tabs = new android.widget.LinearLayout[4];
    private final android.os.Handler handler = new android.os.Handler(android.os.Looper.getMainLooper());
    private final java.util.List<java.lang.Runnable> tickers = new java.util.ArrayList();
    private final java.lang.Runnable tick = new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.1
        @Override // java.lang.Runnable
        public void run() {
            if (app.personal.habits.MainActivity.this.resumed && !app.personal.habits.MainActivity.this.tickers.isEmpty()) {
                java.util.Iterator it = new java.util.ArrayList(app.personal.habits.MainActivity.this.tickers).iterator();
                while (it.hasNext()) {
                    ((java.lang.Runnable) it.next()).run();
                }
                app.personal.habits.MainActivity.this.handler.postDelayed(this, 1000L);
            }
        }
    };
    private final java.lang.Runnable hideUndo = new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.2
        @Override // java.lang.Runnable
        public void run() {
            app.personal.habits.MainActivity.this.hideUndo();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public void movePill(boolean z) {
        if (this.pill != null && this.tabRow != null && this.tabRow.getWidth() != 0) {
            int width = this.tabRow.getWidth() / 4;
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) this.pill.getLayoutParams();
            int height = this.tabRow.getHeight();
            if (layoutParams.width != width || layoutParams.height != height) {
                layoutParams.width = width;
                layoutParams.height = height;
                this.pill.setLayoutParams(layoutParams);
            }
            float f = this.tab * width;
            this.pill.animate().cancel();
            if (z && this.pillPlaced) {
                this.pill.animate().translationX(f).setDuration(260L).setInterpolator(new android.view.animation.DecelerateInterpolator(1.8f)).start();
            } else {
                this.pill.setTranslationX(f);
            }
            this.pillPlaced = true;
        }
    }

    @Override // android.app.Activity
    protected void onCreate(android.os.Bundle bundle) {
        app.personal.habits.Glass.init(this);
        setTheme(app.personal.habits.Glass.appTheme());
        super.onCreate(bundle);
        app.personal.habits.CrashLog.install(this);
        this.th = new app.personal.habits.U.Theme(this);
        android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(this);
        this.listFilter = prefs.getString("listFilter", "");
        this.tab = prefs.getInt("lastTab", 0);
        if (bundle != null) {
            this.tab = bundle.getInt(EXTRA_TAB, this.tab);
            this.detailId = bundle.getString("detail");
            this.settings = bundle.getBoolean("settings", false);
        }
        this.todayPage = new app.personal.habits.TodayPage(this);
        this.habitsPage = new app.personal.habits.HabitsPage(this);
        this.detailPage = new app.personal.habits.HabitDetailPage(this);
        this.todoPage = new app.personal.habits.TodoPage(this);
        this.settingsPage = new app.personal.habits.SettingsPage(this);
        this.mindPage = new app.personal.habits.MindPage(this);
        getWindow().setBackgroundDrawable(app.personal.habits.Glass.background());
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().setStatusBarColor(0);
        getWindow().setNavigationBarColor(0);
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            getWindow().setNavigationBarContrastEnforced(false);
            getWindow().setStatusBarContrastEnforced(false);
        }
        buildShell();
        try {
            android.view.WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.setSystemBarsAppearance(0, 24);
            }
        } catch (java.lang.RuntimeException e) {
        }
        app.personal.habits.Scheduler.ensureChannel(this);
        app.personal.habits.Scheduler.reschedule(this);
        render();
        app.personal.habits.CrashLog.showIfAny(this);
        handleIntent(getIntent());
    }

    @Override // android.app.Activity
    protected void onNewIntent(android.content.Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleIntent(intent);
    }

    private void handleIntent(android.content.Intent intent) {
        if (intent != null) {
            final java.lang.String stringExtra = intent.getStringExtra(EXTRA_JOURNAL);
            final java.lang.String stringExtra2 = intent.getStringExtra(EXTRA_BREATHE);
            if (stringExtra != null || stringExtra2 != null) {
                intent.removeExtra(EXTRA_JOURNAL);
                intent.removeExtra(EXTRA_BREATHE);
                this.settings = false;
                this.reorderTasks = false;
                this.detailId = null;
                setTab(0);
                render();
                getWindow().getDecorView().post(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.3
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!"@morning".equals(stringExtra)) {
                            if (!"@evening".equals(stringExtra)) {
                                if (stringExtra == null) {
                                    app.personal.habits.Breathe.show(app.personal.habits.MainActivity.this, stringExtra2);
                                    return;
                                } else {
                                    app.personal.habits.JournalDialog.show(app.personal.habits.MainActivity.this, stringExtra, app.personal.habits.Clock.today());
                                    return;
                                }
                            }
                            app.personal.habits.JournalSheets.evening(app.personal.habits.MainActivity.this, app.personal.habits.Clock.today());
                            return;
                        }
                        app.personal.habits.JournalSheets.morning(app.personal.habits.MainActivity.this, app.personal.habits.Clock.today());
                    }
                });
                return;
            }
            if (intent.hasExtra(EXTRA_TAB) || intent.hasExtra(EXTRA_CHECKIN) || intent.hasExtra(EXTRA_QUICK) || intent.hasExtra(EXTRA_ADD)) {
                this.settings = false;
                this.reorderTasks = false;
            }
            if (intent.hasExtra(EXTRA_TAB)) {
                setTab(intent.getIntExtra(EXTRA_TAB, 0));
                this.detailId = null;
                this.reorder = false;
                intent.removeExtra(EXTRA_TAB);
                if (intent.getStringExtra(EXTRA_ADD) == null && intent.getStringExtra(EXTRA_LIST) != null) {
                    setListFilter(intent.getStringExtra(EXTRA_LIST));
                    intent.removeExtra(EXTRA_LIST);
                }
                render();
            }
            java.lang.String stringExtra3 = intent.getStringExtra(EXTRA_CHECKIN);
            if (stringExtra3 != null) {
                intent.removeExtra(EXTRA_CHECKIN);
                if (app.personal.habits.Actions.tapHabit(this, stringExtra3, app.personal.habits.Clock.today())) {
                    app.personal.habits.Actions.changed(this);
                    app.personal.habits.Store.Data view = app.personal.habits.Store.view(this);
                    app.personal.habits.Actions.applyLive(view);
                    app.personal.habits.Habit habit = view.habit(stringExtra3);
                    if (habit != null) {
                        toast(habit.name + " · " + app.personal.habits.Glyph.plain(app.personal.habits.HabitsPage.status(habit, app.personal.habits.Clock.today(), view.env())));
                    }
                } else {
                    toast("Already done for today");
                }
                setTab(1);
                this.detailId = null;
                render();
            }
            if (intent.getBooleanExtra(EXTRA_QUICK, false)) {
                intent.removeExtra(EXTRA_QUICK);
                if (this.tab == 1) {
                    setTab(0);
                }
                this.detailId = null;
                this.focusQuickAdd = true;
                render();
            }
            java.lang.String stringExtra4 = intent.getStringExtra(EXTRA_ADD);
            if (stringExtra4 != null) {
                intent.removeExtra(EXTRA_ADD);
                this.detailId = null;
                if (stringExtra4.equals("habit")) {
                    setTab(1);
                    render();
                    app.personal.habits.HabitEditor.show(this, null);
                    return;
                }
                setTab(2);
                java.lang.String stringExtra5 = intent.getStringExtra(EXTRA_LIST);
                intent.removeExtra(EXTRA_LIST);
                if (stringExtra5 != null) {
                    setListFilter(stringExtra5);
                }
                this.focusQuickAdd = true;
                render();
            }
        }
    }

    void setTab(int i) {
        this.tab = java.lang.Math.max(0, java.lang.Math.min(3, i));
        app.personal.habits.Store.prefs(this).edit().putInt("lastTab", this.tab).apply();
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(android.os.Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt(EXTRA_TAB, this.tab);
        bundle.putString("detail", this.detailId);
        bundle.putBoolean("settings", this.settings);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.resumed = true;
        app.personal.habits.Actions.daily(this);
        render();
        app.personal.habits.Shortcuts.update(this);
        app.personal.habits.AutoBackup.runIfDue(this);
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.resumed = false;
        this.handler.removeCallbacks(this.tick);
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
        app.personal.habits.Widgets.refreshAll(this);
        app.personal.habits.Store.flush();
        app.personal.habits.Obsidian.exportIfDue(this);
    }

    private boolean canGoBack() {
        return this.detailId != null || this.reorder || this.settings || this.reorderTasks;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void goBack() {
        if (this.detailId != null) {
            this.detailId = null;
        } else if (this.settings) {
            this.settings = false;
        } else {
            this.reorder = false;
            this.reorderTasks = false;
        }
        render();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (!canGoBack()) {
            super.onBackPressed();
        } else {
            goBack();
        }
    }

    private void updateBackCallback() {
        if (android.os.Build.VERSION.SDK_INT >= 33) {
            android.window.OnBackInvokedDispatcher onBackInvokedDispatcher = getOnBackInvokedDispatcher();
            if (canGoBack() && this.backCallback == null) {
                android.window.OnBackInvokedCallback onBackInvokedCallback = new android.window.OnBackInvokedCallback() { // from class: app.personal.habits.MainActivity.4
                    @Override // android.window.OnBackInvokedCallback
                    public void onBackInvoked() {
                        app.personal.habits.MainActivity.this.goBack();
                    }
                };
                onBackInvokedDispatcher.registerOnBackInvokedCallback(0, onBackInvokedCallback);
                this.backCallback = onBackInvokedCallback;
            } else if (!canGoBack() && this.backCallback != null) {
                onBackInvokedDispatcher.unregisterOnBackInvokedCallback((android.window.OnBackInvokedCallback) this.backCallback);
                this.backCallback = null;
            }
        }
    }

    void setListFilter(java.lang.String str) {
        if (str == null) {
            str = "";
        }
        this.listFilter = str;
        app.personal.habits.Store.prefs(this).edit().putString("listFilter", this.listFilter).apply();
    }

    void addTicker(java.lang.Runnable runnable) {
        this.tickers.add(runnable);
        this.handler.removeCallbacks(this.tick);
        if (this.resumed) {
            this.handler.postDelayed(this.tick, 1000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return app.personal.habits.U.dp(this, f);
    }

    private void buildShell() {
        this.root = new android.widget.FrameLayout(this);
        final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this);
        this.root.addView(vbox, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this);
        hbox.setPadding(dp(14.0f), dp(8.0f), dp(14.0f), dp(4.0f));
        this.backView = app.personal.habits.U.iconButton(this, "chevron-left", app.personal.habits.Pal.TEXT, 40, false);
        this.backView.setContentDescription("Back");
        app.personal.habits.U.tap(this.backView, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.5
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MainActivity.this.goBack();
            }
        });
        android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(dp(40.0f), dp(40.0f));
        lp.rightMargin = dp(10.0f);
        hbox.addView(this.backView, lp);
        android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(this);
        this.eyebrow = app.personal.habits.U.text(this, "", 11.5f, app.personal.habits.Glass.ACCENT, true);
        this.eyebrow.setLetterSpacing(0.08f);
        vbox2.addView(this.eyebrow);
        this.titleView = app.personal.habits.U.text(this, "", 34.0f, app.personal.habits.Pal.TEXT, false);
        this.titleView.setTypeface(app.personal.habits.U.light());
        this.titleView.setSingleLine(true);
        this.titleView.setEllipsize(android.text.TextUtils.TruncateAt.END);
        vbox2.addView(this.titleView);
        hbox.addView(vbox2, app.personal.habits.U.weight(1.0f));
        this.actions = app.personal.habits.U.hbox(this);
        hbox.addView(this.actions);
        vbox.addView(hbox, app.personal.habits.U.lp(-1, -2));
        this.scroll = new app.personal.habits.PageScroll(this);
        this.scroll.listener = new app.personal.habits.PageScroll.Listener() { // from class: app.personal.habits.MainActivity.6
            @Override // app.personal.habits.PageScroll.Listener
            public boolean swipeAllowed() {
                return (app.personal.habits.MainActivity.this.detailId != null || app.personal.habits.MainActivity.this.reorder || app.personal.habits.MainActivity.this.settings || app.personal.habits.MainActivity.this.reorderTasks) ? false : true;
            }

            @Override // app.personal.habits.PageScroll.Listener
            public boolean swipe(int i) {
                int i2 = app.personal.habits.MainActivity.this.tab + i;
                if (i2 < 0 || i2 >= 4) {
                    return false;
                }
                app.personal.habits.MainActivity.this.slideTo(i2, i);
                return true;
            }
        };
        this.scroll.setFillViewport(true);
        this.scroll.setClipToPadding(false);
        this.scroll.setVerticalScrollBarEnabled(false);
        this.content = app.personal.habits.U.vbox(this);
        this.content.setPadding(dp(16.0f), dp(6.0f), dp(16.0f), dp(110.0f));
        this.scroll.addView(this.content, new android.widget.FrameLayout.LayoutParams(-1, -2));
        android.widget.LinearLayout.LayoutParams lp2 = app.personal.habits.U.lp(-1, 0);
        lp2.weight = 1.0f;
        vbox.addView(this.scroll, lp2);
        final android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        frameLayout.setBackground(app.personal.habits.Glass.bar(this, 30.0f));
        frameLayout.setPadding(dp(6.0f), dp(6.0f), dp(6.0f), dp(6.0f));
        this.pill = new android.view.View(this);
        this.pill.setBackground(app.personal.habits.Glass.pill(this, app.personal.habits.Pal.alpha(app.personal.habits.Glass.ACCENT, 36), app.personal.habits.Pal.alpha(app.personal.habits.Glass.ACCENT, 128), 24.0f));
        frameLayout.addView(this.pill, new android.widget.FrameLayout.LayoutParams(0, 0));
        this.tabRow = app.personal.habits.U.hbox(this);
        frameLayout.addView(this.tabRow, new android.widget.FrameLayout.LayoutParams(-1, -2));
        this.tabRow.addOnLayoutChangeListener(new android.view.View.OnLayoutChangeListener() { // from class: app.personal.habits.MainActivity.7
            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(android.view.View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                if (i3 - i != i7 - i5 || i4 - i2 != i8 - i6) {
                    app.personal.habits.MainActivity.this.movePill(false);
                }
            }
        });
        java.lang.String[][] strArr = {new java.lang.String[]{"Today", "sun"}, new java.lang.String[]{"Habits", "flame"}, new java.lang.String[]{"To-do", "checklist"}, new java.lang.String[]{"Mind", "leaf"}};
        for (final int i = 0; i < 4; i++) {
            android.widget.LinearLayout vbox3 = app.personal.habits.U.vbox(this);
            vbox3.setGravity(17);
            vbox3.setPadding(0, dp(7.0f), 0, dp(6.0f));
            android.widget.ImageView view = app.personal.habits.Ico.view(this, strArr[i][1], -4273445, 22);
            view.setTag("icon:" + strArr[i][1]);
            vbox3.addView(view);
            android.widget.TextView text = app.personal.habits.U.text(this, strArr[i][0], 11.5f, -4273445, true);
            text.setGravity(17);
            vbox3.addView(text);
            vbox3.setContentDescription(strArr[i][0] + " tab");
            app.personal.habits.U.tap(vbox3, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.8
                @Override // java.lang.Runnable
                public void run() {
                    boolean z = false;
                    if (app.personal.habits.MainActivity.this.tab == i && app.personal.habits.MainActivity.this.detailId == null && !app.personal.habits.MainActivity.this.reorder && !app.personal.habits.MainActivity.this.settings && !app.personal.habits.MainActivity.this.reorderTasks) {
                        app.personal.habits.MainActivity.this.scroll.smoothScrollTo(0, 0);
                        return;
                    }
                    if (app.personal.habits.MainActivity.this.detailId == null && !app.personal.habits.MainActivity.this.reorder && !app.personal.habits.MainActivity.this.settings && !app.personal.habits.MainActivity.this.reorderTasks) {
                        z = true;
                    }
                    if (z && i != app.personal.habits.MainActivity.this.tab) {
                        app.personal.habits.MainActivity.this.slideTo(i, i <= app.personal.habits.MainActivity.this.tab ? -1 : 1);
                    } else {
                        app.personal.habits.MainActivity.this.openTab(i);
                    }
                }
            });
            this.tabs[i] = vbox3;
            this.tabRow.addView(vbox3, app.personal.habits.U.weight(1.0f));
        }
        final android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(-1, -2, 80);
        layoutParams.setMargins(dp(22.0f), 0, dp(22.0f), dp(14.0f));
        this.root.addView(frameLayout, layoutParams);
        this.undoBar = app.personal.habits.U.hbox(this);
        this.undoBar.setBackground(app.personal.habits.Glass.panel(this, 20.0f));
        this.undoBar.setPadding(dp(16.0f), dp(6.0f), dp(6.0f), dp(6.0f));
        this.undoBar.setVisibility(M_ABOUT);
        final android.widget.FrameLayout.LayoutParams layoutParams2 = new android.widget.FrameLayout.LayoutParams(-1, -2, 80);
        layoutParams2.setMargins(dp(22.0f), 0, dp(22.0f), dp(92.0f));
        this.root.addView(this.undoBar, layoutParams2);
        this.root.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() { // from class: app.personal.habits.MainActivity.9
            @Override // android.view.View.OnApplyWindowInsetsListener
            public android.view.WindowInsets onApplyWindowInsets(android.view.View view2, android.view.WindowInsets windowInsets) {
                android.graphics.Insets insets = windowInsets.getInsets(android.view.WindowInsets.Type.systemBars());
                android.graphics.Insets insets2 = windowInsets.getInsets(android.view.WindowInsets.Type.ime());
                vbox.setPadding(insets.left, insets.top, insets.right, java.lang.Math.max(0, insets2.bottom - insets.bottom));
                boolean z = insets2.bottom > insets.bottom;
                frameLayout.setVisibility(z ? app.personal.habits.MainActivity.M_ABOUT : 0);
                layoutParams.bottomMargin = insets.bottom + app.personal.habits.MainActivity.this.dp(12.0f);
                frameLayout.setLayoutParams(layoutParams);
                layoutParams2.bottomMargin = (z ? insets2.bottom : insets.bottom + app.personal.habits.MainActivity.this.dp(84.0f)) + app.personal.habits.MainActivity.this.dp(8.0f);
                app.personal.habits.MainActivity.this.undoBar.setLayoutParams(layoutParams2);
                return android.view.WindowInsets.CONSUMED;
            }
        });
        setContentView(this.root);
    }

    void openTab(int i) {
        setTab(i);
        this.detailId = null;
        this.reorder = false;
        this.settings = false;
        this.reorderTasks = false;
        this.scroll.scrollTo(0, 0);
        render();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void slideTo(final int i, final int i2) {
        final android.widget.LinearLayout linearLayout = this.content;
        final float max = java.lang.Math.max(1, this.scroll.getWidth());
        linearLayout.animate().cancel();
        linearLayout.animate().translationX((-i2) * max * 0.25f).alpha(0.0f).setDuration(110L).withEndAction(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.10
            @Override // java.lang.Runnable
            public void run() {
                linearLayout.setTranslationX(i2 * max * 0.25f);
                app.personal.habits.MainActivity.this.openTab(i);
                linearLayout.animate().translationX(0.0f).alpha(1.0f).setDuration(170L).setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f)).start();
            }
        }).start();
    }

    private android.widget.ImageView actionButton(java.lang.String str, boolean z, java.lang.Runnable runnable) {
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this, str, app.personal.habits.Glass.ACCENT, 42, z);
        ((android.widget.LinearLayout.LayoutParams) iconButton.getLayoutParams()).leftMargin = dp(8.0f);
        if (runnable != null) {
            app.personal.habits.U.tap(iconButton, runnable);
        }
        return iconButton;
    }

    private java.lang.String pageKey() {
        return this.tab + "|" + this.detailId + "|" + this.reorder + "|" + this.settings + "|" + this.reorderTasks + "|" + this.listFilter;
    }

    void render() {
        java.lang.String pageKey = pageKey();
        final int scrollY = pageKey.equals(this.lastKey) ? this.scroll.getScrollY() : 0;
        this.lastKey = pageKey;
        renderPage();
        this.scroll.scrollTo(0, scrollY);
        this.scroll.post(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.11
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MainActivity.this.scroll.scrollTo(0, scrollY);
            }
        });
    }

    private void renderPage() {
        java.lang.String str;
        java.lang.String str2;
        this.tickers.clear();
        this.handler.removeCallbacks(this.tick);
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(this);
        app.personal.habits.Actions.applyLive(view);
        if (this.detailId != null && view.habit(this.detailId) == null) {
            this.detailId = null;
        }
        if (this.detailId != null) {
            this.tab = 1;
        }
        int i = 0;
        while (i < 4) {
            boolean z = this.tab == i;
            android.widget.LinearLayout linearLayout = this.tabs[i];
            android.widget.ImageView imageView = (android.widget.ImageView) linearLayout.getChildAt(0);
            imageView.setImageDrawable(app.personal.habits.Ico.get(this, ((java.lang.String) imageView.getTag()).substring(M_RESTORE), z ? app.personal.habits.Glass.ACCENT : -4273445));
            ((android.widget.TextView) linearLayout.getChildAt(1)).setTextColor(z ? app.personal.habits.Pal.TEXT : -4273445);
            i++;
        }
        movePill(true);
        this.actions.removeAllViews();
        this.backView.setVisibility((this.detailId != null || this.settings) ? 0 : M_ABOUT);
        this.content.removeAllViews();
        this.titleView.setTextSize(34.0f);
        updateBackCallback();
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        if (this.settings) {
            this.eyebrow.setText("HABITS " + versionName());
            this.titleView.setText("Settings");
            this.settingsPage.render(this.content, view);
            return;
        }
        if (this.detailId != null) {
            final app.personal.habits.Habit habit = view.habit(this.detailId);
            this.eyebrow.setText(habit.scheduleText(view.weekStart).toUpperCase());
            this.titleView.setText(habit.name);
            this.titleView.setTextSize(26.0f);
            android.widget.ImageView actionButton = actionButton("pencil", false, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.12
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.HabitEditor.show(app.personal.habits.MainActivity.this, habit.id);
                }
            });
            actionButton.setContentDescription("Edit habit");
            this.actions.addView(actionButton);
            this.detailPage.render(this.content, view, habit);
            return;
        }
        if (this.tab == 0) {
            this.eyebrow.setText(localDate.format(java.time.format.DateTimeFormatter.ofPattern("EEEE · MMM d")).toUpperCase());
            this.titleView.setText("Today");
            android.widget.ImageView actionButton2 = actionButton("dice-5", false, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.13
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Roll.show(app.personal.habits.MainActivity.this);
                }
            });
            actionButton2.setContentDescription("Pick one for me");
            this.actions.addView(actionButton2);
            addMenuAndPlus(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.14
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MainActivity.this.addMenu(app.personal.habits.MainActivity.this.actions.getChildAt(app.personal.habits.MainActivity.this.actions.getChildCount() - 1));
                }
            });
            this.todayPage.render(this.content, view);
            return;
        }
        if (this.tab == 3) {
            this.eyebrow.setText(localDate.format(java.time.format.DateTimeFormatter.ofPattern("EEEE · MMM d")).toUpperCase());
            this.titleView.setText("Mind");
            this.actions.addView(actionButton("history", false, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.15
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalSheets.history(app.personal.habits.MainActivity.this);
                }
            }));
            this.actions.getChildAt(0).setContentDescription("Journal history");
            final android.widget.ImageView actionButton3 = actionButton("dots-vertical", false, null);
            actionButton3.setContentDescription("More");
            app.personal.habits.U.tap(actionButton3, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.16
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MainActivity.this.showMenu(actionButton3);
                }
            });
            this.actions.addView(actionButton3);
            this.mindPage.render(this.content, view);
            return;
        }
        if (this.tab == 1) {
            this.eyebrow.setText(this.reorder ? "DRAG THE HANDLES" : habitsEyebrow(view, localDate));
            this.titleView.setText(this.reorder ? "Reorder" : "Habits");
            if (this.reorder) {
                this.actions.addView(actionButton("check", true, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.17
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.MainActivity.this.reorder = false;
                        app.personal.habits.MainActivity.this.render();
                    }
                }));
            } else {
                addMenuAndPlus(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.18
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.HabitEditor.show(app.personal.habits.MainActivity.this, null);
                    }
                });
            }
            this.habitsPage.render(this.content, view);
            return;
        }
        app.personal.habits.TodoList list = this.listFilter.isEmpty() ? null : view.list(this.listFilter);
        if (this.reorderTasks && list != null) {
            this.eyebrow.setText("DRAG THE HANDLES");
            this.titleView.setText("Reorder " + list.name);
            this.titleView.setTextSize(26.0f);
            this.actions.addView(actionButton("check", true, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.19
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MainActivity.this.reorderTasks = false;
                    app.personal.habits.MainActivity.this.render();
                }
            }));
            this.todoPage.renderReorder(this.content, view, list);
            return;
        }
        this.reorderTasks = false;
        boolean equals = "*flagged".equals(this.listFilter);
        android.widget.TextView textView = this.eyebrow;
        if (equals) {
            str = "SMART LIST";
        } else {
            str = list == null ? "ALL LISTS" : list.checklist() ? "CHECKLIST" : "LIST";
        }
        textView.setText(str);
        android.widget.TextView textView2 = this.titleView;
        if (equals) {
            str2 = "Flagged";
        } else {
            str2 = list == null ? "To-do" : list.name;
        }
        textView2.setText(str2);
        addMenuAndPlus(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.20
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodoEditor.show(app.personal.habits.MainActivity.this, null, (app.personal.habits.MainActivity.this.listFilter.isEmpty() || "*flagged".equals(app.personal.habits.MainActivity.this.listFilter)) ? null : app.personal.habits.MainActivity.this.listFilter);
            }
        });
        this.todoPage.render(this.content, view);
    }

    java.lang.String versionName() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (java.lang.Exception e) {
            return "";
        }
    }

    private java.lang.String habitsEyebrow(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        if (data.onVacation()) {
            return "VACATION MODE";
        }
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        int i = 0;
        int i2 = 0;
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (next.scheduled(localDate)) {
                i2++;
                i = next.complete(localDate) ? i + 1 : i;
            }
        }
        return i2 == 0 ? "NOTHING TODAY" : i + " OF " + i2 + " DONE TODAY";
    }

    private void addMenuAndPlus(java.lang.Runnable runnable) {
        final android.widget.ImageView actionButton = actionButton("dots-vertical", false, null);
        actionButton.setContentDescription("More");
        app.personal.habits.U.tap(actionButton, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.21
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MainActivity.this.showMenu(actionButton);
            }
        });
        this.actions.addView(actionButton);
        android.widget.ImageView actionButton2 = actionButton("plus", true, runnable);
        actionButton2.setBackground(app.personal.habits.Glass.aurora(this, 42.0f));
        actionButton2.setContentDescription("Add");
        this.actions.addView(actionButton2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addMenu(android.view.View view) {
        android.widget.PopupMenu popupMenu = new android.widget.PopupMenu(this, view);
        popupMenu.getMenu().add(0, 1, 0, "New task");
        popupMenu.getMenu().add(0, 2, 1, "New habit");
        popupMenu.getMenu().add(0, 3, 2, "New side quest");
        popupMenu.setOnMenuItemClickListener(new android.widget.PopupMenu.OnMenuItemClickListener() { // from class: app.personal.habits.MainActivity.22
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            public boolean onMenuItemClick(android.view.MenuItem menuItem) {
                if (menuItem.getItemId() == 1) {
                    app.personal.habits.TodoEditor.show(app.personal.habits.MainActivity.this, null, null);
                } else if (menuItem.getItemId() == 3) {
                    app.personal.habits.TodoEditor.show(app.personal.habits.MainActivity.this, null, null, true);
                } else {
                    app.personal.habits.HabitEditor.show(app.personal.habits.MainActivity.this, null);
                }
                return true;
            }
        });
        popupMenu.show();
    }

    void changed() {
        app.personal.habits.Actions.changed(this);
        app.personal.habits.Shortcuts.update(this);
        render();
    }

    void toast(java.lang.String str) {
        android.widget.Toast.makeText(this, str, 0).show();
    }

    void confirm(java.lang.String str, java.lang.String str2, java.lang.String str3, final java.lang.Runnable runnable) {
        app.personal.habits.U.dialog(this).setTitle(str).setMessage(str2).setPositiveButton(str3, new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.MainActivity.23
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i) {
                runnable.run();
            }
        }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create().show();
    }

    void askNotificationPermission() {
        if (android.os.Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new java.lang.String[]{"android.permission.POST_NOTIFICATIONS"}, M_RESTORE);
        }
    }

    void undoable(java.lang.String str, java.lang.Runnable runnable) {
        app.personal.habits.Store.Data snapshot = snapshot();
        runnable.run();
        changed();
        offerUndo(str, snapshot);
    }

    app.personal.habits.Store.Data snapshot() {
        return app.personal.habits.Store.load(this);
    }

    void offerUndo(java.lang.String str, app.personal.habits.Store.Data data) {
        if (data != null) {
            showUndo(str, data);
        }
    }

    private void showUndo(java.lang.String str, final app.personal.habits.Store.Data data) {
        this.undoBar.removeAllViews();
        android.widget.TextView text = app.personal.habits.U.text(this, str, 14.0f, app.personal.habits.Pal.TEXT, false);
        text.setSingleLine(true);
        text.setEllipsize(android.text.TextUtils.TruncateAt.END);
        this.undoBar.addView(text, app.personal.habits.U.weight(1.0f));
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this);
        hbox.setPadding(dp(12.0f), dp(8.0f), dp(12.0f), dp(8.0f));
        hbox.addView(app.personal.habits.Ico.view(this, "arrow-back-up", app.personal.habits.Glass.ACCENT, 18));
        android.widget.TextView text2 = app.personal.habits.U.text(this, "UNDO", 13.0f, app.personal.habits.Glass.ACCENT, true);
        text2.setLetterSpacing(0.08f);
        text2.setPadding(dp(6.0f), 0, 0, 0);
        hbox.addView(text2);
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.24
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Store.save(app.personal.habits.MainActivity.this, data);
                app.personal.habits.MainActivity.this.hideUndo();
                app.personal.habits.MainActivity.this.changed();
            }
        });
        this.undoBar.addView(hbox);
        this.undoBar.setAlpha(0.0f);
        this.undoBar.setTranslationY(dp(16.0f));
        this.undoBar.setVisibility(0);
        this.undoBar.animate().alpha(1.0f).translationY(0.0f).setDuration(180L).start();
        this.handler.removeCallbacks(this.hideUndo);
        this.handler.postDelayed(this.hideUndo, 5000L);
    }

    void retitleUndo(java.lang.String str) {
        if (this.undoBar.getChildCount() > 0 && (this.undoBar.getChildAt(0) instanceof android.widget.TextView)) {
            ((android.widget.TextView) this.undoBar.getChildAt(0)).setText(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideUndo() {
        this.handler.removeCallbacks(this.hideUndo);
        if (this.undoBar.getVisibility() == 0) {
            this.undoBar.animate().alpha(0.0f).translationY(dp(16.0f)).setDuration(160L).withEndAction(new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.25
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MainActivity.this.undoBar.setVisibility(app.personal.habits.MainActivity.M_ABOUT);
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMenu(android.view.View view) {
        app.personal.habits.Store.Data view2 = app.personal.habits.Store.view(this);
        android.widget.PopupMenu popupMenu = new android.widget.PopupMenu(this, view);
        android.view.Menu menu = popupMenu.getMenu();
        if (this.tab == 1) {
            if (view2.habits.size() > 1) {
                menu.add(0, 1, 0, "Reorder habits");
            }
            menu.add(0, 2, 1, view2.onVacation() ? "End vacation mode" : "Vacation mode");
        }
        if (this.tab == 2) {
            menu.add(0, M_NEW_LIST, 0, "New list");
            app.personal.habits.TodoList list = this.listFilter.isEmpty() ? null : view2.list(this.listFilter);
            if (list != null) {
                menu.add(0, M_EDIT_LIST, 1, "Edit this list");
                menu.add(0, 12, 2, "Reorder");
                if (list.checklist()) {
                    menu.add(0, M_CLEAR_GOT, 3, "Clear “Got it”");
                }
            }
            menu.add(0, M_SHARE, 4, "Share as text");
        }
        menu.add(0, 11, M_SHARE, "Settings");
        popupMenu.setOnMenuItemClickListener(new android.widget.PopupMenu.OnMenuItemClickListener() { // from class: app.personal.habits.MainActivity.26
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            public boolean onMenuItemClick(android.view.MenuItem menuItem) {
                app.personal.habits.MainActivity.this.onMenu(menuItem.getItemId());
                return true;
            }
        });
        popupMenu.show();
    }

    void onMenu(int i) {
        switch (i) {
            case 1:
                this.reorder = true;
                render();
                break;
            case 2:
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(this);
                if (!load.onVacation()) {
                    confirm("Start vacation mode?", "Streaks are paused until you turn it off. Days on vacation don't count against any habit.", "Start", new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.27
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Store.Data load2 = app.personal.habits.Store.load(app.personal.habits.MainActivity.this);
                            load2.setVacation(true, app.personal.habits.Clock.today());
                            app.personal.habits.Store.save(app.personal.habits.MainActivity.this, load2);
                            app.personal.habits.MainActivity.this.changed();
                        }
                    });
                    break;
                } else {
                    load.setVacation(false, app.personal.habits.Clock.today());
                    app.personal.habits.Store.save(this, load);
                    changed();
                    toast("Welcome back! Streaks are running again.");
                    break;
                }
            case 3:
                app.personal.habits.Store.Data load2 = app.personal.habits.Store.load(this);
                load2.weekStart = load2.weekStart == java.time.DayOfWeek.SUNDAY ? java.time.DayOfWeek.MONDAY : java.time.DayOfWeek.SUNDAY;
                app.personal.habits.Store.save(this, load2);
                changed();
                break;
            case 4:
                startActivityForResult(new android.content.Intent("android.intent.action.CREATE_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("application/json").putExtra("android.intent.extra.TITLE", "habits-backup-" + app.personal.habits.Clock.today() + ".json"), 11);
                break;
            case M_RESTORE /* 5 */:
                startActivityForResult(new android.content.Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*"), 12);
                break;
            case M_NEW_LIST /* 6 */:
                app.personal.habits.ListEditor.show(this, null);
                break;
            case M_EDIT_LIST /* 7 */:
                app.personal.habits.ListEditor.show(this, this.listFilter);
                break;
            case M_ABOUT /* 8 */:
                app.personal.habits.U.dialog(this).setTitle("Habits " + versionName()).setMessage("Habits and to-dos, with widgets.\n\nIcons: Tabler Icons (MIT license).\n\nTurn on auto-backup in Settings: uninstalling the app deletes everything that isn't backed up.").setPositiveButton("OK", (android.content.DialogInterface.OnClickListener) null).show();
                break;
            case M_SHARE /* 9 */:
                this.todoPage.share();
                break;
            case M_CLEAR_GOT /* 10 */:
                undoable("Cleared “Got it”", new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.28
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Store.Data load3 = app.personal.habits.Store.load(app.personal.habits.MainActivity.this);
                        for (int size = load3.todos.size() - 1; size >= 0; size--) {
                            app.personal.habits.Todo todo = load3.todos.get(size);
                            if (todo.checked && app.personal.habits.MainActivity.this.listFilter.equals(todo.listId)) {
                                load3.todos.remove(size);
                            }
                        }
                        app.personal.habits.Store.save(app.personal.habits.MainActivity.this, load3);
                    }
                });
                break;
            case 11:
                this.settings = true;
                render();
                break;
            case 12:
                this.reorderTasks = true;
                render();
                break;
            case 13:
                android.content.Intent intent = new android.content.Intent("android.intent.action.OPEN_DOCUMENT_TREE");
                intent.addFlags(195);
                startActivityForResult(intent, 13);
                break;
            case 14:
                android.content.Intent intent2 = new android.content.Intent("android.intent.action.OPEN_DOCUMENT_TREE");
                intent2.addFlags(195);
                startActivityForResult(intent2, 14);
                break;
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, android.content.Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i2 == -1 && intent != null && intent.getData() != null) {
            android.net.Uri data = intent.getData();
            if (i == 14) {
                if (app.personal.habits.Obsidian.setFolder(this, data)) {
                    toast("Writing Habits Journal.md…");
                    app.personal.habits.Obsidian.exportNow(this, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.29
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.MainActivity.this.toast(app.personal.habits.Obsidian.lastError(app.personal.habits.MainActivity.this) == null ? "Journal file written" : "Couldn't write the file");
                            app.personal.habits.MainActivity.this.render();
                        }
                    });
                } else {
                    toast("Couldn't use that folder. Try another one.");
                }
                render();
                return;
            }
            if (i == 13) {
                if (app.personal.habits.AutoBackup.setFolder(this, data)) {
                    toast("Auto-backup is on. Backing up now…");
                    app.personal.habits.AutoBackup.runNow(this, new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.30
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.MainActivity.this.render();
                        }
                    });
                } else {
                    toast("Couldn't use that folder. Try another one.");
                }
                render();
                return;
            }
            if (i == 11) {
                try {
                    java.io.OutputStream openOutputStream = getContentResolver().openOutputStream(data, "wt");
                    openOutputStream.write(app.personal.habits.Store.toJson(app.personal.habits.Store.view(this)).toString(2).getBytes("UTF-8"));
                    openOutputStream.close();
                    toast("Backup saved");
                    return;
                } catch (java.lang.Exception e) {
                    toast("Couldn't save backup: " + e.getMessage());
                    return;
                }
            }
            if (i == 12) {
                try {
                    java.io.InputStream openInputStream = getContentResolver().openInputStream(data);
                    java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
                    byte[] bArr = new byte[8192];
                    while (true) {
                        int read = openInputStream.read(bArr);
                        if (read <= 0) {
                            openInputStream.close();
                            final app.personal.habits.Store.Data fromJson = app.personal.habits.Store.fromJson(byteArrayOutputStream.toString("UTF-8"));
                            confirm("Restore this backup?", fromJson.habits.size() + " habits, " + fromJson.todos.size() + " tasks in " + java.lang.Math.max(1, fromJson.lists.size()) + " lists.\n\nThis replaces everything currently in the app.", "Restore", new java.lang.Runnable() { // from class: app.personal.habits.MainActivity.31
                                @Override // java.lang.Runnable
                                public void run() {
                                    app.personal.habits.Store.save(app.personal.habits.MainActivity.this, fromJson);
                                    app.personal.habits.MainActivity.this.detailId = null;
                                    app.personal.habits.MainActivity.this.setListFilter("");
                                    app.personal.habits.MainActivity.this.changed();
                                    app.personal.habits.MainActivity.this.toast("Backup restored");
                                }
                            });
                            return;
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                } catch (java.lang.Exception e2) {
                    toast("That file isn't a Habits backup");
                }
            }
        }
    }
}
