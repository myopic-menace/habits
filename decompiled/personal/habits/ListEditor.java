package app.personal.habits;

/* loaded from: classes.dex */
final class ListEditor {
    private ListEditor() {
    }

    static void show(final app.personal.habits.MainActivity mainActivity, java.lang.String str) {
        final int i;
        final app.personal.habits.U.Theme theme = mainActivity.th;
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        final app.personal.habits.TodoList list = str == null ? null : view.list(str);
        if (str == null || list != null) {
            final int[] iArr = new int[1];
            iArr[0] = list != null ? list.color : app.personal.habits.Store.PALETTE[(view.lists.size() + 1) % app.personal.habits.Store.PALETTE.length];
            final int[] iArr2 = new int[1];
            iArr2[0] = list != null ? list.type : 0;
            final int[] iArr3 = new int[1];
            iArr3[0] = list != null ? list.sort : 0;
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
            vbox.setPadding(app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 22.0f), app.personal.habits.U.dp(mainActivity, 8.0f));
            final android.widget.EditText editText = new android.widget.EditText(mainActivity);
            editText.setHint("List name, e.g. Home or Groceries");
            editText.setSingleLine(true);
            editText.setInputType(8193);
            if (list != null) {
                editText.setText(list.name);
            }
            vbox.addView(editText);
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Kind"));
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chip = app.personal.habits.U.chip(mainActivity, theme, "Tasks", false, app.personal.habits.Glass.ACCENT);
            final android.widget.TextView chip2 = app.personal.habits.U.chip(mainActivity, theme, "Checklist / shopping", false, app.personal.habits.Glass.ACCENT);
            hbox.addView(chip, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
            hbox.addView(chip2);
            vbox.addView(hbox);
            final android.widget.TextView text = app.personal.habits.U.text(mainActivity, "", 12.0f, -4273445, false);
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 6.0f), 0, 0);
            vbox.addView(text);
            final android.widget.TextView label = app.personal.habits.U.label(mainActivity, theme, "Sort");
            vbox.addView(label);
            final android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
            final android.widget.TextView chip3 = app.personal.habits.U.chip(mainActivity, theme, "By date", false, app.personal.habits.Glass.ACCENT);
            final android.widget.TextView chip4 = app.personal.habits.U.chip(mainActivity, theme, "My order", false, app.personal.habits.Glass.ACCENT);
            hbox2.addView(chip3, app.personal.habits.U.margins(-2, -2, 0, 0, app.personal.habits.U.dp(mainActivity, 8.0f), 0));
            hbox2.addView(chip4);
            vbox.addView(hbox2);
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.1
                @Override // java.lang.Runnable
                public void run() {
                    java.lang.String str2;
                    app.personal.habits.U.styleChip(app.personal.habits.MainActivity.this, theme, chip, iArr2[0] == 0, app.personal.habits.Glass.ACCENT);
                    label.setVisibility(iArr2[0] == 0 ? 0 : 8);
                    hbox2.setVisibility(iArr2[0] == 0 ? 0 : 8);
                    app.personal.habits.U.styleChip(app.personal.habits.MainActivity.this, theme, chip3, iArr3[0] == 0, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(app.personal.habits.MainActivity.this, theme, chip4, iArr3[0] == 1, app.personal.habits.Glass.ACCENT);
                    app.personal.habits.U.styleChip(app.personal.habits.MainActivity.this, theme, chip2, iArr2[0] == 1, app.personal.habits.Glass.ACCENT);
                    android.widget.TextView textView = text;
                    if (iArr2[0] == 1) {
                        str2 = "No dates. Checked items move to “Got it” so you can re-add them in one tap.";
                    } else {
                        str2 = "Tasks with due dates, repeats and reminders.";
                    }
                    textView.setText(str2);
                }
            };
            runnable.run();
            app.personal.habits.U.tap(chip3, new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.2
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = 0;
                    runnable.run();
                }
            });
            app.personal.habits.U.tap(chip4, new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.3
                @Override // java.lang.Runnable
                public void run() {
                    iArr3[0] = 1;
                    runnable.run();
                }
            });
            app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.4
                @Override // java.lang.Runnable
                public void run() {
                    iArr2[0] = 0;
                    runnable.run();
                }
            });
            app.personal.habits.U.tap(chip2, new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.5
                @Override // java.lang.Runnable
                public void run() {
                    iArr2[0] = 1;
                    runnable.run();
                }
            });
            vbox.addView(app.personal.habits.U.label(mainActivity, theme, "Color"));
            final android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(mainActivity);
            final java.lang.Runnable[] runnableArr = new java.lang.Runnable[1];
            runnableArr[0] = new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.6
                @Override // java.lang.Runnable
                public void run() {
                    hbox3.removeAllViews();
                    for (final int i2 : app.personal.habits.Store.PALETTE) {
                        android.view.View view2 = new android.view.View(mainActivity);
                        android.graphics.drawable.GradientDrawable oval = app.personal.habits.U.oval(i2);
                        if (i2 == iArr[0]) {
                            oval.setStroke(app.personal.habits.U.dp(mainActivity, 3.0f), app.personal.habits.Pal.TEXT);
                        }
                        view2.setBackground(oval);
                        android.widget.LinearLayout.LayoutParams lp = app.personal.habits.U.lp(0, app.personal.habits.U.dp(mainActivity, 28.0f));
                        lp.weight = 1.0f;
                        lp.setMargins(app.personal.habits.U.dp(mainActivity, 3.0f), 0, app.personal.habits.U.dp(mainActivity, 3.0f), 0);
                        app.personal.habits.U.tap(view2, new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.6.1
                            @Override // java.lang.Runnable
                            public void run() {
                                iArr[0] = i2;
                                runnableArr[0].run();
                            }
                        });
                        hbox3.addView(view2, lp);
                    }
                }
            };
            runnableArr[0].run();
            vbox.addView(hbox3);
            android.app.AlertDialog.Builder negativeButton = app.personal.habits.U.dialog(mainActivity).setTitle(list == null ? "New list" : "Edit list").setView(vbox).setPositiveButton(list == null ? "Add" : "Save", (android.content.DialogInterface.OnClickListener) null).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null);
            if (list != null && view.lists.size() > 1) {
                int i2 = 0;
                java.util.Iterator<app.personal.habits.Todo> it = view.todos.iterator();
                while (true) {
                    i = i2;
                    if (!it.hasNext()) {
                        break;
                    } else {
                        i2 = list.id.equals(it.next().listId) ? i + 1 : i;
                    }
                }
                negativeButton.setNeutralButton("Delete", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.ListEditor.7
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(android.content.DialogInterface dialogInterface, int i3) {
                        app.personal.habits.MainActivity.this.undoable("Deleted list · " + list.name + (i > 0 ? " (" + i + ")" : ""), new java.lang.Runnable() { // from class: app.personal.habits.ListEditor.7.1
                            @Override // java.lang.Runnable
                            public void run() {
                                app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.MainActivity.this);
                                app.personal.habits.TodoList list2 = load.list(list.id);
                                if (list2 != null && load.lists.size() >= 2) {
                                    load.lists.remove(list2);
                                    for (int size = load.todos.size() - 1; size >= 0; size--) {
                                        if (list.id.equals(load.todos.get(size).listId)) {
                                            load.todos.remove(size);
                                        }
                                    }
                                    app.personal.habits.Store.save(app.personal.habits.MainActivity.this, load);
                                    app.personal.habits.MainActivity.this.setListFilter("");
                                }
                            }
                        });
                    }
                });
            }
            final android.app.AlertDialog create = negativeButton.create();
            if (list == null && create.getWindow() != null) {
                create.getWindow().setSoftInputMode(4);
            }
            create.show();
            final app.personal.habits.TodoList todoList = list;
            create.getButton(-1).setOnClickListener(new android.view.View.OnClickListener() { // from class: app.personal.habits.ListEditor.8
                @Override // android.view.View.OnClickListener
                public void onClick(android.view.View view2) {
                    java.lang.String trim = editText.getText().toString().trim();
                    if (trim.isEmpty()) {
                        mainActivity.toast("Give it a name");
                        return;
                    }
                    app.personal.habits.Store.Data load = app.personal.habits.Store.load(mainActivity);
                    if (todoList == null) {
                        app.personal.habits.TodoList todoList2 = new app.personal.habits.TodoList(app.personal.habits.Store.newId(), trim, iArr[0]);
                        todoList2.type = iArr2[0];
                        todoList2.sort = iArr3[0];
                        load.lists.add(todoList2);
                        mainActivity.setListFilter(todoList2.id);
                    } else {
                        app.personal.habits.TodoList list2 = load.list(todoList.id);
                        if (list2 != null) {
                            list2.name = trim;
                            list2.color = iArr[0];
                            list2.sort = iArr3[0];
                            if (list2.type != iArr2[0]) {
                                list2.type = iArr2[0];
                                java.util.Iterator<app.personal.habits.Todo> it2 = load.todos.iterator();
                                while (it2.hasNext()) {
                                    app.personal.habits.Todo next = it2.next();
                                    if (list2.id.equals(next.listId)) {
                                        if (list2.checklist()) {
                                            next.repeat = app.personal.habits.Repeat.NONE;
                                            next.due = null;
                                            next.time = -1;
                                        } else {
                                            next.checked = false;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    app.personal.habits.Store.save(mainActivity, load);
                    create.dismiss();
                    mainActivity.changed();
                }
            });
        }
    }
}
