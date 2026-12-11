package app.personal.habits;

/* loaded from: classes.dex */
final class QuickAddBar {
    private QuickAddBar() {
    }

    static android.view.View make(final app.personal.habits.MainActivity mainActivity, final java.lang.String str, final boolean z) {
        app.personal.habits.TodoList list = str == null ? null : app.personal.habits.Store.view(mainActivity).list(str);
        final boolean z2 = list != null && list.checklist();
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 2.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 2.0f));
        hbox.setBackground(app.personal.habits.Glass.card(mainActivity, 24.0f));
        hbox.addView(app.personal.habits.Ico.view(mainActivity, z2 ? "shopping-cart" : "sparkles", app.personal.habits.Glass.ACCENT, 20));
        final android.widget.EditText editText = new android.widget.EditText(mainActivity);
        editText.setBackground(null);
        editText.setSingleLine(true);
        editText.setTextSize(15.0f);
        editText.setTextColor(app.personal.habits.Pal.TEXT);
        editText.setHintTextColor(-4273445);
        editText.setHint(z2 ? "Add items: milk, eggs, bread" : "Add a task, e.g. “water plants every 2 days 8pm”");
        editText.setImeOptions(6);
        editText.setInputType(16385);
        android.widget.LinearLayout.LayoutParams weight = app.personal.habits.U.weight(1.0f);
        weight.leftMargin = app.personal.habits.U.dp(mainActivity, 8.0f);
        hbox.addView(editText, weight);
        final android.widget.ImageView iconButton = app.personal.habits.U.iconButton(mainActivity, "arrow-up", app.personal.habits.Glass.ACCENT, 36, true);
        iconButton.setVisibility(8);
        hbox.addView(iconButton);
        vbox.addView(hbox);
        final android.widget.TextView text = app.personal.habits.U.text(mainActivity, "", 12.0f, app.personal.habits.Glass.ACCENT, false);
        text.setPadding(app.personal.habits.U.dp(mainActivity, 16.0f), app.personal.habits.U.dp(mainActivity, 6.0f), app.personal.habits.U.dp(mainActivity, 8.0f), 0);
        text.setVisibility(8);
        vbox.addView(text);
        editText.addTextChangedListener(new android.text.TextWatcher() { // from class: app.personal.habits.QuickAddBar.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(android.text.Editable editable) {
                java.lang.String trim = editable.toString().trim();
                iconButton.setVisibility(trim.isEmpty() ? 8 : 0);
                java.lang.String describe = (z2 || trim.isEmpty()) ? "" : app.personal.habits.QuickAddBar.describe(mainActivity, trim, str);
                text.setText(describe);
                text.setVisibility(describe.isEmpty() ? 8 : 0);
            }
        });
        final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.QuickAddBar.2
            @Override // java.lang.Runnable
            public void run() {
                java.lang.String trim = editText.getText().toString().trim();
                if (!trim.isEmpty()) {
                    editText.setText("");
                    app.personal.habits.Store.Data snapshot = mainActivity.snapshot();
                    java.lang.String add = app.personal.habits.QuickAddBar.add(mainActivity, trim, str, z);
                    mainActivity.focusQuickAdd = true;
                    mainActivity.changed();
                    mainActivity.offerUndo(add, snapshot);
                }
            }
        };
        app.personal.habits.U.tap(iconButton, runnable);
        editText.setOnEditorActionListener(new android.widget.TextView.OnEditorActionListener() { // from class: app.personal.habits.QuickAddBar.3
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(android.widget.TextView textView, int i, android.view.KeyEvent keyEvent) {
                runnable.run();
                return true;
            }
        });
        if (mainActivity.focusQuickAdd) {
            mainActivity.focusQuickAdd = false;
            editText.post(new java.lang.Runnable() { // from class: app.personal.habits.QuickAddBar.4
                @Override // java.lang.Runnable
                public void run() {
                    editText.requestFocus();
                    android.view.inputmethod.InputMethodManager inputMethodManager = (android.view.inputmethod.InputMethodManager) mainActivity.getSystemService("input_method");
                    if (inputMethodManager != null) {
                        inputMethodManager.showSoftInput(editText, 1);
                    }
                }
            });
        }
        return vbox;
    }

    private static app.personal.habits.TodoList pick(app.personal.habits.Store.Data data, java.lang.String str, java.lang.String str2) {
        if (str2 != null) {
            java.lang.String lowerCase = str2.replace("-", "").replace("_", "").toLowerCase();
            java.util.Iterator<app.personal.habits.TodoList> it = data.lists.iterator();
            while (it.hasNext()) {
                app.personal.habits.TodoList next = it.next();
                if (next.name.replace(" ", "").toLowerCase().equals(lowerCase)) {
                    return next;
                }
            }
            java.util.Iterator<app.personal.habits.TodoList> it2 = data.lists.iterator();
            while (it2.hasNext()) {
                app.personal.habits.TodoList next2 = it2.next();
                if (next2.name.replace(" ", "").toLowerCase().startsWith(lowerCase)) {
                    return next2;
                }
            }
        }
        app.personal.habits.TodoList list = str == null ? null : data.list(str);
        if (list == null) {
            java.util.Iterator<app.personal.habits.TodoList> it3 = data.lists.iterator();
            while (it3.hasNext()) {
                app.personal.habits.TodoList next3 = it3.next();
                if (!next3.checklist()) {
                    return next3;
                }
            }
            return data.lists.get(0);
        }
        return list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static java.lang.String describe(app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2) {
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.QuickAdd.Result parse = app.personal.habits.QuickAdd.parse(str, localDate);
        if (!parse.hasSchedule()) {
            return "";
        }
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(mainActivity);
        app.personal.habits.TodoList pick = pick(view, str2, parse.listTag);
        java.lang.StringBuilder sb = new java.lang.StringBuilder("“" + parse.title + "”");
        if (pick.checklist()) {
            return sb.append("  →  ").append(pick.name).toString();
        }
        java.time.LocalDate due = parse.due(localDate, (java.time.LocalTime.now().getHour() * 60) + java.time.LocalTime.now().getMinute());
        java.lang.String repeatLabel = parse.toTodo().repeatLabel(view.weekStart);
        if (!repeatLabel.isEmpty()) {
            sb.append("  ·  \ue003 ").append(repeatLabel);
        }
        if (due != null) {
            sb.append(repeatLabel.isEmpty() ? "  ·  " : " from ").append(app.personal.habits.U.date(due, localDate));
        }
        if (parse.time >= 0) {
            sb.append("  ·  \ue002 ").append(app.personal.habits.U.time(mainActivity, parse.time));
        }
        if (parse.listTag != null || str2 == null) {
            sb.append("  ·  ").append(pick.name);
        }
        return sb.toString();
    }

    static java.lang.String add(app.personal.habits.MainActivity mainActivity, java.lang.String str, java.lang.String str2, boolean z) {
        app.personal.habits.Store.Data load = app.personal.habits.Store.load(mainActivity);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        app.personal.habits.TodoList list = str2 == null ? null : load.list(str2);
        if (list != null && list.checklist()) {
            int i = 0;
            for (java.lang.String str3 : str.split("[,\\n]")) {
                java.lang.String trim = str3.trim();
                if (!trim.isEmpty()) {
                    app.personal.habits.Todo todo = new app.personal.habits.Todo();
                    todo.id = app.personal.habits.Store.newId();
                    todo.listId = list.id;
                    todo.title = trim.substring(0, 1).toUpperCase() + trim.substring(1);
                    todo.order = load.nextOrder(list.id);
                    todo.flagged = z;
                    load.todos.add(todo);
                    i++;
                }
            }
            app.personal.habits.Store.save(mainActivity, load);
            return i == 1 ? "Added 1 item" : "Added " + i + " items";
        }
        app.personal.habits.QuickAdd.Result parse = app.personal.habits.QuickAdd.parse(str, localDate);
        app.personal.habits.TodoList pick = pick(load, str2, parse.listTag);
        app.personal.habits.Todo todo2 = parse.toTodo();
        todo2.id = app.personal.habits.Store.newId();
        todo2.listId = pick.id;
        todo2.order = load.nextOrder(pick.id);
        todo2.flagged = parse.flagged || z;
        if (pick.checklist()) {
            todo2.repeat = app.personal.habits.Repeat.NONE;
            todo2.time = -1;
        } else {
            todo2.due = parse.due(localDate, (java.time.LocalTime.now().getHour() * 60) + java.time.LocalTime.now().getMinute());
        }
        load.todos.add(todo2);
        app.personal.habits.Store.save(mainActivity, load);
        if (todo2.time >= 0) {
            mainActivity.askNotificationPermission();
        }
        java.lang.String repeatLabel = todo2.repeatLabel(load.weekStart);
        return "Added “" + todo2.title + "”" + (repeatLabel.isEmpty() ? "" : " · " + repeatLabel);
    }
}
