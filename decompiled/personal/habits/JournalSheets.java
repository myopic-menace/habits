package app.personal.habits;

/* loaded from: classes.dex */
final class JournalSheets {
    static final java.lang.String EVENING = "@evening";
    private static final java.time.format.DateTimeFormatter LONG = java.time.format.DateTimeFormatter.ofPattern("EEE, MMM d");
    static final java.lang.String MORNING = "@morning";

    interface Str {
        void set(java.lang.String str);
    }

    private JournalSheets() {
    }

    private static final class Sheet {
        final app.personal.habits.MainActivity a;
        private android.widget.LinearLayout bar;
        private android.view.View barOff;
        private android.view.View barOn;
        private android.widget.TextView barText;
        final android.widget.LinearLayout body;
        final android.app.Dialog dlg;
        final android.widget.TextView done;
        private boolean refreshQueued;
        private final java.util.List<android.widget.ImageView> ticks = new java.util.ArrayList();
        private final java.util.List<app.personal.habits.JournalSheets.Sheet.Filled> tests = new java.util.ArrayList();

        interface Filled {
            boolean is();
        }

        Sheet(app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2, int i) {
            this.a = mainActivity;
            this.dlg = new android.app.Dialog(mainActivity, app.personal.habits.Glass.appTheme());
            android.view.Window window = this.dlg.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(app.personal.habits.Glass.background());
                window.setSoftInputMode(16);
                window.setStatusBarColor(0);
                window.setNavigationBarColor(0);
                window.setDecorFitsSystemWindows(false);
            }
            android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(mainActivity);
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            frameLayout.addView(vbox, new android.widget.FrameLayout.LayoutParams(-1, -1));
            vbox.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() { // from class: app.personal.habits.JournalSheets.Sheet.1
                @Override // android.view.View.OnApplyWindowInsetsListener
                public android.view.WindowInsets onApplyWindowInsets(android.view.View view, android.view.WindowInsets windowInsets) {
                    android.graphics.Insets insets = windowInsets.getInsets(android.view.WindowInsets.Type.systemBars() | android.view.WindowInsets.Type.ime());
                    view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
                    return android.view.WindowInsets.CONSUMED;
                }
            });
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            hbox.setPadding(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 8.0f), 0);
            android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(mainActivity);
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, str.toUpperCase(), 11.5f, i, true);
            text.setLetterSpacing(0.08f);
            vbox2.addView(text);
            android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, str2, 28.0f, app.personal.habits.Pal.TEXT, false);
            text2.setTypeface(app.personal.habits.U.light());
            vbox2.addView(text2);
            hbox.addView(vbox2, app.personal.habits.U.weight(1.0f));
            android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "x", -4273445, 44, false);
            iconButton.setContentDescription("Close");
            app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.2
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalSheets.Sheet.this.dlg.dismiss();
                }
            });
            hbox.addView(iconButton);
            vbox.addView(hbox);
            android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
            scrollView.setClipToPadding(false);
            this.body = app.personal.habits.U.vbox(mainActivity);
            this.body.setPadding(app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 24.0f));
            scrollView.addView(this.body);
            vbox.addView(scrollView, new android.widget.LinearLayout.LayoutParams(-1, 0, 1.0f));
            this.done = app.personal.habits.U.text(mainActivity, "Done", 16.0f, app.personal.habits.Pal.INK, true);
            this.done.setGravity(17);
            this.done.setBackground(app.personal.habits.U.round(i, app.personal.habits.U.dp(mainActivity, 26.0f)));
            android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(-1, app.personal.habits.U.dp(mainActivity, 52.0f));
            layoutParams.setMargins(app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 20.0f), app.personal.habits.U.dp(mainActivity, 12.0f));
            vbox.addView(this.done, layoutParams);
            this.dlg.setContentView(frameLayout);
        }

        android.widget.LinearLayout section(java.lang.String str, java.lang.String str2, java.lang.String str3, int i) {
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setBackground(app.personal.habits.Glass.card(this.a));
            vbox.setPadding(app.personal.habits.U.dp(this.a, 16.0f), app.personal.habits.U.dp(this.a, 14.0f), app.personal.habits.U.dp(this.a, 16.0f), app.personal.habits.U.dp(this.a, 14.0f));
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.addView(app.personal.habits.Ico.view(this.a, str, i, 18));
            android.widget.TextView text = app.personal.habits.U.text(this.a, str2, 16.0f, app.personal.habits.Pal.TEXT, true);
            text.setPadding(app.personal.habits.U.dp(this.a, 10.0f), 0, 0, 0);
            hbox.addView(text, app.personal.habits.U.weight(1.0f));
            vbox.addView(hbox);
            if (str3 != null) {
                android.widget.TextView text2 = app.personal.habits.U.text(this.a, str3, 12.5f, -4273445, false);
                text2.setPadding(0, app.personal.habits.U.dp(this.a, 4.0f), 0, 0);
                vbox.addView(text2);
            }
            this.body.addView(vbox, app.personal.habits.U.margins(-1, -2, 0, app.personal.habits.U.dp(this.a, 10.0f), 0, 0));
            return vbox;
        }

        void progress() {
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setPadding(app.personal.habits.U.dp(this.a, 4.0f), app.personal.habits.U.dp(this.a, 4.0f), app.personal.habits.U.dp(this.a, 4.0f), app.personal.habits.U.dp(this.a, 2.0f));
            this.barText = app.personal.habits.U.text(this.a, "", 12.0f, -4273445, true);
            vbox.addView(this.barText);
            this.bar = app.personal.habits.U.hbox(this.a);
            this.bar.setBackground(app.personal.habits.U.round(785641463, app.personal.habits.U.dp(this.a, 3.0f)));
            this.barOn = new android.view.View(this.a);
            this.barOn.setBackground(app.personal.habits.U.round(app.personal.habits.Glass.ACCENT, app.personal.habits.U.dp(this.a, 3.0f)));
            this.barOff = new android.view.View(this.a);
            this.bar.addView(this.barOn, new android.widget.LinearLayout.LayoutParams(0, -1, 0.0f));
            this.bar.addView(this.barOff, new android.widget.LinearLayout.LayoutParams(0, -1, 1.0f));
            vbox.addView(this.bar, app.personal.habits.U.margins(-1, app.personal.habits.U.dp(this.a, 5.0f), 0, app.personal.habits.U.dp(this.a, 6.0f), 0, 0));
            this.body.addView(vbox);
        }

        void refresh() {
            if (!this.refreshQueued) {
                this.refreshQueued = true;
                this.body.postDelayed(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.3
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.JournalSheets.Sheet.this.refreshQueued = false;
                        int i = 0;
                        for (int i2 = 0; i2 < app.personal.habits.JournalSheets.Sheet.this.tests.size(); i2++) {
                            boolean is = ((app.personal.habits.JournalSheets.Sheet.Filled) app.personal.habits.JournalSheets.Sheet.this.tests.get(i2)).is();
                            if (is) {
                                i++;
                            }
                            ((android.widget.ImageView) app.personal.habits.JournalSheets.Sheet.this.ticks.get(i2)).setVisibility(is ? 0 : 4);
                        }
                        if (app.personal.habits.JournalSheets.Sheet.this.bar != null) {
                            app.personal.habits.JournalSheets.Sheet.this.barText.setText(i + " of " + app.personal.habits.JournalSheets.Sheet.this.tests.size() + " sections");
                            ((android.widget.LinearLayout.LayoutParams) app.personal.habits.JournalSheets.Sheet.this.barOn.getLayoutParams()).weight = i;
                            ((android.widget.LinearLayout.LayoutParams) app.personal.habits.JournalSheets.Sheet.this.barOff.getLayoutParams()).weight = app.personal.habits.JournalSheets.Sheet.this.tests.size() - i;
                            app.personal.habits.JournalSheets.Sheet.this.bar.requestLayout();
                        }
                    }
                }, 120L);
            }
        }

        android.widget.LinearLayout fold(java.lang.String str, java.lang.String str2, int i, app.personal.habits.JournalSheets.Sheet.Filled filled, boolean z) {
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setBackground(app.personal.habits.Glass.card(this.a));
            vbox.setPadding(app.personal.habits.U.dp(this.a, 16.0f), app.personal.habits.U.dp(this.a, 4.0f), app.personal.habits.U.dp(this.a, 16.0f), app.personal.habits.U.dp(this.a, 4.0f));
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.setPadding(0, app.personal.habits.U.dp(this.a, 12.0f), 0, app.personal.habits.U.dp(this.a, 12.0f));
            hbox.addView(app.personal.habits.Ico.view(this.a, str, i, 18));
            android.widget.TextView text = app.personal.habits.U.text(this.a, str2, 16.0f, app.personal.habits.Pal.TEXT, true);
            text.setPadding(app.personal.habits.U.dp(this.a, 10.0f), 0, 0, 0);
            hbox.addView(text, app.personal.habits.U.weight(1.0f));
            android.widget.ImageView view = app.personal.habits.Ico.view(this.a, "circle-check", app.personal.habits.Glass.ACCENT, 18);
            view.setContentDescription("Filled in");
            hbox.addView(view);
            final android.widget.ImageView view2 = app.personal.habits.Ico.view(this.a, "chevron-down", -4273445, 20);
            ((android.widget.LinearLayout.LayoutParams) view2.getLayoutParams()).leftMargin = app.personal.habits.U.dp(this.a, 8.0f);
            view2.setRotation(z ? 180.0f : 0.0f);
            hbox.addView(view2);
            vbox.addView(hbox);
            final android.widget.LinearLayout vbox2 = app.personal.habits.U.vbox(this.a);
            vbox2.setPadding(0, 0, 0, app.personal.habits.U.dp(this.a, 12.0f));
            vbox2.setVisibility(z ? 0 : 8);
            vbox.addView(vbox2);
            hbox.setContentDescription(str2);
            app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.4
                @Override // java.lang.Runnable
                public void run() {
                    boolean z2 = vbox2.getVisibility() != 0;
                    vbox2.setVisibility(z2 ? 0 : 8);
                    view2.animate().rotation(z2 ? 180.0f : 0.0f).setDuration(160L).start();
                    app.personal.habits.JournalSheets.Sheet.this.refresh();
                }
            });
            this.ticks.add(view);
            this.tests.add(filled);
            this.body.addView(vbox, app.personal.habits.U.margins(-1, -2, 0, app.personal.habits.U.dp(this.a, 10.0f), 0, 0));
            return vbox2;
        }

        android.widget.TextView small(android.widget.LinearLayout linearLayout, java.lang.String str) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, str, 13.0f, -4273445, true);
            text.setPadding(0, app.personal.habits.U.dp(this.a, 12.0f), 0, app.personal.habits.U.dp(this.a, 2.0f));
            linearLayout.addView(text);
            return text;
        }

        android.widget.EditText field(android.widget.LinearLayout linearLayout, java.lang.String str, java.lang.String str2, java.lang.String str3) {
            if (str != null) {
                small(linearLayout, str);
            }
            android.widget.EditText editText = new android.widget.EditText(this.a);
            editText.setHint(str2);
            editText.setText(str3);
            editText.setTextSize(15.5f);
            editText.setInputType(147457);
            editText.setMaxLines(6);
            editText.addTextChangedListener(new android.text.TextWatcher() { // from class: app.personal.habits.JournalSheets.Sheet.5
                @Override // android.text.TextWatcher
                public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void afterTextChanged(android.text.Editable editable) {
                    app.personal.habits.JournalSheets.Sheet.this.refresh();
                }
            });
            linearLayout.addView(editText, app.personal.habits.U.lp(-1, -2));
            return editText;
        }

        app.personal.habits.Flow choice(android.widget.LinearLayout linearLayout, final java.lang.String[] strArr, int i, final app.personal.habits.U.IntCb intCb) {
            final app.personal.habits.Flow flow = new app.personal.habits.Flow(this.a, app.personal.habits.U.dp(this.a, 8.0f));
            flow.setPadding(0, app.personal.habits.U.dp(this.a, 6.0f), 0, 0);
            final int[] iArr = {i};
            final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
            runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.6
                @Override // java.lang.Runnable
                public void run() {
                    flow.removeAllViews();
                    final int i2 = 0;
                    while (i2 < strArr.length) {
                        android.widget.TextView chip = app.personal.habits.U.chip(app.personal.habits.JournalSheets.Sheet.this.a, app.personal.habits.JournalSheets.Sheet.this.a.th, strArr[i2], iArr[0] == i2, app.personal.habits.Glass.ACCENT);
                        app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.6.1
                            @Override // java.lang.Runnable
                            public void run() {
                                iArr[0] = iArr[0] == i2 ? -1 : i2;
                                intCb.set(iArr[0]);
                                flow.performHapticFeedback(4);
                                runnableArr[0].run();
                                app.personal.habits.JournalSheets.Sheet.this.refresh();
                            }
                        });
                        flow.addView(chip, new android.view.ViewGroup.LayoutParams(-2, -2));
                        i2++;
                    }
                }
            };
            runnableArr[0].run();
            linearLayout.addView(flow, app.personal.habits.U.lp(-1, -2));
            return flow;
        }

        void multi(android.widget.LinearLayout linearLayout, java.util.List<java.lang.String> list, java.util.Collection<java.lang.String> collection, java.lang.String str) {
            app.personal.habits.Flow flow = new app.personal.habits.Flow(this.a, app.personal.habits.U.dp(this.a, 8.0f));
            flow.setPadding(0, app.personal.habits.U.dp(this.a, 6.0f), 0, 0);
            for (java.lang.String str2 : collection) {
                if (!list.contains(str2)) {
                    list.add(str2);
                }
            }
            java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
            runnableArr[0] = new app.personal.habits.JournalSheets.Sheet.AnonymousClass7(flow, list, collection, runnableArr, str);
            runnableArr[0].run();
            linearLayout.addView(flow, app.personal.habits.U.lp(-1, -2));
        }

        /* renamed from: app.personal.habits.JournalSheets$Sheet$7, reason: invalid class name */
        class AnonymousClass7 implements java.lang.Runnable {
            final /* synthetic */ java.lang.String val$addHint;
            final /* synthetic */ java.lang.Runnable[] val$draw;
            final /* synthetic */ app.personal.habits.Flow val$f;
            final /* synthetic */ java.util.List val$known;
            final /* synthetic */ java.util.Collection val$picked;

            AnonymousClass7(app.personal.habits.Flow flow, java.util.List list, java.util.Collection collection, java.lang.Runnable[] runnableArr, java.lang.String str) {
                this.val$f = flow;
                this.val$known = list;
                this.val$picked = collection;
                this.val$draw = runnableArr;
                this.val$addHint = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.val$f.removeAllViews();
                for (final java.lang.String str : this.val$known) {
                    android.widget.TextView chip = app.personal.habits.U.chip(app.personal.habits.JournalSheets.Sheet.this.a, app.personal.habits.JournalSheets.Sheet.this.a.th, str, this.val$picked.contains(str), app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.7.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (!app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$picked.remove(str)) {
                                app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$picked.add(str);
                            }
                            app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$f.performHapticFeedback(4);
                            app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$draw[0].run();
                            app.personal.habits.JournalSheets.Sheet.this.refresh();
                        }
                    });
                    app.personal.habits.U.hold(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.7.2
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.JournalSheets.Sheet.this.a.confirm("Remove “" + str + "” from the list?", "It stays on days you already picked it.", "Remove", new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.7.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$known.remove(str);
                                    app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$picked.remove(str);
                                    app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$draw[0].run();
                                }
                            });
                        }
                    });
                    this.val$f.addView(chip, new android.view.ViewGroup.LayoutParams(-2, -2));
                }
                android.widget.TextView chip2 = app.personal.habits.U.chip(app.personal.habits.JournalSheets.Sheet.this.a, app.personal.habits.JournalSheets.Sheet.this.a.th, "+ Add", false, app.personal.habits.Glass.ACCENT);
                chip2.setTextColor(app.personal.habits.Glass.ACCENT);
                app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.7.3
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.JournalSheets.ask(app.personal.habits.JournalSheets.Sheet.this.a, "Add", app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$addHint, new app.personal.habits.JournalSheets.Str() { // from class: app.personal.habits.JournalSheets.Sheet.7.3.1
                            @Override // app.personal.habits.JournalSheets.Str
                            public void set(java.lang.String str2) {
                                if (!app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$known.contains(str2)) {
                                    app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$known.add(str2);
                                }
                                app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$picked.add(str2);
                                app.personal.habits.JournalSheets.Sheet.AnonymousClass7.this.val$draw[0].run();
                            }
                        });
                    }
                });
                this.val$f.addView(chip2, new android.view.ViewGroup.LayoutParams(-2, -2));
            }
        }

        android.view.View stepperRow(android.widget.LinearLayout linearLayout, java.lang.String str, int i, int i2, final app.personal.habits.U.IntCb intCb) {
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.setPadding(0, app.personal.habits.U.dp(this.a, 8.0f), 0, 0);
            hbox.addView(app.personal.habits.U.text(this.a, str, 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
            hbox.addView(app.personal.habits.U.stepper(this.a, this.a.th, java.lang.Math.max(0, i), 0, i2, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.Sheet.8
                @Override // app.personal.habits.U.IntCb
                public void set(int i3) {
                    intCb.set(i3);
                    app.personal.habits.JournalSheets.Sheet.this.refresh();
                }
            }));
            linearLayout.addView(hbox);
            return hbox;
        }

        void suggest(android.widget.LinearLayout linearLayout, final android.widget.EditText editText, java.util.List<java.lang.String> list) {
            if (!list.isEmpty()) {
                final app.personal.habits.Flow flow = new app.personal.habits.Flow(this.a, app.personal.habits.U.dp(this.a, 6.0f));
                flow.setPadding(0, app.personal.habits.U.dp(this.a, 2.0f), 0, app.personal.habits.U.dp(this.a, 4.0f));
                for (final java.lang.String str : list) {
                    final android.widget.TextView text = app.personal.habits.U.text(this.a, "+ " + str, 13.0f, app.personal.habits.Pal.SECOND, false);
                    text.setPadding(app.personal.habits.U.dp(this.a, 10.0f), app.personal.habits.U.dp(this.a, 5.0f), app.personal.habits.U.dp(this.a, 10.0f), app.personal.habits.U.dp(this.a, 5.0f));
                    text.setBackground(app.personal.habits.Glass.pill(this.a, -787540439, 701755383, 16.0f));
                    text.setContentDescription("Add " + str);
                    app.personal.habits.U.tap(text, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.Sheet.9
                        @Override // java.lang.Runnable
                        public void run() {
                            editText.setText(app.personal.habits.Auto.addTo(editText.getText().toString(), str));
                            editText.setSelection(editText.getText().length());
                            flow.removeView(text);
                            flow.performHapticFeedback(4);
                        }
                    });
                    flow.addView(text, new android.view.ViewGroup.LayoutParams(-2, -2));
                }
                linearLayout.addView(flow, app.personal.habits.U.lp(-1, -2));
            }
        }

        void show() {
            this.dlg.show();
            refresh();
        }
    }

    static void ask(app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2, final app.personal.habits.JournalSheets.Str str3) {
        final android.widget.EditText editText = new android.widget.EditText(mainActivity);
        editText.setSingleLine(true);
        editText.setHint(str2);
        editText.setInputType(8193);
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), 0);
        vbox.addView(editText);
        android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle(str).setView(vbox).setPositiveButton("Add", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.JournalSheets.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i) {
                java.lang.String trim = editText.getText().toString().trim();
                if (!trim.isEmpty()) {
                    str3.set(trim);
                }
            }
        }).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
        if (create.getWindow() != null) {
            create.getWindow().setSoftInputMode(4);
        }
        create.show();
    }

    private static java.lang.String when(java.time.LocalDate localDate) {
        java.time.LocalDate localDate2 = app.personal.habits.Clock.today();
        return localDate.equals(localDate2) ? "Today" : localDate.equals(localDate2.minusDays(1L)) ? "Yesterday" : localDate.format(LONG);
    }

    static void morning(final app.personal.habits.MainActivity mainActivity, final java.time.LocalDate localDate) {
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        final app.personal.habits.Mind.Day copy = view.journal.containsKey(localDate) ? view.journal.get(localDate).copy() : new app.personal.habits.Mind.Day();
        app.personal.habits.Mind.Entry entry = copy.gratitude;
        final int[] iArr = {0};
        final java.lang.String[] strArr = new java.lang.String[1];
        strArr[0] = (entry == null || entry.prompt.isEmpty()) ? app.personal.habits.Mind.prompt(app.personal.habits.Mind.GRATITUDE, "morning", localDate, 0) : entry.prompt;
        int journalStreak = app.personal.habits.Mind.journalStreak(view.journal, app.personal.habits.Clock.today(), app.personal.habits.Mind.MORNING_OK);
        final app.personal.habits.JournalSheets.Sheet sheet = new app.personal.habits.JournalSheets.Sheet(mainActivity, "Morning gratitude · " + when(localDate) + (journalStreak > 1 ? " · \ue001 " + journalStreak : ""), "Three good things", app.personal.habits.Glass.ACCENT);
        android.widget.LinearLayout section = sheet.section("sun", "Today's prompt", null, app.personal.habits.Glass.ACCENT);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        final android.widget.TextView text = app.personal.habits.U.text(mainActivity, strArr[0], 19.0f, app.personal.habits.Pal.TEXT, false);
        text.setTypeface(app.personal.habits.U.light());
        text.setLineSpacing(0.0f, 1.1f);
        text.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 6.0f), 0);
        hbox.addView(text, app.personal.habits.U.weight(1.0f));
        android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "arrows-shuffle", -4273445, 38, false);
        iconButton.setContentDescription("Different prompt");
        app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.2
            @Override // java.lang.Runnable
            public void run() {
                int[] iArr2 = iArr;
                iArr2[0] = iArr2[0] + 1;
                strArr[0] = app.personal.habits.Mind.prompt(app.personal.habits.Mind.GRATITUDE, "morning", localDate, iArr[0]);
                text.setText(strArr[0]);
            }
        });
        hbox.addView(iconButton);
        section.addView(hbox);
        final java.util.ArrayList arrayList = new java.util.ArrayList();
        int i = 0;
        while (i < 3) {
            arrayList.add(sheet.field(section, null, (i + 1) + ".", (entry == null || i >= entry.lines.size()) ? "" : entry.lines.get(i)));
            i++;
        }
        android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "A few words each is plenty. Specific beats big.", 12.5f, -4273445, false);
        text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
        section.addView(text2);
        final boolean[] zArr = {false};
        final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.3
            @Override // java.lang.Runnable
            public void run() {
                if (!zArr[0]) {
                    zArr[0] = true;
                    app.personal.habits.Mind.Entry entry2 = new app.personal.habits.Mind.Entry();
                    entry2.prompt = strArr[0];
                    java.util.Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        entry2.lines.add(((android.widget.EditText) it.next()).getText().toString().trim());
                    }
                    copy.gratitude = entry2.isEmpty() ? null : entry2;
                    app.personal.habits.Actions.saveDay(mainActivity, localDate, copy, null);
                    mainActivity.changed();
                }
            }
        };
        app.personal.habits.U.tap(sheet.done, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.4
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.JournalSheets.Sheet.this.done.performHapticFeedback(16);
                app.personal.habits.JournalSheets.Sheet.this.dlg.dismiss();
            }
        });
        sheet.dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() { // from class: app.personal.habits.JournalSheets.5
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(android.content.DialogInterface dialogInterface) {
                runnable.run();
                app.personal.habits.Mind.Day day = app.personal.habits.Store.view(mainActivity).journal.get(localDate);
                if (day == null || !day.morningDone()) {
                    return;
                }
                mainActivity.toast("Saved · have a good day");
            }
        });
        sheet.show();
        if (entry == null || entry.isEmpty()) {
            ((android.widget.EditText) arrayList.get(0)).requestFocus();
            if (sheet.dlg.getWindow() != null) {
                sheet.dlg.getWindow().setSoftInputMode(20);
            }
        }
    }

    /* JADX WARN: Type inference failed for: r17v0, types: [app.personal.habits.JournalSheets$1Opener] */
    static void evening(final app.personal.habits.MainActivity mainActivity, final java.time.LocalDate localDate) {
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        boolean z = !view.journal.containsKey(localDate) || (view.journal.get(localDate).eveningFilled() == 0 && !view.journal.get(localDate).evening);
        final app.personal.habits.Mind.Day copy = view.journal.containsKey(localDate) ? view.journal.get(localDate).copy() : new app.personal.habits.Mind.Day();
        if (z) {
            app.personal.habits.Auto.prefill(view, copy, localDate);
        }
        int eveningFilled = z ? copy.eveningFilled() : -1;
        final java.util.TreeMap treeMap = new java.util.TreeMap();
        treeMap.put("meds", new java.util.ArrayList(view.chips("meds", null)));
        treeMap.put("moves", new java.util.ArrayList(view.chips("moves", app.personal.habits.Mind.DEFAULT_MOVES)));
        treeMap.put("people", new java.util.ArrayList(view.chips("people", new java.lang.String[]{"Wife"})));
        treeMap.put("learning", new java.util.ArrayList(view.chips("learning", app.personal.habits.Mind.DEFAULT_LEARNING)));
        int journalStreak = app.personal.habits.Mind.journalStreak(view.journal, app.personal.habits.Clock.today(), app.personal.habits.Mind.EVENING_OK);
        final app.personal.habits.JournalSheets.Sheet sheet = new app.personal.habits.JournalSheets.Sheet(mainActivity, "Evening wind-down · " + when(localDate) + (journalStreak > 1 ? " · \ue001 " + journalStreak : ""), "How did today go?", app.personal.habits.Pal.VIOLET);
        final java.util.ArrayList arrayList = new java.util.ArrayList();
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Fill in what you feel like. Everything's optional, and it saves when you close it. Tap a section to open it.", 13.0f, -4273445, false);
        text.setPadding(app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0, app.personal.habits.U.dp(mainActivity, 6.0f));
        sheet.body.addView(text);
        sheet.progress();
        final boolean z2 = copy.evening;
        final boolean[] zArr = {false};
        ?? r17 = new java.lang.Object() { // from class: app.personal.habits.JournalSheets.1Opener
            boolean first(boolean z3) {
                if (z2 || !z3 || zArr[0]) {
                    return false;
                }
                zArr[0] = true;
                return true;
            }
        };
        sheet.choice(sheet.fold("moon", "Last night's sleep", app.personal.habits.Pal.VIOLET, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.6
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                return app.personal.habits.Mind.Day.this.sleep > 0;
            }
        }, r17.first(copy.sleep == 0)), app.personal.habits.Mind.SLEEP_NAMES, copy.sleep - 1, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.7
            @Override // app.personal.habits.U.IntCb
            public void set(int i) {
                app.personal.habits.Mind.Day.this.sleep = i + 1;
            }
        });
        final android.widget.EditText[] editTextArr = new android.widget.EditText[6];
        android.widget.LinearLayout fold = sheet.fold("tools-kitchen-2", "Food & drink", app.personal.habits.Pal.TEAL, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.8
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                for (android.widget.EditText editText : editTextArr) {
                    if (editText != null && !app.personal.habits.JournalSheets.t(editText).isEmpty()) {
                        return true;
                    }
                }
                return copy.cooked > 0 || copy.caffeine >= 0 || copy.huel >= 0 || copy.vegan > 0;
            }
        }, r17.first(copy.breakfast.isEmpty() && copy.lunch.isEmpty() && copy.dinner.isEmpty() && copy.snacks.isEmpty() && copy.drinks.isEmpty() && copy.cooked == 0 && copy.caffeine < 0 && copy.huel < 0 && copy.vegan == 0));
        java.lang.String[] strArr = {"breakfast", "lunch", "dinner", "snacks", "drinks", "favMeal"};
        java.lang.String[] strArr2 = {"Breakfast", "Lunch", "Dinner", "Snacks", "Drinks", "Meal you enjoyed most"};
        java.lang.String[] strArr3 = {"What did you have?", "", "", "", "Water, coffee, soda…", ""};
        for (int i = 0; i < 6; i++) {
            editTextArr[i] = sheet.field(fold, strArr2[i], strArr3[i], app.personal.habits.Auto.field(copy, strArr[i]));
            if (i < 5) {
                sheet.suggest(fold, editTextArr[i], app.personal.habits.Auto.suggestions(view, strArr[i], localDate, app.personal.habits.Auto.field(copy, strArr[i]), 6));
            }
        }
        final android.widget.EditText editText = editTextArr[0];
        final android.widget.EditText editText2 = editTextArr[1];
        final android.widget.EditText editText3 = editTextArr[2];
        final android.widget.EditText editText4 = editTextArr[3];
        final android.widget.EditText editText5 = editTextArr[4];
        final android.widget.EditText editText6 = editTextArr[5];
        sheet.small(fold, "Cooked at home or ate out?");
        sheet.choice(fold, app.personal.habits.Mind.COOKED_NAMES, copy.cooked - 1, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.9
            @Override // app.personal.habits.U.IntCb
            public void set(int i2) {
                app.personal.habits.Mind.Day.this.cooked = i2 + 1;
            }
        });
        sheet.stepperRow(fold, "Caffeine (drinks)", copy.caffeine, 12, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.10
            @Override // app.personal.habits.U.IntCb
            public void set(int i2) {
                app.personal.habits.Mind.Day.this.caffeine = i2;
            }
        });
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
        hbox.addView(app.personal.habits.U.text(mainActivity, "Last caffeine at", 15.0f, app.personal.habits.Pal.TEXT, false), app.personal.habits.U.weight(1.0f));
        final android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, copy.caffeineLast < 0 ? "Set time" : app.personal.habits.U.time(mainActivity, copy.caffeineLast), copy.caffeineLast >= 0, app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.11
            @Override // java.lang.Runnable
            public void run() {
                int i2 = app.personal.habits.Mind.Day.this.caffeineLast < 0 ? 840 : app.personal.habits.Mind.Day.this.caffeineLast;
                new android.app.TimePickerDialog(mainActivity, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: app.personal.habits.JournalSheets.11.1
                    @Override // android.app.TimePickerDialog.OnTimeSetListener
                    public void onTimeSet(android.widget.TimePicker timePicker, int i3, int i4) {
                        app.personal.habits.Mind.Day.this.caffeineLast = (i3 * 60) + i4;
                        if (app.personal.habits.Mind.Day.this.caffeine < 1) {
                            app.personal.habits.Mind.Day.this.caffeine = java.lang.Math.max(1, app.personal.habits.Mind.Day.this.caffeine);
                        }
                        chip.setText(app.personal.habits.U.time(mainActivity, app.personal.habits.Mind.Day.this.caffeineLast));
                        app.personal.habits.U.styleChip(mainActivity, mainActivity.th, chip, true, app.personal.habits.Glass.ACCENT);
                    }
                }, i2 / 60, i2 % 60, android.text.format.DateFormat.is24HourFormat(mainActivity)).show();
            }
        });
        hbox.addView(chip);
        fold.addView(hbox);
        sheet.stepperRow(fold, "Huel shakes", copy.huel, 8, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.12
            @Override // app.personal.habits.U.IntCb
            public void set(int i2) {
                app.personal.habits.Mind.Day.this.huel = i2;
            }
        });
        sheet.small(fold, "Stayed vegan?");
        final android.widget.EditText editText7 = new android.widget.EditText(mainActivity);
        sheet.choice(fold, new java.lang.String[]{"Yes", "Slipped"}, copy.vegan - 1, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.13
            @Override // app.personal.habits.U.IntCb
            public void set(int i2) {
                app.personal.habits.Mind.Day.this.vegan = i2 + 1;
                editText7.setVisibility(app.personal.habits.Mind.Day.this.vegan == 2 ? 0 : 8);
            }
        });
        editText7.setHint("What happened? (no judgment)");
        editText7.setText(copy.veganNote);
        editText7.setInputType(16385);
        editText7.setVisibility(copy.vegan == 2 ? 0 : 8);
        fold.addView(editText7, app.personal.habits.U.lp(-1, -2));
        final app.personal.habits.Mind.Day day = copy;
        arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.14
            @Override // java.lang.Runnable
            public void run() {
                java.lang.String str;
                app.personal.habits.Mind.Day.this.breakfast = app.personal.habits.JournalSheets.t(editText);
                app.personal.habits.Mind.Day.this.lunch = app.personal.habits.JournalSheets.t(editText2);
                app.personal.habits.Mind.Day.this.dinner = app.personal.habits.JournalSheets.t(editText3);
                app.personal.habits.Mind.Day.this.snacks = app.personal.habits.JournalSheets.t(editText4);
                app.personal.habits.Mind.Day.this.drinks = app.personal.habits.JournalSheets.t(editText5);
                app.personal.habits.Mind.Day.this.favMeal = app.personal.habits.JournalSheets.t(editText6);
                app.personal.habits.Mind.Day day2 = app.personal.habits.Mind.Day.this;
                if (app.personal.habits.Mind.Day.this.vegan == 2) {
                    str = app.personal.habits.JournalSheets.t(editText7);
                } else {
                    str = "";
                }
                day2.veganNote = str;
            }
        });
        final android.widget.EditText[] editTextArr2 = new android.widget.EditText[1];
        android.widget.LinearLayout fold2 = sheet.fold("heartbeat", "Body", app.personal.habits.Pal.ROSE, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.15
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                return (app.personal.habits.Mind.Day.this.meds.isEmpty() && app.personal.habits.Mind.Day.this.moves.isEmpty() && app.personal.habits.Mind.Day.this.outside < 0 && (editTextArr2[0] == null || app.personal.habits.JournalSheets.t(editTextArr2[0]).isEmpty())) ? false : true;
            }
        }, r17.first(copy.meds.isEmpty() && copy.moves.isEmpty() && copy.outside < 0 && copy.workout.isEmpty()));
        sheet.small(fold2, "Meds & supplements taken");
        sheet.multi(fold2, (java.util.List) treeMap.get("meds"), copy.meds, "e.g. Vitamin D");
        sheet.small(fold2, "Movement");
        sheet.multi(fold2, (java.util.List) treeMap.get("moves"), copy.moves, "e.g. Climbing");
        final android.widget.EditText field = sheet.field(fold2, "Workout notes", "What you did, how it felt", copy.workout);
        editTextArr2[0] = field;
        sheet.small(fold2, "Time outside");
        int i2 = -1;
        for (int i3 = 0; i3 < app.personal.habits.Mind.OUTSIDE_MINS.length; i3++) {
            if (app.personal.habits.Mind.OUTSIDE_MINS[i3] == copy.outside) {
                i2 = i3;
            }
        }
        sheet.choice(fold2, app.personal.habits.Mind.OUTSIDE_LABELS, i2, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.16
            @Override // app.personal.habits.U.IntCb
            public void set(int i4) {
                app.personal.habits.Mind.Day.this.outside = i4 < 0 ? -1 : app.personal.habits.Mind.OUTSIDE_MINS[i4];
            }
        });
        arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.17
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Mind.Day.this.workout = app.personal.habits.JournalSheets.t(field);
            }
        });
        final java.util.ArrayList arrayList2 = new java.util.ArrayList();
        final java.util.ArrayList arrayList3 = new java.util.ArrayList();
        android.widget.LinearLayout fold3 = sheet.fold("sparkles", "Good things", app.personal.habits.Pal.PERI, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.18
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                java.util.Iterator it = arrayList3.iterator();
                while (it.hasNext()) {
                    if (!app.personal.habits.JournalSheets.t((android.widget.EditText) it.next()).isEmpty()) {
                        return true;
                    }
                }
                return false;
            }
        }, r17.first(copy.winList().isEmpty() && copy.pleasure.isEmpty() && copy.laughed.isEmpty() && copy.kindBy.isEmpty() && copy.kindTo.isEmpty()));
        java.util.List<java.lang.String> doneOn = view.doneOn(localDate);
        if (!doneOn.isEmpty()) {
            sheet.small(fold3, "You checked off today");
            android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, android.text.TextUtils.join(" · ", doneOn), 14.0f, app.personal.habits.Pal.SECOND, false);
            text2.setLineSpacing(0.0f, 1.15f);
            fold3.addView(text2);
        }
        sheet.small(fold3, "Today's wins, small ones count");
        int i4 = 0;
        while (true) {
            int i5 = i4;
            if (i5 >= 3) {
                break;
            }
            android.widget.EditText field2 = sheet.field(fold3, null, (i5 + 1) + ".", i5 < copy.wins.size() ? copy.wins.get(i5) : "");
            arrayList2.add(field2);
            arrayList3.add(field2);
            i4 = i5 + 1;
        }
        if (!doneOn.isEmpty()) {
            java.util.ArrayList<java.lang.String> arrayList4 = new java.util.ArrayList();
            for (java.lang.String str : doneOn) {
                if (arrayList4.size() < 6) {
                    arrayList4.add(str.replaceAll(" ×\\d+$", ""));
                }
            }
            final app.personal.habits.Flow flow = new app.personal.habits.Flow(mainActivity, app.personal.habits.U.dp(mainActivity, 6.0f));
            for (final java.lang.String str2 : arrayList4) {
                final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "+ " + str2, 13.0f, app.personal.habits.Pal.SECOND, false);
                text3.setPadding(app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 5.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 5.0f));
                text3.setBackground(app.personal.habits.Glass.pill(mainActivity, -787540439, 701755383, 16.0f));
                text3.setContentDescription("Add " + str2 + " as a win");
                app.personal.habits.U.tap(text3, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.19
                    @Override // java.lang.Runnable
                    public void run() {
                        for (android.widget.EditText editText8 : arrayList2) {
                            if (app.personal.habits.JournalSheets.t(editText8).isEmpty()) {
                                editText8.setText(str2);
                                flow.removeView(text3);
                                return;
                            }
                        }
                        mainActivity.toast("All three win lines are full");
                    }
                });
                flow.addView(text3, new android.view.ViewGroup.LayoutParams(-2, -2));
            }
            flow.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
            fold3.addView(flow, app.personal.habits.U.lp(-1, -2));
        }
        final android.widget.EditText field3 = sheet.field(fold3, "A small pleasure", "A song, a game moment, a cat…", copy.pleasure);
        final android.widget.EditText field4 = sheet.field(fold3, "Something that made you laugh", "", copy.laughed);
        final android.widget.EditText field5 = sheet.field(fold3, "A kind thing someone did or said", "", copy.kindBy);
        final android.widget.EditText field6 = sheet.field(fold3, "A kind thing you did", "", copy.kindTo);
        arrayList3.add(field3);
        arrayList3.add(field4);
        arrayList3.add(field5);
        arrayList3.add(field6);
        final app.personal.habits.Mind.Day day2 = copy;
        arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.20
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Mind.Day.this.wins.clear();
                java.util.Iterator it = arrayList2.iterator();
                while (it.hasNext()) {
                    app.personal.habits.Mind.Day.this.wins.add(app.personal.habits.JournalSheets.t((android.widget.EditText) it.next()));
                }
                while (!app.personal.habits.Mind.Day.this.wins.isEmpty() && app.personal.habits.Mind.Day.this.wins.get(app.personal.habits.Mind.Day.this.wins.size() - 1).isEmpty()) {
                    app.personal.habits.Mind.Day.this.wins.remove(app.personal.habits.Mind.Day.this.wins.size() - 1);
                }
                app.personal.habits.Mind.Day.this.pleasure = app.personal.habits.JournalSheets.t(field3);
                app.personal.habits.Mind.Day.this.laughed = app.personal.habits.JournalSheets.t(field4);
                app.personal.habits.Mind.Day.this.kindBy = app.personal.habits.JournalSheets.t(field5);
                app.personal.habits.Mind.Day.this.kindTo = app.personal.habits.JournalSheets.t(field6);
            }
        });
        final android.widget.EditText[] editTextArr3 = new android.widget.EditText[2];
        android.widget.LinearLayout fold4 = sheet.fold("users", "People", app.personal.habits.Glass.ACCENT, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.21
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                return (app.personal.habits.Mind.Day.this.people.isEmpty() && (editTextArr3[0] == null || app.personal.habits.JournalSheets.t(editTextArr3[0]).isEmpty()) && (editTextArr3[1] == null || app.personal.habits.JournalSheets.t(editTextArr3[1]).isEmpty())) ? false : true;
            }
        }, r17.first(copy.people.isEmpty() && copy.goodTalk.isEmpty() && copy.wife.isEmpty()));
        sheet.small(fold4, "Who you talked to");
        sheet.multi(fold4, (java.util.List) treeMap.get("people"), copy.people, "Name");
        final android.widget.EditText field7 = sheet.field(fold4, "A good interaction", "", copy.goodTalk);
        final android.widget.EditText field8 = sheet.field(fold4, "Time with your wife", "What you did together", copy.wife);
        editTextArr3[0] = field7;
        editTextArr3[1] = field8;
        arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.22
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Mind.Day.this.goodTalk = app.personal.habits.JournalSheets.t(field7);
                app.personal.habits.Mind.Day.this.wife = app.personal.habits.JournalSheets.t(field8);
            }
        });
        final android.widget.EditText[] editTextArr4 = new android.widget.EditText[1];
        android.widget.LinearLayout fold5 = sheet.fold("school", "Learning & hobbies", app.personal.habits.Pal.TEAL, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.23
            @Override // app.personal.habits.JournalSheets.Sheet.Filled
            public boolean is() {
                return (app.personal.habits.Mind.Day.this.learning.isEmpty() && app.personal.habits.Mind.Day.this.learnMin < 0 && (editTextArr4[0] == null || app.personal.habits.JournalSheets.t(editTextArr4[0]).isEmpty())) ? false : true;
            }
        }, r17.first(copy.learning.isEmpty() && copy.learnMin < 0 && copy.learnNote.isEmpty()));
        sheet.multi(fold5, (java.util.List) treeMap.get("learning"), copy.learning, "e.g. Guitar");
        sheet.small(fold5, "About how long?");
        final int[] iArr = {0, 15, 30, 45, 60, 90};
        int i6 = -1;
        for (int i7 = 0; i7 < iArr.length; i7++) {
            if (iArr[i7] == copy.learnMin) {
                i6 = i7;
            }
        }
        sheet.choice(fold5, new java.lang.String[]{"None", "15 min", "30 min", "45 min", "1 hr", "1.5 hr +"}, i6, new app.personal.habits.U.IntCb() { // from class: app.personal.habits.JournalSheets.24
            @Override // app.personal.habits.U.IntCb
            public void set(int i8) {
                app.personal.habits.Mind.Day.this.learnMin = i8 < 0 ? -1 : iArr[i8];
            }
        });
        final android.widget.EditText field9 = sheet.field(fold5, "What you worked on", "", copy.learnNote);
        editTextArr4[0] = field9;
        arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.25
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Mind.Day.this.learnNote = app.personal.habits.JournalSheets.t(field9);
            }
        });
        if (!copy.notes.isEmpty()) {
            final android.widget.EditText field10 = sheet.field(sheet.fold("note", "Notes", -4273445, new app.personal.habits.JournalSheets.Sheet.Filled() { // from class: app.personal.habits.JournalSheets.26
                @Override // app.personal.habits.JournalSheets.Sheet.Filled
                public boolean is() {
                    return (r1[0] == null || app.personal.habits.JournalSheets.t(r1[0]).isEmpty()) ? false : true;
                }
            }, false), null, "", copy.notes);
            final android.widget.EditText[] editTextArr5 = {field10};
            arrayList.add(new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.27
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Mind.Day.this.notes = app.personal.habits.JournalSheets.t(field10);
                }
            });
        }
        final boolean[] zArr2 = {app.personal.habits.Store.prefs(mainActivity).getBoolean("windSync", true)};
        android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
        hbox2.setPadding(app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 4.0f), 0);
        final android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, mainActivity.th, "", zArr2[0], app.personal.habits.Glass.ACCENT);
        final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.28
            @Override // java.lang.Runnable
            public void run() {
                chip2.setText(zArr2[0] ? "\ue00b  Check off matching habits" : "Check off matching habits");
                app.personal.habits.U.styleChip(mainActivity, mainActivity.th, chip2, zArr2[0], app.personal.habits.Glass.ACCENT);
            }
        };
        runnable.run();
        app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.29
            @Override // java.lang.Runnable
            public void run() {
                zArr2[0] = !zArr2[0];
                app.personal.habits.Store.prefs(mainActivity).edit().putBoolean("windSync", zArr2[0]).apply();
                runnable.run();
            }
        });
        hbox2.addView(chip2);
        sheet.body.addView(hbox2);
        android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, "Huel, staying vegan, meds and movement you log here also tick the habit with the same name.", 12.0f, -4273445, false);
        text4.setPadding(app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 4.0f), 0);
        sheet.body.addView(text4);
        sheet.done.setText(copy.evening ? "Save" : "Done for today");
        final boolean[] zArr3 = {false};
        app.personal.habits.U.tap(sheet.done, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.30
            @Override // java.lang.Runnable
            public void run() {
                zArr3[0] = true;
                sheet.done.performHapticFeedback(16);
                sheet.dlg.dismiss();
            }
        });
        final app.personal.habits.Mind.Day day3 = copy;
        final int i8 = eveningFilled;
        sheet.dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() { // from class: app.personal.habits.JournalSheets.31
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(android.content.DialogInterface dialogInterface) {
                java.util.Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    ((java.lang.Runnable) it.next()).run();
                }
                if (zArr3[0]) {
                    day3.evening = true;
                }
                if (!zArr3[0] && i8 >= 0 && day3.eveningFilled() == i8) {
                    app.personal.habits.Actions.saveDay(mainActivity, localDate, app.personal.habits.Store.view(mainActivity).journal.get(localDate), treeMap);
                    return;
                }
                java.util.List<java.lang.String> saveDay = app.personal.habits.Actions.saveDay(mainActivity, localDate, day3, treeMap, zArr2[0]);
                mainActivity.changed();
                if (!saveDay.isEmpty()) {
                    mainActivity.toast("Also checked off: " + android.text.TextUtils.join(", ", saveDay));
                } else if (zArr3[0]) {
                    mainActivity.toast("Day closed out. Sleep well.");
                }
                if (zArr3[0]) {
                    app.personal.habits.Obsidian.exportSoon(mainActivity);
                }
            }
        });
        sheet.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static java.lang.String t(android.widget.EditText editText) {
        return editText.getText().toString().trim();
    }

    static void history(final app.personal.habits.MainActivity mainActivity) {
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        final app.personal.habits.JournalSheets.Sheet sheet = new app.personal.habits.JournalSheets.Sheet(mainActivity, "Journal", "Looking back", app.personal.habits.Glass.ACCENT);
        sheet.done.setText("Close");
        app.personal.habits.U.tap(sheet.done, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.32
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.JournalSheets.Sheet.this.dlg.dismiss();
            }
        });
        android.widget.LinearLayout section = sheet.section("bell", "Reminders", "A nudge if you haven't written yet.", app.personal.habits.Glass.ACCENT);
        final int[] iArr = {view.morningAt, view.eveningAt};
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0);
        int i = 0;
        while (true) {
            final int i2 = i;
            if (i2 >= 2) {
                break;
            }
            final android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, "", iArr[i2] >= 0, app.personal.habits.Glass.ACCENT);
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.33
                @Override // java.lang.Runnable
                public void run() {
                    chip.setText((i2 == 0 ? "\ue007 Morning · " : "\ue008 Evening · ") + (iArr[i2] < 0 ? "off" : app.personal.habits.U.time(mainActivity, iArr[i2])));
                    app.personal.habits.U.styleChip(mainActivity, mainActivity.th, chip, iArr[i2] >= 0, app.personal.habits.Glass.ACCENT);
                }
            };
            runnable.run();
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.34
                @Override // java.lang.Runnable
                public void run() {
                    int i3;
                    if (iArr[i2] >= 0) {
                        i3 = iArr[i2];
                    } else {
                        i3 = i2 == 0 ? 480 : 1260;
                    }
                    android.app.TimePickerDialog timePickerDialog = new android.app.TimePickerDialog(mainActivity, new android.app.TimePickerDialog.OnTimeSetListener() { // from class: app.personal.habits.JournalSheets.34.1
                        @Override // android.app.TimePickerDialog.OnTimeSetListener
                        public void onTimeSet(android.widget.TimePicker timePicker, int i4, int i5) {
                            iArr[i2] = (i4 * 60) + i5;
                            app.personal.habits.Actions.setJournalTimes(mainActivity, iArr[0], iArr[1]);
                            mainActivity.askNotificationPermission();
                            app.personal.habits.Actions.changed(mainActivity);
                            runnable.run();
                        }
                    }, i3 / 60, i3 % 60, android.text.format.DateFormat.is24HourFormat(mainActivity));
                    timePickerDialog.setButton(-3, "Off", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.JournalSheets.34.2
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(android.content.DialogInterface dialogInterface, int i4) {
                            iArr[i2] = -1;
                            app.personal.habits.Actions.setJournalTimes(mainActivity, iArr[0], iArr[1]);
                            app.personal.habits.Actions.changed(mainActivity);
                            runnable.run();
                        }
                    });
                    timePickerDialog.show();
                }
            });
            hbox.addView(chip, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
            i = i2 + 1;
        }
        hscroll(section, hbox);
        if (view.journal.isEmpty()) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Nothing yet. Your morning gratitude and evening wind-downs will collect here.", 14.0f, -4273445, false);
            text.setPadding(app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 16.0f), 0, 0);
            sheet.body.addView(text);
        } else {
            final java.util.ArrayList arrayList = new java.util.ArrayList(view.journal.descendingKeySet());
            final java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Day> treeMap = view.journal;
            final android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            sheet.body.addView(vbox);
            final int[] iArr2 = {0};
            final android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, mainActivity.th, "Show more", false, app.personal.habits.Glass.ACCENT);
            java.lang.Runnable runnable2 = new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.35
                @Override // java.lang.Runnable
                public void run() {
                    int min = java.lang.Math.min(arrayList.size(), iArr2[0] + 20);
                    for (int i3 = iArr2[0]; i3 < min; i3++) {
                        vbox.addView(app.personal.habits.JournalSheets.dayCard(mainActivity, sheet, (java.time.LocalDate) arrayList.get(i3), (app.personal.habits.Mind.Day) treeMap.get(arrayList.get(i3))), app.personal.habits.U.margins(-1, -2, 0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0));
                    }
                    iArr2[0] = min;
                    chip2.setVisibility(min >= arrayList.size() ? 8 : 0);
                }
            };
            app.personal.habits.U.tap(chip2, runnable2);
            runnable2.run();
            android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
            hbox2.setGravity(17);
            hbox2.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
            hbox2.addView(chip2);
            sheet.body.addView(hbox2);
        }
        sheet.show();
    }

    private static void hscroll(android.widget.LinearLayout linearLayout, android.widget.LinearLayout linearLayout2) {
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(linearLayout.getContext());
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout2);
        linearLayout.addView(horizontalScrollView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static android.view.View dayCard(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.JournalSheets.Sheet sheet, final java.time.LocalDate localDate, app.personal.habits.Mind.Day day) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setBackground(app.personal.habits.Glass.card(mainActivity, 18.0f));
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 14.0f));
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, when(localDate).toUpperCase(), 11.5f, app.personal.habits.Glass.ACCENT, true);
        text.setLetterSpacing(0.08f);
        vbox.addView(text);
        if (day.gratitude != null && !day.gratitude.isEmpty()) {
            sub(mainActivity, vbox, "\ue007  Grateful for");
            java.util.Iterator<java.lang.String> it = day.gratitude.lines.iterator();
            while (it.hasNext()) {
                java.lang.String next = it.next();
                if (!next.trim().isEmpty()) {
                    line(mainActivity, vbox, "• " + next.trim());
                }
            }
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (day.sleep > 0) {
            arrayList.add("Slept " + app.personal.habits.Mind.SLEEP_NAMES[day.sleep - 1].toLowerCase());
        }
        java.lang.String join = join(" · ", day.breakfast, day.lunch, day.dinner);
        if (!join.isEmpty()) {
            arrayList.add("Ate: " + join);
        }
        if (!day.moves.isEmpty()) {
            arrayList.add("Moved: " + join(", ", (java.lang.String[]) day.moves.toArray(new java.lang.String[0])));
        }
        if (day.outside > 0) {
            arrayList.add("Outside: " + app.personal.habits.Mind.OUTSIDE_LABELS[indexOf(app.personal.habits.Mind.OUTSIDE_MINS, day.outside)]);
        }
        if (!day.wife.isEmpty()) {
            arrayList.add("With your wife: " + day.wife);
        }
        if (!day.learning.isEmpty()) {
            arrayList.add("Learning: " + join(", ", (java.lang.String[]) day.learning.toArray(new java.lang.String[0])));
        }
        if (!day.winList().isEmpty() || !arrayList.isEmpty() || day.evening) {
            sub(mainActivity, vbox, "\ue008  Wind-down");
            java.util.Iterator<java.lang.String> it2 = day.winList().iterator();
            while (it2.hasNext()) {
                line(mainActivity, vbox, "\ue009 " + it2.next());
            }
            java.util.Iterator it3 = arrayList.iterator();
            while (it3.hasNext()) {
                line(mainActivity, vbox, (java.lang.String) it3.next());
            }
            if (!day.pleasure.isEmpty()) {
                line(mainActivity, vbox, "Small pleasure: " + day.pleasure);
            }
            if (!day.laughed.isEmpty()) {
                line(mainActivity, vbox, "Laughed at: " + day.laughed);
            }
        }
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
        android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, "Morning", false, app.personal.habits.Glass.ACCENT);
        android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, mainActivity.th, "Evening", false, app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.36
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.JournalSheets.Sheet.this.dlg.dismiss();
                app.personal.habits.JournalSheets.morning(mainActivity, localDate);
            }
        });
        app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.37
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.JournalSheets.Sheet.this.dlg.dismiss();
                app.personal.habits.JournalSheets.evening(mainActivity, localDate);
            }
        });
        hbox.addView(chip, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
        hbox.addView(chip2);
        vbox.addView(hbox);
        return vbox;
    }

    private static int indexOf(int[] iArr, int i) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (iArr[i2] == i) {
                return i2;
            }
        }
        return 0;
    }

    private static void sub(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, str, 12.5f, -4273445, true);
        text.setPadding(0, app.personal.habits.U.dp(mainActivity, 8.0f), 0, app.personal.habits.U.dp(mainActivity, 2.0f));
        linearLayout.addView(text);
    }

    private static void line(app.personal.habits.MainActivity mainActivity, android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, str, 14.5f, app.personal.habits.Pal.TEXT, false);
        text.setLineSpacing(0.0f, 1.1f);
        text.setPadding(0, app.personal.habits.U.dp(mainActivity, 2.0f), 0, 0);
        linearLayout.addView(text);
    }

    private static java.lang.String join(java.lang.String str, java.lang.String... strArr) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (java.lang.String str2 : strArr) {
            if (str2 != null && !str2.trim().isEmpty()) {
                if (sb.length() > 0) {
                    sb.append(str);
                }
                sb.append(str2.trim());
            }
        }
        return sb.toString();
    }

    static android.view.View todayCard(final app.personal.habits.MainActivity mainActivity, app.personal.habits.Store.Data data, final java.time.LocalDate localDate, boolean z) {
        java.lang.String str;
        java.lang.String str2;
        app.personal.habits.Mind.Day day = data.journal.get(localDate);
        boolean z2 = day != null && day.morningDone();
        boolean z3 = day != null && day.evening;
        boolean evening = app.personal.habits.Clock.evening();
        boolean z4 = z || !(z2 || evening);
        boolean z5 = z || (!z3 && evening);
        if (!z && !z4 && !z5) {
            if (!z2 && !z3) {
                return null;
            }
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            if (z2) {
                sb.append("\ue007").append(" Gratitude done");
            }
            if (z3) {
                sb.append(sb.length() > 0 ? "   ·   " : "").append("\ue008").append(" Wind-down done");
            }
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, sb.toString(), 13.0f, -4273445, true);
            text.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 10.0f));
            text.setBackground(app.personal.habits.Glass.card(mainActivity, 18.0f));
            app.personal.habits.U.tap(text, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.38
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.MainActivity.this.openTab(3);
                }
            });
            return text;
        }
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setBackground(app.personal.habits.Glass.card(mainActivity));
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 6.0f));
        if (z4) {
            int filled = (day == null || day.gratitude == null) ? 0 : day.gratitude.filled();
            int journalStreak = app.personal.habits.Mind.journalStreak(data.journal, localDate, app.personal.habits.Mind.MORNING_OK);
            int i = app.personal.habits.Glass.ACCENT;
            if (z2) {
                str2 = "Done" + (journalStreak > 1 ? " · \ue001 " + journalStreak : "");
            } else if (filled > 0) {
                str2 = filled + " of 3";
            } else {
                str2 = "3 good things" + (journalStreak > 0 ? " · \ue001 " + journalStreak : "");
            }
            vbox.addView(row(mainActivity, "sun", i, "Morning gratitude", str2, z2, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.39
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalSheets.morning(app.personal.habits.MainActivity.this, localDate);
                }
            }));
        }
        if (z5) {
            int eveningFilled = day == null ? 0 : day.eveningFilled();
            int journalStreak2 = app.personal.habits.Mind.journalStreak(data.journal, localDate, app.personal.habits.Mind.EVENING_OK);
            if (z3) {
                str = "Done" + (journalStreak2 > 1 ? " · \ue001 " + journalStreak2 : "");
            } else if (eveningFilled > 0) {
                str = "Started · " + eveningFilled + " filled in";
            } else {
                str = "Food, body, good things, people" + (journalStreak2 > 0 ? " · \ue001 " + journalStreak2 : "");
            }
            vbox.addView(row(mainActivity, "moon", app.personal.habits.Pal.VIOLET, "Evening wind-down", str, z3, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.40
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalSheets.evening(app.personal.habits.MainActivity.this, localDate);
                }
            }));
        }
        if (z) {
            android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, "History & reminders  ›", 12.5f, -4273445, true);
            text2.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            app.personal.habits.U.tap(text2, new java.lang.Runnable() { // from class: app.personal.habits.JournalSheets.41
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.JournalSheets.history(app.personal.habits.MainActivity.this);
                }
            });
            vbox.addView(text2);
        }
        return vbox;
    }

    private static android.view.View row(app.personal.habits.MainActivity mainActivity, java.lang.String str, int i, java.lang.String str2, java.lang.String str3, boolean z, java.lang.Runnable runnable) {
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setPadding(app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 10.0f), app.personal.habits.U.dp(mainActivity, 10.0f));
        if (z) {
            str = "check";
        }
        android.widget.ImageView view = app.personal.habits.Ico.view(mainActivity, str, z ? app.personal.habits.Pal.INK : app.personal.habits.U.lighten(i), 20);
        int dp = app.personal.habits.U.dp(mainActivity, 9.0f);
        view.setPadding(dp, dp, dp, dp);
        view.setBackground(z ? app.personal.habits.U.oval(i) : app.personal.habits.Glass.pill(mainActivity, app.personal.habits.Ring.alpha(i, 28), app.personal.habits.Ring.alpha(i, 102), 30.0f));
        hbox.addView(view, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 40.0f), app.personal.habits.U.dp(mainActivity, 40.0f)));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0, 0);
        vbox.addView(app.personal.habits.U.text(mainActivity, str2, 15.5f, app.personal.habits.Pal.TEXT, true));
        android.widget.TextView text = app.personal.habits.U.text(mainActivity, str3, 12.5f, z ? app.personal.habits.U.lighten(i) : -4273445, false);
        text.setSingleLine(true);
        text.setEllipsize(android.text.TextUtils.TruncateAt.END);
        vbox.addView(text);
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        hbox.addView(app.personal.habits.Ico.view(mainActivity, "chevron-right", 1727067386, 18));
        hbox.setContentDescription(str2 + ". " + app.personal.habits.Glyph.plain(str3));
        app.personal.habits.U.tap(hbox, runnable);
        return hbox;
    }
}
