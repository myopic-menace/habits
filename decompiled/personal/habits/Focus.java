package app.personal.habits;

/* loaded from: classes.dex */
final class Focus {
    static final java.lang.String ACTION_ALARM = "app.personal.habits.FOCUS_ALARM";
    static final java.lang.String ACTION_SKIP = "app.personal.habits.N_FOCUS_SKIP";
    static final java.lang.String ACTION_STOP = "app.personal.habits.N_FOCUS_STOP";
    private static final int CHIME_ID = 1179599666;
    private static final java.lang.String KEY = "focus";
    private static final int ONGOING_ID = 1179599665;
    private static final java.lang.String[] PRESET_NAMES = {"Pomodoro", "Movie", "Deep work", "Just nudge me"};
    private static final int[][] PRESETS = {new int[]{25, 5}, new int[]{20, 5}, new int[]{50, 10}, new int[]{20, 0}};

    private Focus() {
    }

    static app.personal.habits.FocusPlan plan(android.content.Context context) {
        return app.personal.habits.FocusPlan.load(app.personal.habits.Store.prefs(context).getString(KEY, ""));
    }

    private static void save(android.content.Context context, app.personal.habits.FocusPlan focusPlan) {
        app.personal.habits.Store.prefs(context).edit().putString(KEY, focusPlan.save()).putInt("focusMins", focusPlan.focus).putInt("focusBreak", focusPlan.brk).putInt("focusRounds", focusPlan.rounds).apply();
    }

    static void start(android.content.Context context, int i, int i2, int i3) {
        app.personal.habits.FocusPlan start = app.personal.habits.FocusPlan.start(i, i2, i3, java.lang.System.currentTimeMillis());
        save(context, start);
        ((android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class)).cancel(CHIME_ID);
        refresh(context, start);
    }

    static void stop(android.content.Context context) {
        app.personal.habits.FocusPlan plan = plan(context);
        plan.running = false;
        save(context, plan);
        ((android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class)).cancel(CHIME_ID);
        refresh(context, plan);
    }

    static void skip(android.content.Context context) {
        app.personal.habits.FocusPlan plan = plan(context);
        if (plan.running) {
            plan.skip(java.lang.System.currentTimeMillis());
            save(context, plan);
            ((android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class)).cancel(CHIME_ID);
            refresh(context, plan);
        }
    }

    static void onAlarm(android.content.Context context) {
        app.personal.habits.FocusPlan plan = plan(context);
        if (plan.running) {
            int advance = plan.advance(java.lang.System.currentTimeMillis());
            save(context, plan);
            if (advance != 0) {
                chime(context, plan, advance);
            }
            refresh(context, plan);
        }
    }

    static void restore(android.content.Context context) {
        app.personal.habits.FocusPlan plan = plan(context);
        if (plan.running) {
            plan.advance(java.lang.System.currentTimeMillis());
            save(context, plan);
            refresh(context, plan);
        }
    }

    private static void refresh(android.content.Context context, app.personal.habits.FocusPlan focusPlan) {
        java.lang.String str;
        android.app.AlarmManager alarmManager = (android.app.AlarmManager) context.getSystemService(android.app.AlarmManager.class);
        android.app.PendingIntent broadcast = android.app.PendingIntent.getBroadcast(context, 9, new android.content.Intent(context, (java.lang.Class<?>) app.personal.habits.ReminderReceiver.class).setAction(ACTION_ALARM), 201326592);
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
        if (!focusPlan.running) {
            alarmManager.cancel(broadcast);
            notificationManager.cancel(ONGOING_ID);
            return;
        }
        try {
            if (alarmManager.canScheduleExactAlarms()) {
                alarmManager.setExactAndAllowWhileIdle(0, focusPlan.phaseEnd(), broadcast);
            } else {
                alarmManager.setAndAllowWhileIdle(0, focusPlan.phaseEnd(), broadcast);
            }
        } catch (java.lang.SecurityException e) {
            alarmManager.setAndAllowWhileIdle(0, focusPlan.phaseEnd(), broadcast);
        }
        if (notificationManager.areNotificationsEnabled()) {
            app.personal.habits.Scheduler.ensureChannel(context);
            if (focusPlan.phase == 0) {
                str = focusPlan.brk > 0 ? "Then a " + focusPlan.brk + " min break" : "Then a nudge to get up";
            } else {
                str = "Then back to it";
            }
            notificationManager.notify(ONGOING_ID, new android.app.Notification.Builder(context, "timers").setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(app.personal.habits.Glass.ACCENT).setContentTitle(focusPlan.title()).setContentText(str).setUsesChronometer(true).setChronometerCountDown(true).setWhen(focusPlan.phaseEnd()).setShowWhen(true).setOngoing(true).setOnlyAlertOnce(true).setCategory("stopwatch").setContentIntent(app.personal.habits.Scheduler.open(context, 3, KEY)).addAction(app.personal.habits.Scheduler.button(context, focusPlan.phase == 0 ? "Skip to break" : "Skip break", app.personal.habits.Scheduler.action(context, ACTION_SKIP, KEY))).addAction(app.personal.habits.Scheduler.button(context, "Stop", app.personal.habits.Scheduler.action(context, ACTION_STOP, KEY))).build());
        }
    }

    private static void chime(android.content.Context context, app.personal.habits.FocusPlan focusPlan, int i) {
        java.lang.String str;
        java.lang.String str2;
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) context.getSystemService(android.app.NotificationManager.class);
        if (notificationManager.areNotificationsEnabled()) {
            app.personal.habits.Scheduler.ensureChannel(context);
            java.lang.String idea = idea(context);
            if (i == 3) {
                str = "Focus done · " + focusPlan.rounds + (focusPlan.rounds == 1 ? " round" : " rounds");
                str2 = "Nice work.";
            } else if (i == 1 && focusPlan.brk > 0) {
                str = "Break · " + focusPlan.brk + " min";
                str2 = idea != null ? "Get up and: " + idea : "Get up, stretch, get some water.";
            } else if (i == 1) {
                str = "Time to get up";
                str2 = idea != null ? "Quick one: " + idea : "Stretch, refill your water, move a bit.";
            } else {
                str = "Back to it";
                str2 = focusPlan.title() + " · " + focusPlan.focus + " min";
            }
            android.app.Notification.Builder contentIntent = new android.app.Notification.Builder(context, "reminders").setSmallIcon(app.personal.habits.R.drawable.ic_stat).setColor(app.personal.habits.Glass.ACCENT).setContentTitle(str).setContentText(str2).setStyle(new android.app.Notification.BigTextStyle().bigText(str2)).setAutoCancel(true).setTimeoutAfter(java.lang.Math.max(60000L, focusPlan.running ? focusPlan.phaseMs() : 600000L)).setCategory("alarm").setContentIntent(app.personal.habits.Scheduler.open(context, 3, "focusChime"));
            if (focusPlan.running) {
                contentIntent.addAction(app.personal.habits.Scheduler.button(context, "Stop", app.personal.habits.Scheduler.action(context, ACTION_STOP, KEY)));
            }
            notificationManager.notify(CHIME_ID, contentIntent.build());
        }
    }

    static java.lang.String idea(android.content.Context context) {
        try {
            app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
            java.time.LocalDate localDate = app.personal.habits.Clock.today();
            app.personal.habits.Habit.Env env = view.env();
            java.util.ArrayList arrayList = new java.util.ArrayList();
            java.util.Iterator<app.personal.habits.Todo> it = view.todos.iterator();
            while (it.hasNext()) {
                app.personal.habits.Todo next = it.next();
                if (app.personal.habits.Auto.rollable(view, next, localDate)) {
                    arrayList.add(app.personal.habits.Glyph.plain(next.title).trim());
                }
            }
            java.util.Iterator<app.personal.habits.Habit> it2 = view.habits.iterator();
            while (it2.hasNext()) {
                app.personal.habits.Habit next2 = it2.next();
                if (app.personal.habits.Auto.rollable(next2, localDate, env)) {
                    arrayList.add(app.personal.habits.Glyph.plain(next2.name).trim());
                }
            }
            arrayList.remove("");
            if (arrayList.isEmpty()) {
                return null;
            }
            return (java.lang.String) arrayList.get(new java.util.Random().nextInt(arrayList.size()));
        } catch (java.lang.RuntimeException e) {
            return null;
        }
    }

    static android.view.View banner(final app.personal.habits.MainActivity mainActivity) {
        app.personal.habits.FocusPlan plan = plan(mainActivity);
        if (!plan.running) {
            return null;
        }
        plan.advance(java.lang.System.currentTimeMillis());
        if (!plan.running) {
            return null;
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setGravity(16);
        hbox.setBackground(app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Glass.ACCENT, 20.0f));
        hbox.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 10.0f));
        hbox.addView(app.personal.habits.Ico.view(mainActivity, plan.phase == 0 ? "hourglass" : "coffee", app.personal.habits.U.lighten(app.personal.habits.Glass.ACCENT), 20));
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, plan.title(), 14.0f, app.personal.habits.Pal.TEXT, true);
        text.setPadding(app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0, 0);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        hbox.addView(countdown(mainActivity, plan, 15.0f));
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "player-stop", -4273445, 36, false);
        iconButton.setContentDescription("Stop focus timer");
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.Focus.1
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Focus.stop(app.personal.habits.MainActivity.this);
                app.personal.habits.MainActivity.this.toast("Focus timer stopped");
                app.personal.habits.MainActivity.this.render();
            }
        });
        hbox.addView(iconButton);
        hbox.setContentDescription(plan.title());
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.Focus.2
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Focus.show(app.personal.habits.MainActivity.this);
            }
        });
        return hbox;
    }

    private static android.widget.Chronometer countdown(final app.personal.habits.MainActivity mainActivity, app.personal.habits.FocusPlan focusPlan, float f) {
        android.widget.Chronometer chronometer = new android.widget.Chronometer(mainActivity);
        chronometer.setCountDown(true);
        chronometer.setBase(android.os.SystemClock.elapsedRealtime() + (focusPlan.phaseEnd() - java.lang.System.currentTimeMillis()));
        chronometer.setTextSize(f);
        chronometer.setTextColor(app.personal.habits.Pal.TEXT);
        chronometer.setTypeface(app.personal.habits.U.medium());
        chronometer.setPadding(app.personal.habits.U.dp(mainActivity, 8.0f), 0, app.personal.habits.U.dp(mainActivity, 4.0f), 0);
        chronometer.setOnChronometerTickListener(new android.widget.Chronometer.OnChronometerTickListener() { // from class: app.personal.habits.Focus.3
            boolean fired;

            @Override // android.widget.Chronometer.OnChronometerTickListener
            public void onChronometerTick(android.widget.Chronometer chronometer2) {
                if (!this.fired && android.os.SystemClock.elapsedRealtime() >= chronometer2.getBase()) {
                    this.fired = true;
                    chronometer2.stop();
                    chronometer2.postDelayed(new java.lang.Runnable() { // from class: app.personal.habits.Focus.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.MainActivity.this.render();
                        }
                    }, 1200L);
                }
            }
        });
        chronometer.start();
        return chronometer;
    }

    static void show(final app.personal.habits.MainActivity mainActivity) {
        app.personal.habits.FocusPlan plan = plan(mainActivity);
        if (plan.running) {
            plan.advance(java.lang.System.currentTimeMillis());
        }
        if (plan.running) {
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setGravity(1);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
            android.widget.Chronometer countdown = countdown(mainActivity, plan, 44.0f);
            countdown.setGravity(17);
            vbox.addView(countdown, app.personal.habits.U.lp(-1, -2));
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, app.personal.habits.FocusPlan.describe(plan.focus, plan.brk) + (plan.rounds > 0 ? " · " + plan.rounds + " rounds" : " · until you stop"), 13.0f, -4273445, false);
            text.setGravity(17);
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text, app.personal.habits.U.lp(-1, -2));
            android.app.AlertDialog[] alertDialogArr = new android.app.AlertDialog[1];
            alertDialogArr[0] = app.personal.habits.U.dialog(mainActivity).setTitle(plan.title()).setView(vbox).setPositiveButton("Close", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Stop", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Focus.5
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(android.content.DialogInterface dialogInterface, int i) {
                    app.personal.habits.Focus.stop(app.personal.habits.MainActivity.this);
                    app.personal.habits.MainActivity.this.render();
                }
            }).setNeutralButton(plan.phase == 0 ? "Skip to break" : "Skip break", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Focus.4
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(android.content.DialogInterface dialogInterface, int i) {
                    app.personal.habits.Focus.skip(app.personal.habits.MainActivity.this);
                    app.personal.habits.MainActivity.this.render();
                }
            }).create();
            app.personal.habits.U.glassDialog(mainActivity, alertDialogArr[0]);
            alertDialogArr[0].show();
            return;
        }
        android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(mainActivity);
        final int[] iArr = {prefs.getInt("focusMins", 25), prefs.getInt("focusBreak", 5), prefs.getInt("focusRounds", 0)};
        android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
        vbox2.setPadding(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "Keeps running with the app closed. You'll get a buzz when it's time for a break, with a quick task from your list to do.", 13.0f, -4273445, false);
        text2.setLineSpacing(0.0f, 1.12f);
        vbox2.addView(text2);
        final android.widget.LinearLayout vbox3 = app.personal.habits.U.vbox(mainActivity);
        vbox3.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
        vbox2.addView(vbox3);
        final android.widget.LinearLayout vbox4 = app.personal.habits.U.vbox(mainActivity);
        vbox2.addView(vbox4);
        final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "", 13.0f, app.personal.habits.Pal.SECOND, false);
        text3.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
        vbox2.addView(text3);
        final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
        runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.Focus.6
            @Override // java.lang.Runnable
            public void run() {
                java.lang.String str;
                vbox3.removeAllViews();
                android.widget.LinearLayout linearLayout = null;
                int i = 0;
                while (i < app.personal.habits.Focus.PRESETS.length) {
                    if (i % 2 == 0) {
                        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
                        hbox.setPadding(0, i == 0 ? 0 : app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
                        vbox3.addView(hbox);
                        linearLayout = hbox;
                    }
                    final int[] iArr2 = app.personal.habits.Focus.PRESETS[i];
                    android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, app.personal.habits.Focus.PRESET_NAMES[i] + " · " + (iArr2[1] == 0 ? "every " + iArr2[0] : iArr2[0] + "/" + iArr2[1]), iArr[0] == iArr2[0] && iArr[1] == iArr2[1], app.personal.habits.Glass.ACCENT);
                    chip.setGravity(17);
                    app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.Focus.6.1
                        @Override // java.lang.Runnable
                        public void run() {
                            iArr[0] = iArr2[0];
                            iArr[1] = iArr2[1];
                            runnableArr[0].run();
                        }
                    });
                    android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
                    if (i % 2 == 1) {
                        weight.leftMargin = app.personal.habits.U.dp(mainActivity, 8.0f);
                    }
                    linearLayout.addView(chip, weight);
                    i++;
                }
                vbox4.removeAllViews();
                vbox4.addView(app.personal.habits.Focus.stepRow(mainActivity, iArr[1] == 0 ? "Nudge every (min)" : "Focus (min)", iArr[0], 1, 120, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.Focus.6.2
                    @Override // app.personal.habits.U.IntCb
                    public void set(int i2) {
                        iArr[0] = i2;
                        runnableArr[0].run();
                    }
                }));
                vbox4.addView(app.personal.habits.Focus.stepRow(mainActivity, "Break (min, 0 = just a nudge)", iArr[1], 0, 30, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.Focus.6.3
                    @Override // app.personal.habits.U.IntCb
                    public void set(int i2) {
                        iArr[1] = i2;
                        runnableArr[0].run();
                    }
                }));
                vbox4.addView(app.personal.habits.Focus.stepRow(mainActivity, "Rounds (0 = until you stop)", iArr[2], 0, 12, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.Focus.6.4
                    @Override // app.personal.habits.U.IntCb
                    public void set(int i2) {
                        iArr[2] = i2;
                        runnableArr[0].run();
                    }
                }));
                android.widget.TextView textView = text3;
                java.lang.StringBuilder append = new java.lang.StringBuilder().append(java.lang.Character.toUpperCase(app.personal.habits.FocusPlan.describe(iArr[0], iArr[1]).charAt(0))).append(app.personal.habits.FocusPlan.describe(iArr[0], iArr[1]).substring(1));
                if (iArr[2] > 0) {
                    str = ", " + iArr[2] + (iArr[2] == 1 ? " round." : " rounds.");
                } else {
                    str = ", until you stop.";
                }
                textView.setText(append.append(str).toString());
            }
        };
        runnableArr[0].run();
        android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle("Focus timer").setView(vbox2).setPositiveButton("Start", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.Focus.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i) {
                app.personal.habits.Focus.start(app.personal.habits.MainActivity.this, iArr[0], iArr[1], iArr[2]);
                app.personal.habits.MainActivity.this.toast("Focus timer started · " + app.personal.habits.FocusPlan.describe(iArr[0], iArr[1]));
                app.personal.habits.MainActivity.this.render();
            }
        }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
        app.personal.habits.U.glassDialog(mainActivity, create);
        create.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static android.view.View stepRow(app.personal.habits.MainActivity mainActivity, java.lang.String str, int i, int i2, int i3, app.personal.habits.U.IntCb intCb) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setGravity(16);
        hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
        hbox.addView(app.personal.habits.U.text(mainActivity, str, 14.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
        hbox.addView(app.personal.habits.U.stepper(mainActivity, mainActivity.th, i, i2, i3, intCb));
        return hbox;
    }
}
