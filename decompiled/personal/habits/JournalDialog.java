package app.personal.habits;

/* loaded from: classes.dex */
final class JournalDialog {
    private JournalDialog() {
    }

    static void show(final app.personal.habits.MainActivity mainActivity, final java.lang.String str, final java.time.LocalDate localDate) {
        final app.personal.habits.Habit habit = app.personal.habits.Store.view(mainActivity).habit(str);
        if (habit != null) {
            final app.personal.habits.Mind.Pack pack = app.personal.habits.Mind.pack(habit.pack);
            java.time.LocalDate localDate2 = app.personal.habits.Clock.today();
            app.personal.habits.Mind.Entry entry = habit.entries.get(localDate);
            final int max = java.lang.Math.max(1, habit.lines);
            final int[] iArr = {0};
            final java.lang.String[] strArr = new java.lang.String[1];
            strArr[0] = (entry == null || entry.prompt.isEmpty()) ? app.personal.habits.Mind.prompt(pack, habit.id, localDate, 0) : entry.prompt;
            android.widget.ScrollView scrollView = new android.widget.ScrollView(mainActivity);
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            scrollView.addView(vbox);
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, (localDate.equals(localDate2) ? "TODAY" : localDate.format(java.time.format.DateTimeFormatter.ofPattern("EEE, MMM d")).toUpperCase()) + " · " + habit.name.toUpperCase(), 11.5f, app.personal.habits.U.lighten(habit.color), true);
            text.setLetterSpacing(0.08f);
            vbox.addView(text);
            if (!strArr[0].isEmpty()) {
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
                hbox.setGravity(48);
                final android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, strArr[0], 20.0f, app.personal.habits.Pal.TEXT, false);
                text2.setTypeface(app.personal.habits.U.light());
                text2.setLineSpacing(0.0f, 1.1f);
                text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
                hbox.addView(text2, app.personal.habits.U.weight(1.0f));
                if (pack.prompts.length > 1) {
                    android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "arrows-shuffle", -4273445, 36, false);
                    iconButton.setContentDescription("Different prompt");
                    app.personal.habits.U.tap(iconButton, new java.lang.Runnable() { // from class: app.personal.habits.JournalDialog.1
                        @Override // java.lang.Runnable
                        public void run() {
                            int[] iArr2 = iArr;
                            iArr2[0] = iArr2[0] + 1;
                            java.lang.String prompt = app.personal.habits.Mind.prompt(pack, habit.id, localDate, iArr[0]);
                            if (prompt.equals(strArr[0])) {
                                app.personal.habits.Mind.Pack pack2 = pack;
                                java.lang.String str2 = habit.id;
                                java.time.LocalDate localDate3 = localDate;
                                int[] iArr3 = iArr;
                                int i = iArr3[0] + 1;
                                iArr3[0] = i;
                                prompt = app.personal.habits.Mind.prompt(pack2, str2, localDate3, i);
                            }
                            strArr[0] = prompt;
                            text2.setText(prompt);
                        }
                    });
                    hbox.addView(iconButton);
                }
                vbox.addView(hbox);
            }
            final java.util.ArrayList arrayList = new java.util.ArrayList();
            for (int i = 0; i < max; i++) {
                android.widget.EditText editText = new android.widget.EditText(mainActivity);
                editText.setHint(app.personal.habits.Mind.label(pack, i));
                editText.setInputType(147457);
                editText.setMinLines(max == 1 ? 4 : 1);
                editText.setGravity(8388659);
                if (entry != null && i < entry.lines.size()) {
                    editText.setText(entry.lines.get(i));
                }
                vbox.addView(editText, app.personal.habits.U.margins(-1, -2, 0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0));
                arrayList.add(editText);
            }
            android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, "It counts once every line has something in it. A few words is plenty.", 12.0f, -4273445, false);
            text3.setPadding(0, app.personal.habits.U.dp(mainActivity, 10.0f), 0, 0);
            if (max > 1) {
                vbox.addView(text3);
            }
            final android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle(pack == app.personal.habits.Mind.CUSTOM ? habit.name : pack.name).setView(scrollView).setPositiveButton("Save", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
            if (create.getWindow() != null && (entry == null || entry.isEmpty())) {
                create.getWindow().setSoftInputMode(4);
            }
            create.show();
            ((android.widget.EditText) arrayList.get(0)).requestFocus();
            create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.JournalDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view) {
                    final app.personal.habits.Mind.Entry entry2 = new app.personal.habits.Mind.Entry();
                    entry2.prompt = strArr[0];
                    java.util.Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        entry2.lines.add(((android.widget.EditText) it.next()).getText().toString().trim());
                    }
                    boolean z = entry2.filled() == max;
                    view.performHapticFeedback(16);
                    create.dismiss();
                    mainActivity.undoable(z ? habit.name + " · saved" : "Saved · " + entry2.filled() + " of " + max, new java.lang.Runnable() { // from class: app.personal.habits.JournalDialog.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.saveEntry(mainActivity, str, localDate, entry2);
                        }
                    });
                }
            });
        }
    }
}
