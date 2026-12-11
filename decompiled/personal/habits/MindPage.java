package app.personal.habits;

/* loaded from: classes.dex */
final class MindPage {
    private final app.personal.habits.MainActivity a;

    MindPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    private int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        final java.time.LocalDate localDate = app.personal.habits.Clock.today();
        final boolean contains = data.lowDays.contains(localDate);
        android.view.View banner = app.personal.habits.Focus.banner(this.a);
        if (banner != null) {
            linearLayout.addView(banner, app.personal.habits.U.margins(-1, -2, 0, dp(4.0f), 0, dp(4.0f)));
        }
        linearLayout.addView(moodCard(this.a, data, localDate, true), app.personal.habits.U.margins(-1, -2, 0, dp(4.0f), 0, 0));
        if (contains) {
            linearLayout.addView(lowBanner(this.a, data), app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setPadding(0, dp(10.0f), 0, 0);
        hbox.addView(tool("wind", "Breathe", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.1
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Breathe.show(app.personal.habits.MindPage.this.a, null);
            }
        }, false), app.personal.habits.U.weight(1.0f));
        hbox.addView(tool("hourglass", "Focus", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.2
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Focus.show(app.personal.habits.MindPage.this.a);
            }
        }, app.personal.habits.Focus.plan(this.a).running), gapLp());
        hbox.addView(tool("sparkles", "Add a win", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.3
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MindDialogs.addWin(app.personal.habits.MindPage.this.a);
            }
        }, false), gapLp());
        hbox.addView(tool("trophy", data.wins.isEmpty() ? "Wins jar" : "Jar · " + data.wins.size(), new java.lang.Runnable() { // from class: app.personal.habits.MindPage.4
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MindDialogs.jar(app.personal.habits.MindPage.this.a);
            }
        }, false), gapLp());
        hbox.addView(tool("battery-2", contains ? "Low day on" : "Low day", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.5
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MindPage.this.a.undoable(contains ? "Low day off" : "Low day · just the essentials", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Actions.setLowDay(app.personal.habits.MindPage.this.a, localDate, !contains);
                    }
                });
            }
        }, contains), gapLp());
        linearLayout.addView(hbox);
        linearLayout.addView(app.personal.habits.U.header(this.a, "notebook", "Journal", null, app.personal.habits.Glass.ACCENT));
        linearLayout.addView(app.personal.habits.JournalSheets.todayCard(this.a, data, localDate, true));
        android.view.View onThisDay = onThisDay(data, localDate);
        if (onThisDay != null) {
            linearLayout.addView(onThisDay, app.personal.habits.U.margins(-1, -2, 0, dp(8.0f), 0, 0));
        }
        java.util.List<app.personal.habits.Review.Line> week = app.personal.habits.Review.week(data, localDate);
        if (!week.isEmpty()) {
            linearLayout.addView(app.personal.habits.U.header(this.a, "calendar-stats", "Your last 7 days", null, app.personal.habits.Glass.ACCENT));
            linearLayout.addView(reviewCard(this.a, week));
        }
        linearLayout.addView(app.personal.habits.U.header(this.a, "chart-line", "Mood & patterns", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setBackground(app.personal.habits.Glass.card(this.a));
        vbox.setPadding(dp(16.0f), dp(10.0f), dp(16.0f), dp(16.0f));
        app.personal.habits.MindDialogs.insightsInto(this.a, vbox, data);
        linearLayout.addView(vbox);
    }

    private android.widget.LinearLayout.LayoutParams gapLp() {
        android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
        weight.leftMargin = dp(8.0f);
        return weight;
    }

    private android.view.View tool(java.lang.String str, java.lang.String str2, java.lang.Runnable runnable, boolean z) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setGravity(17);
        vbox.setPadding(dp(4.0f), dp(12.0f), dp(4.0f), dp(10.0f));
        vbox.setBackground(z ? app.personal.habits.Glass.selected(this.a, app.personal.habits.Glass.ACCENT, 18.0f) : app.personal.habits.Glass.card(this.a, 18.0f));
        vbox.addView(app.personal.habits.Ico.view(this.a, str, z ? app.personal.habits.U.lighten(app.personal.habits.Glass.ACCENT) : app.personal.habits.Glass.ACCENT, 22));
        android.widget.TextView text = app.personal.habits.U.text(this.a, str2, 12.0f, z ? app.personal.habits.U.lighten(app.personal.habits.Glass.ACCENT) : app.personal.habits.Pal.TEXT, true);
        text.setGravity(17);
        text.setSingleLine(true);
        text.setEllipsize(android.text.TextUtils.TruncateAt.END);
        text.setPadding(0, dp(6.0f), 0, 0);
        vbox.addView(text, app.personal.habits.U.lp(-1, -2));
        vbox.setContentDescription(str2);
        app.personal.habits.U.tap(vbox, runnable);
        return vbox;
    }

    static android.view.View moodCard(final app.personal.habits.MainActivity mainActivity, app.personal.habits.Store.Data data, final java.time.LocalDate localDate, boolean z) {
        java.lang.String replaceFirst;
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setBackground(app.personal.habits.Glass.card(mainActivity));
        int dp = app.personal.habits.U.dp(mainActivity, 16.0f);
        vbox.setPadding(dp, app.personal.habits.U.dp(mainActivity, 14.0f), dp, app.personal.habits.U.dp(mainActivity, 14.0f));
        app.personal.habits.Mind.Mood mood = data.moods.get(localDate);
        if (mood == null) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, "How are you feeling?", 15.0f, app.personal.habits.Pal.TEXT, true);
            text.setPadding(app.personal.habits.U.dp(mainActivity, 2.0f), 0, 0, app.personal.habits.U.dp(mainActivity, 10.0f));
            vbox.addView(text);
            vbox.addView(app.personal.habits.MindDialogs.faces(mainActivity, 0, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.MindPage.6
                @Override // app.personal.habits.U.IntCb
                public void set(int i) {
                    final app.personal.habits.Mind.Mood mood2 = new app.personal.habits.Mind.Mood();
                    mood2.score = i;
                    app.personal.habits.MainActivity.this.undoable("Checked in · " + app.personal.habits.Mind.MOOD_NAMES[i - 1] + " · tap it to add tags", new java.lang.Runnable() { // from class: app.personal.habits.MindPage.6.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.setMood(app.personal.habits.MainActivity.this, localDate, mood2);
                        }
                    });
                    app.personal.habits.MindDialogs.offerLowDay(app.personal.habits.MainActivity.this, localDate, i);
                }
            }));
            return vbox;
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        int moodColor = app.personal.habits.Mind.moodColor(mood.score);
        android.widget.ImageView view = app.personal.habits.Ico.view(mainActivity, app.personal.habits.Mind.MOOD_ICONS[mood.score - 1], app.personal.habits.Pal.INK, 22);
        int dp2 = app.personal.habits.U.dp(mainActivity, 8.0f);
        view.setPadding(dp2, dp2, dp2, dp2);
        view.setBackground(app.personal.habits.U.oval(moodColor));
        view.setContentDescription("Mood: " + app.personal.habits.Mind.MOOD_NAMES[mood.score - 1]);
        hbox.addView(view, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 40.0f), app.personal.habits.U.dp(mainActivity, 40.0f)));
        android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
        vbox2.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0, 0);
        vbox2.addView(app.personal.habits.U.text(mainActivity, "Feeling " + app.personal.habits.Mind.MOOD_NAMES[mood.score - 1].toLowerCase(), 15.0f, app.personal.habits.Pal.TEXT, true));
        if (mood.tags.isEmpty()) {
            replaceFirst = mood.note.isEmpty() ? "Tap to add tags or a note" : mood.note;
        } else {
            replaceFirst = app.personal.habits.MindDialogs.moodSummary(mood).replaceFirst("^[^·]*· ", "");
        }
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, replaceFirst, 12.5f, -4273445, false);
        if (!z) {
            text2.setSingleLine(true);
            text2.setEllipsize(android.text.TextUtils.TruncateAt.END);
        }
        vbox2.addView(text2);
        hbox.addView(vbox2, app.personal.habits.U.weight(1.0f));
        int moodStreak = app.personal.habits.Mind.moodStreak(data.moods, localDate);
        if (moodStreak > 1) {
            hbox.addView(app.personal.habits.U.text(mainActivity, "\ue001 " + moodStreak, 13.0f, -4273445, false));
        }
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.MindPage.7
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.MindDialogs.mood(app.personal.habits.MainActivity.this, localDate, 0);
            }
        });
        vbox.addView(hbox);
        return vbox;
    }

    static android.view.View lowBanner(app.personal.habits.MainActivity mainActivity, app.personal.habits.Store.Data data) {
        java.lang.String str;
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setBackground(app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Glass.ACCENT, 20.0f));
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 12.0f));
        vbox.addView(app.personal.habits.U.text(mainActivity, "Low day · just the essentials", 15.0f, app.personal.habits.U.lighten(app.personal.habits.Glass.ACCENT), true));
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        boolean z = false;
        while (it.hasNext()) {
            z = it.next().essential ? true : z;
        }
        if (z) {
            str = "Only essential habits and flagged tasks are showing. Everything else is paused and streaks won't break.";
        } else {
            str = "Everything is paused and streaks won't break. To keep a couple of things on low days, turn on “Essential on low days” in a habit's editor, or flag a task.";
        }
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, str, 13.0f, app.personal.habits.Pal.TEXT, false);
        text.setLineSpacing(0.0f, 1.12f);
        text.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
        vbox.addView(text);
        return vbox;
    }

    static android.view.View reviewCard(app.personal.habits.MainActivity mainActivity, java.util.List<app.personal.habits.Review.Line> list) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setBackground(app.personal.habits.Glass.card(mainActivity));
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 12.0f));
        for (app.personal.habits.Review.Line line : list) {
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            hbox.setGravity(48);
            hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
            hbox.addView(app.personal.habits.Ico.view(mainActivity, line.icon, app.personal.habits.Glass.ACCENT, 18));
            android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
            vbox2.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0, 0);
            vbox2.addView(app.personal.habits.U.text(mainActivity, line.label, 12.0f, -4273445, true));
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, line.value, 15.0f, app.personal.habits.Pal.TEXT, false);
            text.setLineSpacing(0.0f, 1.1f);
            vbox2.addView(text);
            hbox.addView(vbox2, app.personal.habits.U.weight(1.0f));
            vbox.addView(hbox);
        }
        return vbox;
    }

    private android.view.View onThisDay(app.personal.habits.Store.Data data, final java.time.LocalDate localDate) {
        final app.personal.habits.Mind.Memory onThisDay;
        final android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(this.a);
        if (localDate.toString().equals(prefs.getString("otdHidden", "")) || (onThisDay = app.personal.habits.Mind.onThisDay(data, localDate)) == null || onThisDay.lines.isEmpty()) {
            return null;
        }
        final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setBackground(app.personal.habits.Glass.card(this.a));
        vbox.setPadding(dp(16.0f), dp(12.0f), dp(8.0f), dp(14.0f));
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        android.widget.TextView text = app.personal.habits.U.text(this.a, (onThisDay.when + " · " + onThisDay.title).toUpperCase(), 11.5f, app.personal.habits.U.lighten(onThisDay.color), true);
        text.setLetterSpacing(0.08f);
        hbox.addView(app.personal.habits.Ico.view(this.a, "history", app.personal.habits.U.lighten(onThisDay.color), 16));
        text.setPadding(dp(8.0f), 0, 0, 0);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this.a, "x", -4273445, 32, false);
        iconButton.setContentDescription("Hide for today");
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.MindPage.8
            @Override // java.lang.Runnable
            public void run() {
                prefs.edit().putString("otdHidden", localDate.toString()).apply();
                app.personal.habits.U.collapse(vbox, new java.lang.Runnable() { // from class: app.personal.habits.MindPage.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.MindPage.this.a.render();
                    }
                });
            }
        });
        hbox.addView(iconButton);
        vbox.addView(hbox);
        java.util.Iterator<java.lang.String> it = onThisDay.lines.iterator();
        while (it.hasNext()) {
            android.widget.TextView text2 = app.personal.habits.U.text(this.a, (onThisDay.lines.size() > 1 ? "• " : "") + it.next(), 15.0f, app.personal.habits.Pal.TEXT, false);
            text2.setLineSpacing(0.0f, 1.1f);
            text2.setPadding(dp(2.0f), dp(4.0f), dp(10.0f), 0);
            vbox.addView(text2);
        }
        app.personal.habits.U.tap(vbox, new java.lang.Runnable() { // from class: app.personal.habits.MindPage.9
            @Override // java.lang.Runnable
            public void run() {
                if (onThisDay.habitId != null) {
                    app.personal.habits.MindPage.this.a.detailId = onThisDay.habitId;
                    app.personal.habits.MindPage.this.a.render();
                } else if (onThisDay.title.equals("Wins jar")) {
                    app.personal.habits.MindDialogs.jar(app.personal.habits.MindPage.this.a);
                } else {
                    app.personal.habits.JournalSheets.history(app.personal.habits.MindPage.this.a);
                }
            }
        });
        return vbox;
    }
}
