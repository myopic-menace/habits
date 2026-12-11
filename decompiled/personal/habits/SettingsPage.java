package app.personal.habits;

/* loaded from: classes.dex */
final class SettingsPage {
    private final app.personal.habits.MainActivity a;

    SettingsPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    private int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        linearLayout.addView(app.personal.habits.U.header(this.a, "palette", "Accent", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section = section(linearLayout);
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= app.personal.habits.Glass.ACCENTS.length) {
                break;
            }
            final java.lang.String str = app.personal.habits.Glass.ACCENTS[i2];
            int accentColor = app.personal.habits.Glass.accentColor(this.a, str);
            boolean equals = str.equals(data.accent);
            android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(this.a);
            hbox2.setPadding(dp(12.0f), dp(8.0f), dp(14.0f), dp(8.0f));
            hbox2.setBackground(equals ? app.personal.habits.Glass.selected(this.a, accentColor, 20.0f) : app.personal.habits.Glass.pill(this.a, -787540439, 701755383, 20.0f));
            android.view.View view = new android.view.View(this.a);
            view.setBackground(app.personal.habits.U.oval(accentColor));
            hbox2.addView(view, app.personal.habits.U.lp(dp(14.0f), dp(14.0f)));
            android.widget.TextView text = app.personal.habits.U.text(this.a, app.personal.habits.Glass.ACCENT_NAMES[i2], 14.0f, equals ? app.personal.habits.U.lighten(accentColor) : app.personal.habits.Pal.TEXT, true);
            text.setPadding(dp(8.0f), 0, 0, 0);
            hbox2.addView(text);
            app.personal.habits.U.tap(hbox2, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.SettingsPage.this.a);
                    if (!str.equals(load.accent)) {
                        load.accent = str;
                        app.personal.habits.Store.save(app.personal.habits.SettingsPage.this.a, load);
                        app.personal.habits.Glass.init(app.personal.habits.SettingsPage.this.a);
                        app.personal.habits.Actions.changed(app.personal.habits.SettingsPage.this.a);
                        app.personal.habits.Shortcuts.update(app.personal.habits.SettingsPage.this.a);
                        app.personal.habits.SettingsPage.this.a.recreate();
                    }
                }
            });
            hbox.addView(hbox2, app.personal.habits.U.margins(-2, -2, 0, 0, dp(8.0f), 0));
            i = i2 + 1;
        }
        horizontalScrollView.addView(hbox);
        section.addView(horizontalScrollView);
        section.addView(note("Colors the app, dialogs and widgets. Habit and list colors stay as you set them."));
        linearLayout.addView(app.personal.habits.U.header(this.a, "cloud-upload", "Auto-backup", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section2 = section(linearLayout);
        java.lang.String folderName = app.personal.habits.AutoBackup.folderName(this.a);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        if (folderName == null) {
            section2.addView(line("folder-off", "Off", "Back up every night to a folder you choose, keeping the last 14 days. Pick a folder that survives reinstalling, like Documents."));
            section2.addView(buttons(button("Choose folder", true, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.2
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.SettingsPage.this.a.onMenu(13);
                }
            })));
        } else {
            long lastBackup = app.personal.habits.AutoBackup.lastBackup(this.a);
            java.lang.String str2 = lastBackup == 0 ? "not yet" : app.personal.habits.U.date(app.personal.habits.Actions.dateOf(lastBackup), localDate).toLowerCase() + " at " + java.time.Instant.ofEpochMilli(lastBackup).atZone(java.time.ZoneId.systemDefault()).toLocalTime().format(java.time.format.DateTimeFormatter.ofPattern(android.text.format.DateFormat.is24HourFormat(this.a) ? "H:mm" : "h:mm a"));
            java.lang.String lastError = app.personal.habits.AutoBackup.lastError(this.a);
            section2.addView(line("folder", "Daily to " + folderName, (lastError != null ? "\ue00a " + lastError + "\n" : "") + "Last backup: " + str2 + " · keeps 14"));
            section2.addView(buttons(button("Back up now", true, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.3
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.SettingsPage.this.a.toast("Backing up…");
                    app.personal.habits.AutoBackup.runNow(app.personal.habits.SettingsPage.this.a, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.SettingsPage.this.a.toast(app.personal.habits.AutoBackup.lastError(app.personal.habits.SettingsPage.this.a) == null ? "Backed up" : "Backup failed");
                            app.personal.habits.SettingsPage.this.a.render();
                        }
                    });
                }
            }), button("Change folder", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.4
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.SettingsPage.this.a.onMenu(13);
                }
            }), button("Turn off", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.5
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.AutoBackup.turnOff(app.personal.habits.SettingsPage.this.a);
                    app.personal.habits.SettingsPage.this.a.render();
                }
            })));
        }
        linearLayout.addView(app.personal.habits.U.header(this.a, "markdown", "Journal file for Obsidian", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section3 = section(linearLayout);
        java.lang.String folderName2 = app.personal.habits.Obsidian.folderName(this.a);
        if (folderName2 == null) {
            section3.addView(line("file-text", "Off", "Keeps one Markdown file, \"Habits Journal.md\", in a folder you pick (like your Obsidian vault). Each day adds a section: mood, gratitude, the wind-down, habits and what you checked off. It keeps growing until you start it over, so you can hand the whole thing to an AI for advice."));
            section3.addView(buttons(button("Choose folder", true, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.6
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.SettingsPage.this.a.onMenu(14);
                }
            })));
        } else {
            long lastExport = app.personal.habits.Obsidian.lastExport(this.a);
            java.lang.String lastError2 = app.personal.habits.Obsidian.lastError(this.a);
            java.time.LocalDate since = app.personal.habits.Obsidian.since(this.a);
            section3.addView(line("file-text", "Habits Journal.md", (lastError2 != null ? "\ue00a " + lastError2 + "\n" : "") + "In " + folderName2 + " · updated " + (lastExport == 0 ? "not yet" : app.personal.habits.U.date(app.personal.habits.Clock.dateOf(lastExport), localDate).toLowerCase()) + (since != null ? " · since " + app.personal.habits.U.date(since, localDate) : " · all history") + "\nUpdates when you finish the wind-down, when you close the app, and overnight."));
            section3.addView(buttons(button("Update now", true, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.7
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Obsidian.exportNow(app.personal.habits.SettingsPage.this.a, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.7.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.SettingsPage.this.a.toast(app.personal.habits.Obsidian.lastError(app.personal.habits.SettingsPage.this.a) == null ? "Journal file updated" : "Couldn't write the file");
                            app.personal.habits.SettingsPage.this.a.render();
                        }
                    });
                }
            }), button("Start over", false, new app.personal.habits.SettingsPage.AnonymousClass8()), button("Rebuild with all history", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.9
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Obsidian.allHistory(app.personal.habits.SettingsPage.this.a, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.9.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.SettingsPage.this.a.toast("Rebuilt from everything in the app");
                            app.personal.habits.SettingsPage.this.a.render();
                        }
                    });
                }
            }), button("Change folder", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.10
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.SettingsPage.this.a.onMenu(14);
                }
            }), button("Turn off", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.11
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Obsidian.turnOff(app.personal.habits.SettingsPage.this.a);
                    app.personal.habits.SettingsPage.this.a.render();
                }
            })));
        }
        linearLayout.addView(app.personal.habits.U.header(this.a, "moon", "When a new day starts", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section4 = section(linearLayout);
        section4.addView(note("Checking something off before this time still counts for the day before, so a late-night wind-down or habit lands on the right day."));
        android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(this.a);
        hbox3.setPadding(0, dp(10.0f), 0, 0);
        int[] iArr = {0, 120, 180, 240, 300};
        int length = iArr.length;
        for (int i3 = 0; i3 < length; i3++) {
            final int i4 = iArr[i3];
            android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, i4 == 0 ? "Midnight" : app.personal.habits.U.time(this.a, i4), data.dayStart == i4, app.personal.habits.Glass.ACCENT);
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.12
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.setDayStart(app.personal.habits.SettingsPage.this.a, i4);
                    app.personal.habits.SettingsPage.this.a.changed();
                }
            });
            hbox3.addView(chip, app.personal.habits.U.margins(-2, -2, 0, 0, dp(8.0f), 0));
        }
        android.widget.HorizontalScrollView horizontalScrollView2 = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView2.setHorizontalScrollBarEnabled(false);
        horizontalScrollView2.addView(hbox3);
        section4.addView(horizontalScrollView2);
        linearLayout.addView(app.personal.habits.U.header(this.a, "military-rank", "Drill days", null, app.personal.habits.Glass.ACCENT));
        drills(section(linearLayout), data, localDate);
        linearLayout.addView(app.personal.habits.U.header(this.a, "calendar", "Habits", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section5 = section(linearLayout);
        android.widget.LinearLayout hbox4 = app.personal.habits.U.hbox(this.a);
        hbox4.addView(app.personal.habits.U.text(this.a, "Weeks start on", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
        android.widget.TextView chip2 = app.personal.habits.U.chip(this.a, this.a.th, "Sunday", data.weekStart == java.time.DayOfWeek.SUNDAY, app.personal.habits.Glass.ACCENT);
        android.widget.TextView chip3 = app.personal.habits.U.chip(this.a, this.a.th, "Monday", data.weekStart == java.time.DayOfWeek.MONDAY, app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.13
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SettingsPage.this.setWeek(java.time.DayOfWeek.SUNDAY);
            }
        });
        app.personal.habits.U.tap(chip3, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.14
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SettingsPage.this.setWeek(java.time.DayOfWeek.MONDAY);
            }
        });
        hbox4.addView(chip2, app.personal.habits.U.margins(-2, -2, 0, 0, dp(8.0f), 0));
        hbox4.addView(chip3);
        section5.addView(hbox4);
        android.widget.LinearLayout hbox5 = app.personal.habits.U.hbox(this.a);
        hbox5.setPadding(0, dp(14.0f), 0, 0);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.addView(app.personal.habits.U.text(this.a, "Vacation mode", 15.0f, app.personal.habits.Pal.TEXT, false));
        vbox.addView(app.personal.habits.U.text(this.a, data.onVacation() ? "On: streaks are paused" : "Pause every streak while you're away", 12.0f, -4273445, false));
        hbox5.addView(vbox, app.personal.habits.U.weight(1.0f));
        android.widget.TextView chip4 = app.personal.habits.U.chip(this.a, this.a.th, data.onVacation() ? "End" : "Start", data.onVacation(), app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip4, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.15
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.SettingsPage.this.a);
                load.setVacation(!load.onVacation(), app.personal.habits.Clock.today());
                app.personal.habits.Store.save(app.personal.habits.SettingsPage.this.a, load);
                app.personal.habits.SettingsPage.this.a.changed();
            }
        });
        hbox5.addView(chip4);
        section5.addView(hbox5);
        linearLayout.addView(app.personal.habits.U.header(this.a, "database", "Your data", null, app.personal.habits.Glass.ACCENT));
        android.widget.LinearLayout section6 = section(linearLayout);
        section6.addView(note(data.habits.size() + " habits · " + data.todos.size() + " tasks · " + data.lists.size() + " lists"));
        section6.addView(buttons(button("Save a backup…", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.16
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SettingsPage.this.a.onMenu(4);
            }
        }), button("Restore…", false, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.17
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SettingsPage.this.a.onMenu(5);
            }
        })));
        android.widget.TextView text2 = app.personal.habits.U.text(this.a, "Habits " + this.a.versionName() + " · icons by Tabler Icons (MIT)", 12.0f, -4273445, false);
        text2.setGravity(17);
        text2.setPadding(0, dp(18.0f), 0, 0);
        linearLayout.addView(text2);
    }

    /* renamed from: app.personal.habits.SettingsPage$8, reason: invalid class name */
    class AnonymousClass8 implements java.lang.Runnable {
        AnonymousClass8() {
        }

        @Override // java.lang.Runnable
        public void run() {
            app.personal.habits.SettingsPage.this.a.confirm("Start the file over?", "Empties Habits Journal.md and starts it again from today. Nothing in the app is deleted.", "Start over", new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.8.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Obsidian.startOver(app.personal.habits.SettingsPage.this.a, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.8.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.SettingsPage.this.a.render();
                        }
                    });
                }
            });
        }
    }

    private void drills(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data, final java.time.LocalDate localDate) {
        final java.util.ArrayList<java.time.LocalDate[]> arrayList = new java.util.ArrayList();
        java.util.Iterator<java.time.LocalDate[]> it = data.drills.iterator();
        while (it.hasNext()) {
            java.time.LocalDate[] next = it.next();
            arrayList.add(new java.time.LocalDate[]{next[0], next[1]});
        }
        java.util.Collections.sort(arrayList, new java.util.Comparator<java.time.LocalDate[]>() { // from class: app.personal.habits.SettingsPage.18
            @Override // java.util.Comparator
            public int compare(java.time.LocalDate[] localDateArr, java.time.LocalDate[] localDateArr2) {
                return localDateArr[0].compareTo((java.time.chrono.ChronoLocalDate) localDateArr2[0]);
            }
        });
        linearLayout.addView(note("Add your drill dates once. On those days, habits you've marked \"Pause on drill days\" are paused without breaking streaks, and your mood check-in is tagged \"Drill\"."));
        int i = 0;
        for (final java.time.LocalDate[] localDateArr : arrayList) {
            if (!localDateArr[1].isBefore(localDate.minusDays(14L))) {
                i++;
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
                hbox.setPadding(0, dp(10.0f), 0, 0);
                java.lang.String date = localDateArr[0].equals(localDateArr[1]) ? app.personal.habits.U.date(localDateArr[0], localDate) : app.personal.habits.U.date(localDateArr[0], localDate) + " – " + app.personal.habits.U.date(localDateArr[1], localDate);
                boolean z = (localDate.isBefore(localDateArr[0]) || localDate.isAfter(localDateArr[1])) ? false : true;
                hbox.addView(app.personal.habits.U.text(this.a, date + (z ? "  ·  now" : ""), 15.0f, z ? app.personal.habits.Glass.ACCENT : app.personal.habits.Pal.TEXT, z), app.personal.habits.U.weight(1.0f));
                android.widget.ImageView iconButton = app.personal.habits.U.iconButton(this.a, "x", -4273445, 34, false);
                iconButton.setContentDescription("Remove " + date);
                app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.19
                    @Override // java.lang.Runnable
                    public void run() {
                        arrayList.remove(localDateArr);
                        app.personal.habits.Actions.setDrills(app.personal.habits.SettingsPage.this.a, arrayList);
                        app.personal.habits.SettingsPage.this.a.changed();
                    }
                });
                hbox.addView(iconButton);
                linearLayout.addView(hbox);
            }
        }
        if (i == 0) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, "None coming up.", 14.0f, -4273445, false);
            text.setPadding(0, dp(10.0f), 0, 0);
            linearLayout.addView(text);
        }
        linearLayout.addView(buttons(button("Add a drill weekend", true, new java.lang.Runnable() { // from class: app.personal.habits.SettingsPage.20
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.SettingsPage.this.pickDrill(arrayList, localDate);
            }
        })));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickDrill(final java.util.List<java.time.LocalDate[]> list, java.time.LocalDate localDate) {
        java.time.LocalDate with = localDate.with(java.time.temporal.TemporalAdjusters.nextOrSame(java.time.DayOfWeek.SATURDAY));
        new android.app.DatePickerDialog(this.a, new android.app.DatePickerDialog.OnDateSetListener() { // from class: app.personal.habits.SettingsPage.21
            @Override // android.app.DatePickerDialog.OnDateSetListener
            public void onDateSet(android.widget.DatePicker datePicker, int i, int i2, int i3) {
                final java.time.LocalDate of = java.time.LocalDate.of(i, i2 + 1, i3);
                final java.time.LocalDate with2 = of.getDayOfWeek() == java.time.DayOfWeek.SUNDAY ? of : of.with(java.time.temporal.TemporalAdjusters.next(java.time.DayOfWeek.SUNDAY));
                app.personal.habits.U.dialog(app.personal.habits.SettingsPage.this.a).setTitle("How long?").setItems(new java.lang.String[]{"Just " + app.personal.habits.U.date(of, app.personal.habits.Clock.today()), app.personal.habits.U.date(of, app.personal.habits.Clock.today()) + " – " + app.personal.habits.U.date(with2, app.personal.habits.Clock.today())}, new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.SettingsPage.21.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(android.content.DialogInterface dialogInterface, int i4) {
                        java.util.List list2 = list;
                        java.time.LocalDate[] localDateArr = new java.time.LocalDate[2];
                        localDateArr[0] = of;
                        localDateArr[1] = i4 == 0 ? of : with2;
                        list2.add(localDateArr);
                        app.personal.habits.Actions.setDrills(app.personal.habits.SettingsPage.this.a, list);
                        app.personal.habits.SettingsPage.this.a.changed();
                    }
                }).show();
            }
        }, with.getYear(), with.getMonthValue() - 1, with.getDayOfMonth()).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setWeek(java.time.DayOfWeek dayOfWeek) {
        app.personal.habits.Store.Data load = app.personal.habits.Store.load(this.a);
        if (load.weekStart != dayOfWeek) {
            load.weekStart = dayOfWeek;
            app.personal.habits.Store.save(this.a, load);
            this.a.changed();
        }
    }

    private android.widget.LinearLayout section(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(16.0f), dp(14.0f), dp(16.0f), dp(14.0f));
        vbox.setBackground(app.personal.habits.Glass.card(this.a));
        linearLayout.addView(vbox, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(6.0f)));
        return vbox;
    }

    private android.widget.TextView note(java.lang.String str) {
        android.widget.TextView text = app.personal.habits.U.text(this.a, str, 12.0f, -4273445, false);
        text.setLineSpacing(0.0f, 1.15f);
        text.setPadding(0, dp(10.0f), 0, 0);
        return text;
    }

    private android.view.View line(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setGravity(48);
        hbox.addView(app.personal.habits.Ico.view(this.a, str, app.personal.habits.Glass.ACCENT, 22));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
        vbox.setPadding(dp(12.0f), 0, 0, 0);
        vbox.addView(app.personal.habits.U.text(this.a, str2, 15.0f, app.personal.habits.Pal.TEXT, true));
        android.widget.TextView text = app.personal.habits.U.text(this.a, str3, 12.5f, -4273445, false);
        text.setLineSpacing(0.0f, 1.15f);
        text.setPadding(0, dp(3.0f), 0, 0);
        vbox.addView(text);
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        return hbox;
    }

    private android.widget.TextView button(java.lang.String str, boolean z, java.lang.Runnable runnable) {
        android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, str, z, app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip, runnable);
        return chip;
    }

    private android.view.View buttons(android.widget.TextView... textViewArr) {
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.setPadding(0, dp(12.0f), 0, 0);
        for (android.widget.TextView textView : textViewArr) {
            hbox.addView(textView, app.personal.habits.U.margins(-2, -2, 0, 0, dp(8.0f), 0));
        }
        horizontalScrollView.addView(hbox);
        return horizontalScrollView;
    }
}
