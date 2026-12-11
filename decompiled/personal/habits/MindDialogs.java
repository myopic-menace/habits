package app.personal.habits;

/* loaded from: classes.dex */
final class MindDialogs {
    private static final android.view.ViewGroup.LayoutParams WRAP = new android.view.ViewGroup.LayoutParams(-2, -2);
    private static final java.util.Random RND = new java.util.Random();

    private MindDialogs() {
    }

    static android.widget.LinearLayout faces(android.content.Context context, int i, final app.personal.habits.U.IntCb intCb) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(context);
        final int i2 = 1;
        while (i2 <= 5) {
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(context);
            vbox.setGravity(1);
            int moodColor = app.personal.habits.Mind.moodColor(i2);
            boolean z = i == i2;
            android.widget.ImageView view = app.personal.habits.Ico.view(context, app.personal.habits.Mind.MOOD_ICONS[i2 - 1], z ? app.personal.habits.Pal.INK : moodColor, 26);
            int dp = app.personal.habits.U.dp(context, 9.0f);
            view.setPadding(dp, dp, dp, dp);
            view.setBackground(z ? app.personal.habits.U.oval(moodColor) : app.personal.habits.Glass.pill(context, app.personal.habits.Ring.alpha(moodColor, 28), app.personal.habits.Ring.alpha(moodColor, 85), 30.0f));
            vbox.addView(view, app.personal.habits.U.lp(app.personal.habits.U.dp(context, 46.0f), app.personal.habits.U.dp(context, 46.0f)));
            java.lang.String str = app.personal.habits.Mind.MOOD_NAMES[i2 - 1];
            if (!z) {
                moodColor = -4273445;
            }
            android.widget.TextView text = app.personal.habits.U.text(context, str, 11.0f, moodColor, z);
            text.setPadding(0, app.personal.habits.U.dp(context, 4.0f), 0, 0);
            vbox.addView(text);
            app.personal.habits.U.tap(vbox, new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.U.IntCb.this.set(i2);
                }
            });
            hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
            i2++;
        }
        return hbox;
    }

    static void mood(final app.personal.habits.MainActivity mainActivity, final java.time.LocalDate localDate, int i) {
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.Mind.Mood mood = view.moods.get(localDate);
        final app.personal.habits.Mind.Mood copy = mood != null ? mood.copy() : new app.personal.habits.Mind.Mood();
        if (i > 0) {
            copy.score = i;
        } else if (mood == null) {
            copy.score = 0;
        }
        java.util.LinkedHashSet linkedHashSet = new java.util.LinkedHashSet();
        for (java.lang.String str : app.personal.habits.Mind.DEFAULT_TAGS) {
            linkedHashSet.add(str);
        }
        linkedHashSet.addAll(view.moodTags);
        linkedHashSet.addAll(copy.tags);
        android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
        scrollView.addView(vbox);
        android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
        vbox.addView(vbox2);
        vbox.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "What's going on?"));
        app.personal.habits.Flow flow = new app.personal.habits.Flow(mainActivity, app.personal.habits.U.dp(mainActivity, 8.0f));
        vbox.addView(flow);
        vbox.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "Note"));
        final android.widget.EditText editText = new android.widget.EditText(mainActivity);
        editText.setHint("Optional");
        editText.setInputType(147457);
        editText.setText(copy.note);
        vbox.addView(editText);
        java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
        runnableArr[0] = new app.personal.habits.MindDialogs.AnonymousClass2(vbox2, mainActivity, copy, runnableArr, flow, linkedHashSet);
        runnableArr[0].run();
        android.app.AlertDialog.Builder negativeButton = app.personal.habits.U.dialog(mainActivity).setTitle(localDate.equals(app.personal.habits.Clock.today()) ? "How are you feeling?" : "Mood · " + localDate.format(java.time.format.DateTimeFormatter.ofPattern("EEE, MMM d"))).setView(scrollView).setPositiveButton("Save", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null);
        if (mood != null) {
            negativeButton.setNeutralButton("Clear", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.MindDialogs.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(android.content.DialogInterface dialogInterface, int i2) {
                    app.personal.habits.MainActivity.this.undoable("Check-in cleared", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.setMood(app.personal.habits.MainActivity.this, localDate, null);
                        }
                    });
                }
            });
        }
        final android.app.AlertDialog create = negativeButton.create();
        create.show();
        create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.MindDialogs.4
            @Override // android.view.View.OnClickListener
            public void onClick(android.view.View view2) {
                if (app.personal.habits.Mind.Mood.this.score < 1) {
                    mainActivity.toast("Pick a face first");
                    return;
                }
                app.personal.habits.Mind.Mood.this.note = editText.getText().toString().trim();
                create.dismiss();
                mainActivity.undoable("Checked in · " + app.personal.habits.Mind.MOOD_NAMES[app.personal.habits.Mind.Mood.this.score - 1], new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.4.1
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Actions.setMood(mainActivity, localDate, app.personal.habits.Mind.Mood.this);
                    }
                });
                app.personal.habits.MindDialogs.offerLowDay(mainActivity, localDate, app.personal.habits.Mind.Mood.this.score);
            }
        });
    }

    /* renamed from: app.personal.habits.MindDialogs$2, reason: invalid class name */
    class AnonymousClass2 implements java.lang.Runnable {
        final /* synthetic */ app.personal.habits.MainActivity val$a;
        final /* synthetic */ java.util.LinkedHashSet val$allTags;
        final /* synthetic */ java.lang.Runnable[] val$draw;
        final /* synthetic */ android.widget.LinearLayout val$faceHolder;
        final /* synthetic */ app.personal.habits.Mind.Mood val$m;
        final /* synthetic */ app.personal.habits.Flow val$tags;

        AnonymousClass2(android.widget.LinearLayout linearLayout, app.personal.habits.MainActivity mainActivity, app.personal.habits.Mind.Mood mood, java.lang.Runnable[] runnableArr, app.personal.habits.Flow flow, java.util.LinkedHashSet linkedHashSet) {
            this.val$faceHolder = linearLayout;
            this.val$a = mainActivity;
            this.val$m = mood;
            this.val$draw = runnableArr;
            this.val$tags = flow;
            this.val$allTags = linkedHashSet;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.val$faceHolder.removeAllViews();
            this.val$faceHolder.addView(app.personal.habits.MindDialogs.faces(this.val$a, this.val$m.score, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.MindDialogs.2.1
                @Override // app.personal.habits.U.IntCb
                public void set(int i) {
                    app.personal.habits.MindDialogs.AnonymousClass2.this.val$m.score = i;
                    app.personal.habits.MindDialogs.AnonymousClass2.this.val$faceHolder.performHapticFeedback(4);
                    app.personal.habits.MindDialogs.AnonymousClass2.this.val$draw[0].run();
                }
            }));
            this.val$tags.removeAllViews();
            java.util.Iterator it = this.val$allTags.iterator();
            while (it.hasNext()) {
                final java.lang.String str = (java.lang.String) it.next();
                android.widget.TextView chip = app.personal.habits.U.chip(this.val$a, this.val$a.th, str, this.val$m.tags.contains(str), app.personal.habits.Glass.ACCENT);
                app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!app.personal.habits.MindDialogs.AnonymousClass2.this.val$m.tags.remove(str)) {
                            app.personal.habits.MindDialogs.AnonymousClass2.this.val$m.tags.add(str);
                        }
                        app.personal.habits.MindDialogs.AnonymousClass2.this.val$draw[0].run();
                    }
                });
                this.val$tags.addView(chip, new android.view.ViewGroup.LayoutParams(app.personal.habits.MindDialogs.WRAP));
            }
            android.widget.TextView chip2 = app.personal.habits.U.chip(this.val$a, this.val$a.th, "+ Tag", false, app.personal.habits.Glass.ACCENT);
            chip2.setTextColor(app.personal.habits.Glass.ACCENT);
            app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.2.3
                @Override // java.lang.Runnable
                public void run() {
                    final android.widget.EditText editText = new android.widget.EditText(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a);
                    editText.setSingleLine(true);
                    editText.setHint("e.g. Headache, Date night");
                    editText.setInputType(16385);
                    android.widget.LinearLayout vbox = app.personal.habits.U.vbox(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a);
                    vbox.setPadding(app.personal.habits.U.dp(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a, 22.0f), app.personal.habits.U.dp(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a, 4.0f), app.personal.habits.U.dp(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a, 22.0f), 0);
                    vbox.addView(editText);
                    android.app.AlertDialog create = app.personal.habits.U.dialog(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a).setTitle("New tag").setView(vbox).setPositiveButton("Add", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.MindDialogs.2.3.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(android.content.DialogInterface dialogInterface, int i) {
                            java.lang.String trim = editText.getText().toString().trim();
                            if (!trim.isEmpty()) {
                                app.personal.habits.MindDialogs.AnonymousClass2.this.val$allTags.add(trim);
                                app.personal.habits.MindDialogs.AnonymousClass2.this.val$m.tags.add(trim);
                                app.personal.habits.Actions.addMoodTag(app.personal.habits.MindDialogs.AnonymousClass2.this.val$a, trim);
                                app.personal.habits.MindDialogs.AnonymousClass2.this.val$draw[0].run();
                            }
                        }
                    }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
                    if (create.getWindow() != null) {
                        create.getWindow().setSoftInputMode(4);
                    }
                    create.show();
                }
            });
            this.val$tags.addView(chip2, new android.view.ViewGroup.LayoutParams(app.personal.habits.MindDialogs.WRAP));
        }
    }

    static void offerLowDay(final app.personal.habits.MainActivity mainActivity, final java.time.LocalDate localDate, int i) {
        if (i <= 2 && localDate.equals(app.personal.habits.Clock.today()) && !app.personal.habits.Store.view(mainActivity).lowDays.contains(localDate)) {
            android.content.SharedPreferences prefs = app.personal.habits.Store.prefs(mainActivity);
            if (!localDate.toString().equals(prefs.getString("lowOffered", ""))) {
                prefs.edit().putString("lowOffered", localDate.toString()).apply();
                mainActivity.confirm("Rough one. Make today a low day?", "Only essential habits and flagged tasks stay on Today. Everything else pauses, and no streaks break. You can turn it off any time.", "Make it a low day", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.5
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.MainActivity.this.undoable("Low day · just the essentials", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.5.1
                            @Override // java.lang.Runnable
                            public void run() {
                                app.personal.habits.Actions.setLowDay(app.personal.habits.MainActivity.this, localDate, true);
                            }
                        });
                    }
                });
            }
        }
    }

    static void addWin(final app.personal.habits.MainActivity mainActivity) {
        final android.widget.EditText editText = new android.widget.EditText(mainActivity);
        editText.setHint("e.g. Finished the forms, cat slept on me");
        editText.setInputType(147457);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), 0);
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Small wins count. So do kind things people said.", 13.0f, -4273445, false);
        text.setPadding(0, 0, 0, app.personal.habits.U.dp(mainActivity, 6.0f));
        vbox.addView(text);
        vbox.addView(editText);
        final android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle("Add a win").setView(vbox).setPositiveButton("Into the jar", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
        if (create.getWindow() != null) {
            create.getWindow().setSoftInputMode(4);
        }
        create.show();
        create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.MindDialogs.6
            @Override // android.view.View.OnClickListener
            public void onClick(android.view.View view) {
                final java.lang.String trim = editText.getText().toString().trim();
                if (trim.isEmpty()) {
                    mainActivity.toast("Write the win first");
                    return;
                }
                view.performHapticFeedback(16);
                create.dismiss();
                mainActivity.undoable("Win added to the jar", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.6.1
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Actions.addWin(mainActivity, trim, app.personal.habits.Clock.today());
                    }
                });
            }
        });
    }

    static void jar(final app.personal.habits.MainActivity mainActivity) {
        final java.util.ArrayList arrayList = new java.util.ArrayList(app.personal.habits.Store.view(mainActivity).wins);
        final java.time.LocalDate localDate = app.personal.habits.Clock.today();
        android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
        scrollView.addView(vbox);
        if (arrayList.isEmpty()) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, "The jar is empty. Add small wins as they happen — finished something, someone said something kind, a good moment. On a rough day, come back and pull one out.", 14.0f, -4273445, false);
            text.setLineSpacing(0.0f, 1.15f);
            vbox.addView(text);
        } else {
            final android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
            vbox2.setBackground(app.personal.habits.Glass.selected(mainActivity, app.personal.habits.Pal.PERI, 20.0f));
            vbox2.setPadding(app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 16.0f));
            final android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "", 11.5f, app.personal.habits.Pal.PERI, true);
            text2.setLetterSpacing(0.08f);
            final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "", 20.0f, app.personal.habits.Pal.TEXT, false);
            text3.setTypeface(app.personal.habits.U.light());
            text3.setLineSpacing(0.0f, 1.1f);
            text3.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox2.addView(text2);
            vbox2.addView(text3);
            vbox.addView(vbox2);
            final int[] iArr = {-1};
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.7
                @Override // java.lang.Runnable
                public void run() {
                    int nextInt = app.personal.habits.MindDialogs.RND.nextInt(arrayList.size());
                    if (arrayList.size() > 1 && nextInt == iArr[0]) {
                        nextInt = (nextInt + 1) % arrayList.size();
                    }
                    iArr[0] = nextInt;
                    app.personal.habits.Mind.Win win = (app.personal.habits.Mind.Win) arrayList.get(nextInt);
                    text2.setText(app.personal.habits.U.date(win.date, localDate).toUpperCase());
                    text3.setText(win.text);
                }
            };
            runnable.run();
            android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, "Pull another", false, app.personal.habits.Pal.PERI);
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.8
                @Override // java.lang.Runnable
                public void run() {
                    runnable.run();
                    vbox2.animate().cancel();
                    vbox2.setScaleX(0.96f);
                    vbox2.setScaleY(0.96f);
                    vbox2.animate().scaleX(1.0f).scaleY(1.0f).setDuration(220L).start();
                }
            });
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            hbox.addView(chip);
            vbox.addView(hbox);
            vbox.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "All wins · " + arrayList.size()));
            java.util.ArrayList<app.personal.habits.Mind.Win> arrayList2 = new java.util.ArrayList(arrayList);
            java.util.Collections.reverse(arrayList2);
            for (app.personal.habits.Mind.Win win : arrayList2) {
                android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
                hbox2.setGravity(48);
                hbox2.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, app.personal.habits.U.dp(mainActivity, 6.0f));
                hbox2.addView(app.personal.habits.U.text(mainActivity, win.date.format(java.time.format.DateTimeFormatter.ofPattern("MMM d")), 12.0f, -4273445, false), app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 54.0f), -2));
                hbox2.addView(app.personal.habits.U.text(mainActivity, win.text, 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
                app.personal.habits.U.hold(hbox2, new app.personal.habits.MindDialogs.AnonymousClass9(mainActivity, win));
                vbox.addView(hbox2);
            }
        }
        app.personal.habits.U.dialog(mainActivity).setTitle("Wins jar").setView(scrollView).setPositiveButton("Close", (android.content.DialogInterface.OnClickListener) null).setNeutralButton("+ Add a win", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.MindDialogs.10
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i) {
                app.personal.habits.MindDialogs.addWin(app.personal.habits.MainActivity.this);
            }
        }).show();
    }

    /* renamed from: app.personal.habits.MindDialogs$9, reason: invalid class name */
    class AnonymousClass9 implements java.lang.Runnable {
        final /* synthetic */ app.personal.habits.MainActivity val$a;
        final /* synthetic */ app.personal.habits.Mind.Win val$w;

        AnonymousClass9(app.personal.habits.MainActivity mainActivity, app.personal.habits.Mind.Win win) {
            this.val$a = mainActivity;
            this.val$w = win;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.val$a.confirm("Remove this win?", this.val$w.text, "Remove", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.9.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MindDialogs.AnonymousClass9.this.val$a.undoable("Win removed", new java.lang.Runnable() { // from class: app.personal.habits.MindDialogs.9.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.deleteWin(app.personal.habits.MindDialogs.AnonymousClass9.this.val$a, app.personal.habits.MindDialogs.AnonymousClass9.this.val$w.id);
                        }
                    });
                }
            });
        }
    }

    static void insights(app.personal.habits.MainActivity mainActivity) {
        android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
        scrollView.addView(vbox);
        insightsInto(mainActivity, vbox, app.personal.habits.Store.view(mainActivity));
        app.personal.habits.U.dialog(mainActivity).setTitle("Mood insights").setView(scrollView).setPositiveButton("Close", (android.content.DialogInterface.OnClickListener) null).show();
    }

    static void insightsInto(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        java.lang.String str;
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> treeMap = data.moods;
        if (treeMap.isEmpty()) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Check in with a mood each day — one tap is enough. After a couple of weeks this shows how your mood moves and what tends to go with better days.", 14.0f, -4273445, false);
            text.setLineSpacing(0.0f, 1.15f);
            linearLayout.addView(text);
            return;
        }
        double average = app.personal.habits.Mind.average(treeMap, localDate.minusDays(6L), localDate);
        double average2 = app.personal.habits.Mind.average(treeMap, localDate.minusDays(13L), localDate.minusDays(7L));
        double average3 = app.personal.habits.Mind.average(treeMap, localDate.minusDays(29L), localDate);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.addView(tile(mainActivity, "This week", average), tileLp(mainActivity, true));
        hbox.addView(tile(mainActivity, "Last week", average2), tileLp(mainActivity, false));
        hbox.addView(tile(mainActivity, "30 days", average3), tileLp(mainActivity, false));
        linearLayout.addView(hbox);
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "Check-in streak: " + app.personal.habits.Mind.moodStreak(treeMap, localDate) + " days · " + treeMap.size() + " check-ins total", 12.0f, -4273445, false);
        text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
        linearLayout.addView(text2);
        linearLayout.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "Last 30 days"));
        linearLayout.addView(new app.personal.habits.MindDialogs.Chart(mainActivity, treeMap, localDate), app.personal.habits.U.lp(-1, app.personal.habits.U.dp(mainActivity, 120.0f)));
        linearLayout.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "Patterns"));
        java.util.List<app.personal.habits.Mind.Insight> insights = app.personal.habits.Mind.insights(data, localDate);
        if (insights.isEmpty()) {
            if (treeMap.size() < 8) {
                str = "Keep checking in. Patterns show up after about 8 days of check-ins, once there are a few days with and without each habit or tag.";
            } else {
                str = "Nothing stands out yet. Tags help — note sleep, exercise, drill, gaming and so on.";
            }
            android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, str, 14.0f, -4273445, false);
            text3.setLineSpacing(0.0f, 1.15f);
            linearLayout.addView(text3);
            return;
        }
        for (app.personal.habits.Mind.Insight insight : insights) {
            android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
            hbox2.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 12.0f));
            hbox2.setBackground(app.personal.habits.Glass.card(mainActivity, 16.0f));
            hbox2.addView(app.personal.habits.Ico.view(mainActivity, insight.diff > 0.0d ? "trending-up" : "trending-down", insight.diff > 0.0d ? app.personal.habits.Mind.moodColor(5) : app.personal.habits.Mind.moodColor(1), 20));
            android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, insight.text, 14.5f, app.personal.habits.Pal.TEXT, false);
            text4.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0, 0);
            hbox2.addView(text4, app.personal.habits.U.weight(1.0f));
            linearLayout.addView(hbox2, app.personal.habits.U.margins(-1, -2, 0, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f)));
        }
        android.widget.TextView text5 = app.personal.habits.U.text(mainActivity, "Patterns, not proof — they're from your own check-ins, on a 1–5 scale.", 12.0f, -4273445, false);
        text5.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
        linearLayout.addView(text5);
    }

    private static android.widget.LinearLayout.LayoutParams tileLp(android.content.Context context, boolean z) {
        android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
        if (!z) {
            weight.leftMargin = app.personal.habits.U.dp(context, 8.0f);
        }
        return weight;
    }

    private static android.view.View tile(android.content.Context context, java.lang.String str, double d) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(context);
        vbox.setBackground(app.personal.habits.Glass.card(context, 16.0f));
        vbox.setPadding(app.personal.habits.U.dp(context, 12.0f), app.personal.habits.U.dp(context, 10.0f), app.personal.habits.U.dp(context, 12.0f), app.personal.habits.U.dp(context, 10.0f));
        android.widget.TextView text = app.personal.habits.U.text(context, java.lang.Double.isNaN(d) ? "—" : java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(d)), 22.0f, java.lang.Double.isNaN(d) ? -4273445 : app.personal.habits.Mind.moodColor((int) java.lang.Math.round(d)), false);
        text.setTypeface(app.personal.habits.U.light());
        vbox.addView(text);
        vbox.addView(app.personal.habits.U.text(context, str, 11.5f, -4273445, false));
        return vbox;
    }

    static final class Chart extends android.view.View {
        private final java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> moods;
        private final android.graphics.Paint p;
        private final android.graphics.RectF r;
        private final java.time.LocalDate today;

        Chart(android.content.Context context, java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> treeMap, java.time.LocalDate localDate) {
            super(context);
            this.p = new android.graphics.Paint(1);
            this.r = new android.graphics.RectF();
            this.moods = treeMap;
            this.today = localDate;
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = width / 30.0f;
            float f2 = f * 0.62f;
            float f3 = f2 / 2.0f;
            this.p.setColor(785641463);
            int i = 1;
            while (true) {
                int i2 = i;
                if (i2 > 5) {
                    break;
                }
                float f4 = height - (((height - f3) * i2) / 5.0f);
                canvas.drawRect(0.0f, f4 - 0.5f, width, f4 + 0.5f, this.p);
                i = i2 + 1;
            }
            int i3 = 0;
            while (true) {
                int i4 = i3;
                if (i4 < 30) {
                    app.personal.habits.Mind.Mood mood = this.moods.get(this.today.minusDays(29 - i4));
                    float f5 = (i4 * f) + (f / 2.0f);
                    if (mood == null) {
                        this.p.setColor(1727067386);
                        canvas.drawCircle(f5, height - f3, 0.35f * f3, this.p);
                    } else {
                        this.p.setColor(app.personal.habits.Mind.moodColor(mood.score));
                        this.r.set(f5 - (f2 / 2.0f), height - (((height - f3) * mood.score) / 5.0f), f5 + (f2 / 2.0f), height);
                        canvas.drawRoundRect(this.r, f3, f3, this.p);
                    }
                    i3 = i4 + 1;
                } else {
                    return;
                }
            }
        }
    }

    static java.lang.String moodSummary(app.personal.habits.Mind.Mood mood) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(app.personal.habits.Mind.MOOD_NAMES[mood.score - 1]);
        int i = 0;
        java.util.Iterator<java.lang.String> it = mood.tags.iterator();
        do {
            int i2 = i;
            if (!it.hasNext()) {
                break;
            }
            sb.append(i2 == 0 ? " · " : ", ").append(it.next());
            i = i2 + 1;
        } while (i != 3);
        if (mood.tags.size() > 3) {
            sb.append(" +").append(mood.tags.size() - 3);
        }
        return sb.toString();
    }
}
