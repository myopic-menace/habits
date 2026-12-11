package app.personal.habits;

/* loaded from: classes.dex */
final class LogDialog {
    private LogDialog() {
    }

    static void show(final app.personal.habits.MainActivity mainActivity, final java.lang.String str, final java.time.LocalDate localDate) {
        java.lang.String str2;
        app.personal.habits.Habit habit = app.personal.habits.Store.view(mainActivity).habit(str);
        if (habit != null) {
            boolean z = habit.kind == 2;
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f));
            vbox.addView(app.personal.habits.U.text(mainActivity, (z ? "Minutes on " : "Total for ") + app.personal.habits.U.date(localDate, app.personal.habits.Clock.today()).toLowerCase() + ((habit.kind != 1 || habit.unit.isEmpty()) ? "" : " (" + habit.unit + ")"), 13.0f, -4273445, false));
            final android.widget.EditText editText = new android.widget.EditText(mainActivity);
            editText.setInputType(8194);
            editText.setTextSize(28.0f);
            editText.setGravity(17);
            editText.setTextColor(app.personal.habits.Pal.TEXT);
            double value = habit.value(localDate);
            if (value > 0.0d) {
                if (z) {
                    value = java.lang.Math.round(value);
                }
                str2 = app.personal.habits.Habit.num(value);
            } else {
                str2 = "";
            }
            editText.setText(str2);
            editText.setSelectAllOnFocus(true);
            vbox.addView(editText);
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            hbox.setGravity(17);
            double[] dArr = z ? new double[]{5.0d, 10.0d, 15.0d, 30.0d} : new double[]{habit.step, habit.step * 2.0d, habit.step * 5.0d, habit.step * 10.0d};
            int length = dArr.length;
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= length) {
                    break;
                }
                final double d = dArr[i2];
                android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, mainActivity.th, "+" + (z ? app.personal.habits.Habit.minutes(d) : app.personal.habits.Habit.num(d)), false, app.personal.habits.Glass.ACCENT);
                app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.LogDialog.1
                    @Override // java.lang.Runnable
                    public void run() {
                        double d2;
                        try {
                            d2 = java.lang.Double.parseDouble(editText.getText().toString().trim());
                        } catch (java.lang.Exception e) {
                            d2 = 0.0d;
                        }
                        editText.setText(app.personal.habits.Habit.num(d2 + d));
                    }
                });
                hbox.addView(chip, app.personal.habits.U.margins(-2, -2, app.personal.habits.U.dp(mainActivity, 3.0f), app.personal.habits.U.dp(mainActivity, 8.0f), app.personal.habits.U.dp(mainActivity, 3.0f), 0));
                i = i2 + 1;
            }
            vbox.addView(hbox);
            if (habit.kind != 0) {
                android.widget.TextView text = app.personal.habits.U.text(mainActivity, "Goal: " + habit.goalText(), 12.0f, -4273445, false);
                text.setGravity(17);
                text.setPadding(0, app.personal.habits.U.dp(mainActivity, 12.0f), 0, 0);
                vbox.addView(text);
            }
            final android.app.AlertDialog create = app.personal.habits.U.dialog(mainActivity).setTitle(habit.name).setView(vbox).setPositiveButton("Save", (android.content.DialogInterface.OnClickListener) null).setNeutralButton("Clear", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).create();
            if (create.getWindow() != null) {
                create.getWindow().setSoftInputMode(4);
            }
            create.show();
            editText.requestFocus();
            create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.LogDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view) {
                    double d2;
                    try {
                        d2 = java.lang.Double.parseDouble(editText.getText().toString().trim());
                    } catch (java.lang.Exception e) {
                        d2 = 0.0d;
                    }
                    app.personal.habits.Actions.setHabitValue(mainActivity, str, localDate, java.lang.Math.max(0.0d, d2));
                    create.dismiss();
                    mainActivity.changed();
                }
            });
            create.getButton(-3).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.LogDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view) {
                    app.personal.habits.Actions.setHabitValue(app.personal.habits.MainActivity.this, str, localDate, 0.0d);
                    create.dismiss();
                    app.personal.habits.MainActivity.this.changed();
                }
            });
        }
    }
}
