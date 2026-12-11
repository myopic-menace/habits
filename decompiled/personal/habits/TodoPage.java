package app.personal.habits;

/* loaded from: classes.dex */
final class TodoPage {
    static final java.lang.String FLAGGED = "*flagged";
    private final app.personal.habits.MainActivity a;
    static final java.util.Comparator<app.personal.habits.Todo> ORDER = new java.util.Comparator<app.personal.habits.Todo>() { // from class: app.personal.habits.TodoPage.1
        @Override // java.util.Comparator
        public int compare(app.personal.habits.Todo todo, app.personal.habits.Todo todo2) {
            if (todo.due == null || todo2.due == null) {
                if (todo.due != null) {
                    return -1;
                }
                if (todo2.due != null) {
                    return 1;
                }
            } else {
                int compareTo = todo.due.compareTo((java.time.chrono.ChronoLocalDate) todo2.due);
                if (compareTo != 0) {
                    return compareTo;
                }
            }
            if (todo.flagged != todo2.flagged) {
                return !todo.flagged ? 1 : -1;
            }
            int i = todo.time < 0 ? 1440 : todo.time;
            int i2 = todo2.time >= 0 ? todo2.time : 1440;
            if (i != i2) {
                return i >= i2 ? 1 : -1;
            }
            if (todo.order != todo2.order) {
                return todo.order >= todo2.order ? 1 : -1;
            }
            return todo.title.compareToIgnoreCase(todo2.title);
        }
    };
    static final java.util.Comparator<app.personal.habits.Todo> MANUAL = new java.util.Comparator<app.personal.habits.Todo>() { // from class: app.personal.habits.TodoPage.2
        @Override // java.util.Comparator
        public int compare(app.personal.habits.Todo todo, app.personal.habits.Todo todo2) {
            if (todo.order != todo2.order) {
                return todo.order < todo2.order ? -1 : 1;
            }
            return todo.title.compareToIgnoreCase(todo2.title);
        }
    };

    TodoPage(app.personal.habits.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    private int dp(float f) {
        return app.personal.habits.U.dp(this.a, f);
    }

    static boolean anyFlagged(app.personal.habits.Store.Data data) {
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (next.flagged && !next.checked) {
                return true;
            }
        }
        return false;
    }

    void render(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data) {
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        boolean equals = FLAGGED.equals(this.a.listFilter);
        if (!this.a.listFilter.isEmpty() && !equals && data.list(this.a.listFilter) == null) {
            this.a.setListFilter("");
        }
        app.personal.habits.TodoList list = (this.a.listFilter.isEmpty() || equals) ? null : data.list(this.a.listFilter);
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
        hbox.addView(listChip("All", "", app.personal.habits.Glass.ACCENT));
        if (equals || anyFlagged(data)) {
            hbox.addView(listChip("\ue004 Flagged", FLAGGED, app.personal.habits.Pal.PERI));
        }
        java.util.Iterator<app.personal.habits.TodoList> it = data.lists.iterator();
        while (it.hasNext()) {
            app.personal.habits.TodoList next = it.next();
            hbox.addView(listChip(next.name, next.id, next.color));
        }
        android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, "+ List", false, app.personal.habits.Glass.ACCENT);
        chip.setTextColor(app.personal.habits.Glass.ACCENT);
        app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.3
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.ListEditor.show(app.personal.habits.TodoPage.this.a, null);
            }
        });
        hbox.addView(chip);
        horizontalScrollView.addView(hbox);
        linearLayout.addView(horizontalScrollView, app.personal.habits.U.margins(-1, -2, 0, dp(2.0f), 0, dp(12.0f)));
        linearLayout.addView(app.personal.habits.QuickAddBar.make(this.a, list == null ? null : list.id, equals), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(4.0f)));
        if (list != null && list.checklist()) {
            renderChecklist(linearLayout, data, list);
            return;
        }
        java.util.List<app.personal.habits.Todo> arrayList = new java.util.ArrayList<>();
        java.util.List<app.personal.habits.Todo> arrayList2 = new java.util.ArrayList<>();
        java.util.List<app.personal.habits.Todo> arrayList3 = new java.util.ArrayList<>();
        java.util.List<app.personal.habits.Todo> arrayList4 = new java.util.ArrayList<>();
        java.util.Iterator<app.personal.habits.Todo> it2 = data.todos.iterator();
        int i = 0;
        while (it2.hasNext()) {
            app.personal.habits.Todo next2 = it2.next();
            app.personal.habits.TodoList listOf = data.listOf(next2);
            if (equals) {
                if (next2.flagged && !next2.checked) {
                    int i2 = i + 1;
                    if (next2.due != null || listOf.checklist()) {
                        arrayList3.add(next2);
                    } else if (next2.due.isBefore(localDate)) {
                        arrayList.add(next2);
                    } else if (next2.due.equals(localDate)) {
                        arrayList2.add(next2);
                    } else {
                        arrayList4.add(next2);
                    }
                    i = i2;
                }
            } else if (!listOf.checklist()) {
                if (list != null && !list.id.equals(listOf.id)) {
                }
                int i22 = i + 1;
                if (next2.due != null) {
                }
                arrayList3.add(next2);
                i = i22;
            }
        }
        boolean z = list == null && data.lists.size() > 1;
        if (i == 0 && (list != null || equals)) {
            empty(linearLayout, equals ? "No flagged tasks. Flag one from its menu, or add “!” when typing it." : "Nothing here yet. Type above to add a task. Tasks can repeat (every few days, on certain weekdays or dates, each quarter…) and come back on their own when they're due.");
        } else if (arrayList.isEmpty() && arrayList2.isEmpty() && onlyQuests(arrayList3) && i > 0) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, "All caught up", 16.0f, -4273445, true);
            text.setPadding(dp(4.0f), dp(14.0f), 0, dp(4.0f));
            linearLayout.addView(text);
        }
        if (list != null && list.manual()) {
            java.util.List<app.personal.habits.Todo> arrayList5 = new java.util.ArrayList<>(arrayList);
            arrayList5.addAll(arrayList2);
            arrayList5.addAll(arrayList3);
            java.util.Collections.sort(arrayList5, MANUAL);
            java.util.Collections.sort(arrayList4, MANUAL);
            section(linearLayout, "arrows-sort", "Due now", app.personal.habits.Glass.ACCENT, arrayList5, data, localDate, false);
            section(linearLayout, "calendar", "Upcoming", -4273445, arrayList4, data, localDate, false);
        } else {
            java.util.Collections.sort(arrayList, ORDER);
            java.util.Collections.sort(arrayList2, ORDER);
            java.util.Collections.sort(arrayList3, ORDER);
            questsLast(arrayList3);
            java.util.Collections.sort(arrayList4, ORDER);
            section(linearLayout, "alert-circle", "Overdue", app.personal.habits.Pal.ROSE, arrayList, data, localDate, z);
            section(linearLayout, "calendar-event", "Today", app.personal.habits.Glass.ACCENT, arrayList2, data, localDate, z);
            section(linearLayout, "inbox", "Anytime", app.personal.habits.Glass.ACCENT, arrayList3, data, localDate, z);
            section(linearLayout, "calendar", "Upcoming", -4273445, arrayList4, data, localDate, z);
        }
        if (list == null && !equals) {
            java.util.Iterator<app.personal.habits.TodoList> it3 = data.lists.iterator();
            while (it3.hasNext()) {
                app.personal.habits.TodoList next3 = it3.next();
                if (next3.checklist()) {
                    java.util.ArrayList arrayList6 = new java.util.ArrayList();
                    java.util.Iterator<app.personal.habits.Todo> it4 = data.todos.iterator();
                    while (it4.hasNext()) {
                        app.personal.habits.Todo next4 = it4.next();
                        if (next3.id.equals(next4.listId) && !next4.checked) {
                            arrayList6.add(next4);
                        }
                    }
                    if (!arrayList6.isEmpty()) {
                        java.util.Collections.sort(arrayList6, MANUAL);
                        linearLayout.addView(app.personal.habits.U.header(this.a, "shopping-cart", next3.name, java.lang.String.valueOf(arrayList6.size()), app.personal.habits.U.lighten(next3.color)));
                        java.util.Iterator it5 = arrayList6.iterator();
                        while (it5.hasNext()) {
                            linearLayout.addView(row(this.a, (app.personal.habits.Todo) it5.next(), data, localDate, false), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
                        }
                    }
                }
            }
            if (i == 0 && data.todos.isEmpty()) {
                empty(linearLayout, "Type above to add your first task, e.g. “mop weekly” or “pay rent 1st monthly”.");
            }
        }
        hint(linearLayout, "Swipe right to finish · left to delete · long-press to postpone or flag");
    }

    void renderReorder(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data, final app.personal.habits.TodoList todoList) {
        java.util.ArrayList<app.personal.habits.Todo> arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (todoList.id.equals(next.listId) && (!todoList.checklist() || !next.checked)) {
                arrayList.add(next);
            }
        }
        java.util.Collections.sort(arrayList, todoList.manual() ? MANUAL : ORDER);
        android.widget.TextView text = app.personal.habits.U.text(this.a, todoList.checklist() ? "Drag the handles to put items in the order you shop." : "Drag the handles to set the order. This list will show tasks in your order.", 13.0f, -4273445, false);
        text.setPadding(dp(4.0f), dp(4.0f), 0, dp(10.0f));
        linearLayout.addView(text);
        if (arrayList.isEmpty()) {
            empty(linearLayout, "Nothing to reorder yet.");
            return;
        }
        app.personal.habits.DragList dragList = new app.personal.habits.DragList(this.a);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        for (app.personal.habits.Todo todo : arrayList) {
            android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
            hbox.setPadding(dp(14.0f), dp(10.0f), dp(6.0f), dp(10.0f));
            hbox.setBackground(app.personal.habits.Glass.card(this.a, 20.0f));
            android.view.View view = new android.view.View(this.a);
            view.setBackground(app.personal.habits.U.oval(todoList.color));
            hbox.addView(view, app.personal.habits.U.lp(dp(10.0f), dp(10.0f)));
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setPadding(dp(14.0f), 0, 0, 0);
            vbox.addView(app.personal.habits.U.text(this.a, (todo.flagged ? "\ue004 " : "") + todo.title, 15.0f, app.personal.habits.Pal.TEXT, true));
            if (todo.due != null && !todoList.checklist()) {
                vbox.addView(app.personal.habits.U.text(this.a, app.personal.habits.U.date(todo.due, localDate) + (todo.repeat != app.personal.habits.Repeat.NONE ? "  ·  \ue003 " + todo.repeatLabel(data.weekStart) : ""), 12.0f, todo.overdue(localDate) ? app.personal.habits.Pal.ROSE : -4273445, false));
            }
            hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
            android.widget.ImageView view2 = app.personal.habits.Ico.view(this.a, "grip-vertical", -4273445, 24);
            view2.setLayoutParams(app.personal.habits.U.lp(dp(44.0f), dp(44.0f)));
            view2.setPadding(dp(10.0f), dp(10.0f), dp(10.0f), dp(10.0f));
            hbox.addView(view2);
            dragList.add(hbox, view2, todo.id, app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
        }
        dragList.setOnReorder(new app.personal.habits.DragList.OnReorder() { // from class: app.personal.habits.TodoPage.4
            @Override // app.personal.habits.DragList.OnReorder
            public void onReorder(java.util.List<java.lang.String> list) {
                long j;
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.TodoPage.this.a);
                java.util.Iterator<java.lang.String> it2 = list.iterator();
                long j2 = 1;
                while (it2.hasNext()) {
                    app.personal.habits.Todo doVar = load.todo(it2.next());
                    if (doVar != null) {
                        j = j2 + 1;
                        doVar.order = j2;
                    } else {
                        j = j2;
                    }
                    j2 = j;
                }
                app.personal.habits.TodoList list2 = load.list(todoList.id);
                boolean z = (list2 == null || list2.manual()) ? false : true;
                if (z) {
                    list2.sort = 1;
                }
                app.personal.habits.Store.save(app.personal.habits.TodoPage.this.a, load);
                app.personal.habits.Actions.changed(app.personal.habits.TodoPage.this.a);
                if (z) {
                    app.personal.habits.TodoPage.this.a.toast("This list now uses your order. Change it in Edit list.");
                }
            }
        });
        linearLayout.addView(dragList);
    }

    private void empty(android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.TextView text = app.personal.habits.U.text(this.a, str, 14.0f, -4273445, false);
        text.setLineSpacing(0.0f, 1.15f);
        text.setPadding(dp(4.0f), dp(16.0f), dp(4.0f), 0);
        linearLayout.addView(text);
    }

    private void hint(android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.TextView text = app.personal.habits.U.text(this.a, str, 12.0f, -4273445, false);
        text.setGravity(17);
        text.setPadding(0, dp(14.0f), 0, 0);
        linearLayout.addView(text);
    }

    private void renderChecklist(android.widget.LinearLayout linearLayout, app.personal.habits.Store.Data data, app.personal.habits.TodoList todoList) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList<app.personal.habits.Todo> arrayList2 = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (todoList.id.equals(next.listId)) {
                (next.checked ? arrayList2 : arrayList).add(next);
            }
        }
        java.util.Collections.sort(arrayList, MANUAL);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        if (arrayList.isEmpty() && arrayList2.isEmpty()) {
            empty(linearLayout, "Add items above. Separate several with commas. Checked items move to “Got it” so you can re-add them with one tap next time.");
            return;
        }
        if (arrayList.isEmpty()) {
            android.widget.TextView text = app.personal.habits.U.text(this.a, "Everything's checked off", 16.0f, -4273445, true);
            text.setPadding(dp(4.0f), dp(14.0f), 0, dp(4.0f));
            linearLayout.addView(text);
        } else {
            linearLayout.addView(app.personal.habits.U.header(this.a, "list-check", "To get", java.lang.String.valueOf(arrayList.size()), app.personal.habits.U.lighten(todoList.color)));
            java.util.Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                linearLayout.addView(row(this.a, (app.personal.habits.Todo) it2.next(), data, localDate, false), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
            }
        }
        if (!arrayList2.isEmpty()) {
            linearLayout.addView(app.personal.habits.U.header(this.a, "check", "Got it · tap to add again", java.lang.String.valueOf(arrayList2.size()), -4273445));
            android.widget.LinearLayout vbox = app.personal.habits.U.vbox(this.a);
            vbox.setBackground(app.personal.habits.Glass.card(this.a));
            vbox.setPadding(dp(6.0f), dp(4.0f), dp(6.0f), dp(4.0f));
            for (final app.personal.habits.Todo todo : arrayList2) {
                android.widget.LinearLayout hbox = app.personal.habits.U.hbox(this.a);
                hbox.setPadding(dp(10.0f), dp(10.0f), dp(10.0f), dp(10.0f));
                hbox.addView(app.personal.habits.Ico.view(this.a, "plus", app.personal.habits.Glass.ACCENT, 18));
                android.widget.TextView text2 = app.personal.habits.U.text(this.a, todo.title, 15.0f, -4273445, false);
                text2.setPadding(dp(12.0f), 0, 0, 0);
                hbox.addView(text2, app.personal.habits.U.weight(1.0f));
                app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.5
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.Actions.uncheck(app.personal.habits.TodoPage.this.a, todo.id);
                        app.personal.habits.TodoPage.this.a.changed();
                    }
                });
                app.personal.habits.U.hold(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.6
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.TodoPage.delete(app.personal.habits.TodoPage.this.a, todo);
                    }
                });
                vbox.addView(hbox);
            }
            linearLayout.addView(vbox);
        }
        hint(linearLayout, "Swipe right or tap the box to check off · long-press “Got it” items to remove them");
    }

    private android.widget.TextView listChip(java.lang.String str, final java.lang.String str2, int i) {
        android.widget.TextView chip = app.personal.habits.U.chip(this.a, this.a.th, str, this.a.listFilter.equals(str2), i);
        app.personal.habits.U.tap(chip, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.7
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodoPage.this.a.setListFilter(str2);
                app.personal.habits.TodoPage.this.a.render();
            }
        });
        if (!str2.isEmpty()) {
            app.personal.habits.U.hold(chip, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.8
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.ListEditor.show(app.personal.habits.TodoPage.this.a, str2);
                }
            });
        }
        chip.setLayoutParams(app.personal.habits.U.margins(-2, -2, 0, 0, dp(8.0f), 0));
        return chip;
    }

    private void section(android.widget.LinearLayout linearLayout, java.lang.String str, java.lang.String str2, int i, java.util.List<app.personal.habits.Todo> list, app.personal.habits.Store.Data data, java.time.LocalDate localDate, boolean z) {
        if (!list.isEmpty()) {
            linearLayout.addView(app.personal.habits.U.header(this.a, str, str2, java.lang.String.valueOf(list.size()), i));
            java.util.Iterator<app.personal.habits.Todo> it = list.iterator();
            while (it.hasNext()) {
                linearLayout.addView(row(this.a, it.next(), data, localDate, z), app.personal.habits.U.margins(-1, -2, 0, 0, 0, dp(8.0f)));
            }
        }
    }

    private static boolean onlyQuests(java.util.List<app.personal.habits.Todo> list) {
        java.util.Iterator<app.personal.habits.Todo> it = list.iterator();
        while (it.hasNext()) {
            if (!it.next().quest) {
                return false;
            }
        }
        return true;
    }

    private static void questsLast(java.util.List<app.personal.habits.Todo> list) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it = list.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (next.quest) {
                arrayList.add(next);
                it.remove();
            }
        }
        list.addAll(arrayList);
    }

    static android.view.View row(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.Todo todo, app.personal.habits.Store.Data data, java.time.LocalDate localDate, boolean z) {
        final app.personal.habits.TodoList listOf = data.listOf(todo);
        boolean checklist = listOf.checklist();
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        hbox.setGravity(48);
        hbox.setPadding(app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 12.0f), app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 12.0f));
        hbox.setBackground(app.personal.habits.Glass.card(mainActivity, 20.0f));
        final app.personal.habits.Ring.RingView ringView = new app.personal.habits.Ring.RingView(mainActivity);
        app.personal.habits.Ring.Look questLook = todo.quest ? questLook(todo, listOf, localDate) : app.personal.habits.Ring.Look.plain(listOf.color);
        if (!todo.quest && !todo.subtasks.isEmpty()) {
            questLook.progress = todo.subsDone() / todo.subtasks.size();
        }
        ringView.set(questLook);
        hbox.addView(ringView, app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 28.0f), app.personal.habits.U.dp(mainActivity, 28.0f)));
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 14.0f), app.personal.habits.U.dp(mainActivity, 2.0f), 0, 0);
        android.widget.LinearLayout hbox2 = app.personal.habits.U.hbox(mainActivity);
        hbox2.setGravity(48);
        hbox2.addView(app.personal.habits.U.text(mainActivity, todo.title, 16.0f, app.personal.habits.Pal.TEXT, true), app.personal.habits.U.weight(1.0f));
        if (todo.flagged) {
            android.widget.ImageView view = app.personal.habits.Ico.view(mainActivity, "flag", app.personal.habits.Pal.PERI, 16);
            ((android.widget.LinearLayout.LayoutParams) view.getLayoutParams()).leftMargin = app.personal.habits.U.dp(mainActivity, 6.0f);
            ((android.widget.LinearLayout.LayoutParams) view.getLayoutParams()).topMargin = app.personal.habits.U.dp(mainActivity, 2.0f);
            hbox2.addView(view);
        }
        vbox.addView(hbox2);
        android.text.SpannableStringBuilder spannableStringBuilder = new android.text.SpannableStringBuilder();
        if (z) {
            int length = spannableStringBuilder.length();
            spannableStringBuilder.append((java.lang.CharSequence) "● ");
            spannableStringBuilder.setSpan(new android.text.style.ForegroundColorSpan(listOf.color), length, spannableStringBuilder.length(), 33);
            spannableStringBuilder.append((java.lang.CharSequence) listOf.name);
        }
        if (todo.quest) {
            if (spannableStringBuilder.length() > 0) {
                spannableStringBuilder.append((java.lang.CharSequence) "  ·  ");
            }
            int length2 = spannableStringBuilder.length();
            spannableStringBuilder.append((java.lang.CharSequence) "\ue005 Side quest");
            spannableStringBuilder.setSpan(new android.text.style.ForegroundColorSpan(app.personal.habits.Glass.ACCENT), length2, spannableStringBuilder.length(), 33);
            int questToday = todo.questToday(localDate);
            if (questToday > 0) {
                spannableStringBuilder.append((java.lang.CharSequence) "  ·  ").append((java.lang.CharSequence) (questToday == 1 ? "done today" : questToday + "× today"));
            } else if (todo.lastDone != null) {
                spannableStringBuilder.append((java.lang.CharSequence) "  ·  last ").append((java.lang.CharSequence) app.personal.habits.U.date(todo.lastDone, localDate).toLowerCase());
            }
            if (todo.doneCount > 1) {
                spannableStringBuilder.append((java.lang.CharSequence) "  ·  ").append((java.lang.CharSequence) java.lang.String.valueOf(todo.doneCount)).append((java.lang.CharSequence) " total");
            }
        } else if (!checklist) {
            if (todo.due != null && !todo.due.equals(localDate)) {
                if (spannableStringBuilder.length() > 0) {
                    spannableStringBuilder.append((java.lang.CharSequence) "  ·  ");
                }
                int length3 = spannableStringBuilder.length();
                spannableStringBuilder.append((java.lang.CharSequence) app.personal.habits.U.date(todo.due, localDate));
                if (todo.overdue(localDate)) {
                    spannableStringBuilder.setSpan(new android.text.style.ForegroundColorSpan(app.personal.habits.Pal.ROSE), length3, spannableStringBuilder.length(), 33);
                }
            }
            if (todo.time >= 0) {
                if (spannableStringBuilder.length() > 0) {
                    spannableStringBuilder.append((java.lang.CharSequence) "  ·  ");
                }
                spannableStringBuilder.append((java.lang.CharSequence) "\ue002 ").append((java.lang.CharSequence) app.personal.habits.U.time(mainActivity, todo.time));
            }
            java.lang.String repeatLabel = todo.repeatLabel(data.weekStart);
            if (!repeatLabel.isEmpty()) {
                if (spannableStringBuilder.length() > 0) {
                    spannableStringBuilder.append((java.lang.CharSequence) "  ·  ");
                }
                spannableStringBuilder.append((java.lang.CharSequence) "\ue003 ").append((java.lang.CharSequence) repeatLabel);
            }
        }
        if (!todo.subtasks.isEmpty()) {
            if (spannableStringBuilder.length() > 0) {
                spannableStringBuilder.append((java.lang.CharSequence) "  ·  ");
            }
            spannableStringBuilder.append((java.lang.CharSequence) (todo.subsDone() + "/" + todo.subtasks.size() + " steps"));
        }
        if (spannableStringBuilder.length() > 0) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, spannableStringBuilder, 12.5f, -4273445, false);
            text.setPadding(0, app.personal.habits.U.dp(mainActivity, 3.0f), 0, 0);
            vbox.addView(text);
        }
        if (!todo.notes.isEmpty()) {
            android.widget.TextView text2 = app.personal.habits.U.text(mainActivity, todo.notes, 13.0f, -4273445, false);
            text2.setMaxLines(2);
            text2.setEllipsize(android.text.TextUtils.TruncateAt.END);
            text2.setPadding(0, app.personal.habits.U.dp(mainActivity, 3.0f), 0, 0);
            vbox.addView(text2);
        }
        final int[] iArr = {todo.subsDone()};
        for (final int i = 0; i < todo.subtasks.size(); i++) {
            final boolean[] zArr = {todo.subtasks.get(i).done};
            android.widget.LinearLayout hbox3 = app.personal.habits.U.hbox(mainActivity);
            hbox3.setPadding(0, app.personal.habits.U.dp(mainActivity, 7.0f), 0, app.personal.habits.U.dp(mainActivity, 1.0f));
            final android.widget.ImageView view2 = app.personal.habits.Ico.view(mainActivity, zArr[0] ? "square-check" : "square", zArr[0] ? listOf.color : -4273445, 18);
            hbox3.addView(view2);
            final android.widget.TextView text3 = app.personal.habits.U.text(mainActivity, todo.subtasks.get(i).text, 14.0f, app.personal.habits.Pal.TEXT, false);
            text3.setPadding(app.personal.habits.U.dp(mainActivity, 8.0f), 0, 0, 0);
            hbox3.addView(text3, app.personal.habits.U.weight(1.0f));
            final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.9
                @Override // java.lang.Runnable
                public void run() {
                    view2.setImageDrawable(app.personal.habits.Ico.get(mainActivity, zArr[0] ? "square-check" : "square", zArr[0] ? listOf.color : -4273445));
                    text3.setTextColor(zArr[0] ? -4273445 : app.personal.habits.Pal.TEXT);
                    text3.setPaintFlags(zArr[0] ? text3.getPaintFlags() | 16 : text3.getPaintFlags() & (-17));
                }
            };
            runnable.run();
            final int size = todo.subtasks.size();
            app.personal.habits.U.tap(hbox3, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.10
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.toggleSub(app.personal.habits.MainActivity.this, todo.id, i);
                    zArr[0] = !zArr[0];
                    int[] iArr2 = iArr;
                    iArr2[0] = (zArr[0] ? 1 : -1) + iArr2[0];
                    runnable.run();
                    if (!todo.quest) {
                        app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(listOf.color);
                        plain.progress = iArr[0] / size;
                        ringView.animateTo(plain);
                    }
                    view2.performHapticFeedback(16);
                    app.personal.habits.Actions.changed(app.personal.habits.MainActivity.this);
                }
            });
            vbox.addView(hbox3);
        }
        if (todo.lastDone != null && todo.repeat != app.personal.habits.Repeat.NONE && !checklist) {
            android.widget.TextView text4 = app.personal.habits.U.text(mainActivity, "Last done " + app.personal.habits.U.date(todo.lastDone, localDate).toLowerCase(), 11.5f, -1997474566, false);
            text4.setPadding(0, app.personal.habits.U.dp(mainActivity, 4.0f), 0, 0);
            vbox.addView(text4);
        }
        hbox.addView(vbox, app.personal.habits.U.weight(1.0f));
        final app.personal.habits.SwipeRow swipeRow = new app.personal.habits.SwipeRow(mainActivity, hbox, mainActivity.th, app.personal.habits.U.dp(mainActivity, 20.0f));
        final boolean[] zArr2 = {false};
        app.personal.habits.U.tap(ringView, new app.personal.habits.TodoPage.AnonymousClass11(todo, zArr2, ringView, listOf, localDate, mainActivity, swipeRow));
        app.personal.habits.U.tap(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.12
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodoEditor.show(app.personal.habits.MainActivity.this, todo.id, null);
            }
        });
        app.personal.habits.U.hold(hbox, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.13
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.TodoPage.menu(app.personal.habits.MainActivity.this, swipeRow, todo);
            }
        });
        swipeRow.setListener(new app.personal.habits.SwipeRow.Listener() { // from class: app.personal.habits.TodoPage.14
            @Override // app.personal.habits.SwipeRow.Listener
            public void onSwipe(final boolean z2) {
                if (!zArr2[0]) {
                    zArr2[0] = true;
                    if (z2 && todo.quest) {
                        app.personal.habits.TodoPage.complete(mainActivity, todo);
                    } else {
                        app.personal.habits.U.collapse(swipeRow, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.14.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (!z2) {
                                    app.personal.habits.TodoPage.delete(mainActivity, todo);
                                } else {
                                    app.personal.habits.TodoPage.complete(mainActivity, todo);
                                }
                            }
                        });
                    }
                }
            }
        });
        return swipeRow;
    }

    /* renamed from: app.personal.habits.TodoPage$11, reason: invalid class name */
    class AnonymousClass11 implements java.lang.Runnable {
        final /* synthetic */ app.personal.habits.MainActivity val$a;
        final /* synthetic */ boolean[] val$busy;
        final /* synthetic */ app.personal.habits.TodoList val$list;
        final /* synthetic */ app.personal.habits.Ring.RingView val$ring;
        final /* synthetic */ app.personal.habits.SwipeRow val$sw;
        final /* synthetic */ app.personal.habits.Todo val$t;
        final /* synthetic */ java.time.LocalDate val$today;

        AnonymousClass11(app.personal.habits.Todo todo, boolean[] zArr, app.personal.habits.Ring.RingView ringView, app.personal.habits.TodoList todoList, java.time.LocalDate localDate, app.personal.habits.MainActivity mainActivity, app.personal.habits.SwipeRow swipeRow) {
            this.val$t = todo;
            this.val$busy = zArr;
            this.val$ring = ringView;
            this.val$list = todoList;
            this.val$today = localDate;
            this.val$a = mainActivity;
            this.val$sw = swipeRow;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.val$t.quest) {
                if (!this.val$busy[0]) {
                    this.val$busy[0] = true;
                    this.val$ring.performHapticFeedback(16);
                    app.personal.habits.Ring.Look questLook = app.personal.habits.TodoPage.questLook(this.val$t, this.val$list, this.val$today);
                    questLook.done = true;
                    questLook.progress = 1.0f;
                    this.val$ring.animateTo(questLook);
                    this.val$ring.postDelayed(new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.11.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.TodoPage.complete(app.personal.habits.TodoPage.AnonymousClass11.this.val$a, app.personal.habits.TodoPage.AnonymousClass11.this.val$t);
                        }
                    }, 260L);
                    return;
                }
                return;
            }
            if (!this.val$busy[0]) {
                this.val$busy[0] = true;
                this.val$ring.performHapticFeedback(16);
                app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(this.val$list.color);
                plain.progress = 1.0f;
                plain.done = true;
                this.val$ring.animateTo(plain);
                this.val$ring.postDelayed(new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.11.2
                    @Override // java.lang.Runnable
                    public void run() {
                        app.personal.habits.U.collapse(app.personal.habits.TodoPage.AnonymousClass11.this.val$sw, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.11.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                app.personal.habits.TodoPage.complete(app.personal.habits.TodoPage.AnonymousClass11.this.val$a, app.personal.habits.TodoPage.AnonymousClass11.this.val$t);
                            }
                        });
                    }
                }, 260L);
            }
        }
    }

    static app.personal.habits.Ring.Look questLook(app.personal.habits.Todo todo, app.personal.habits.TodoList todoList, java.time.LocalDate localDate) {
        app.personal.habits.Ring.Look plain = app.personal.habits.Ring.Look.plain(todoList.color);
        plain.icon = "sword";
        int questToday = todo.questToday(localDate);
        plain.done = questToday > 0;
        plain.progress = questToday > 0 ? 1.0f : 0.0f;
        if (questToday > 1) {
            plain.badge = questToday;
        }
        return plain;
    }

    static void complete(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.Todo todo) {
        if (todo.quest) {
            int questToday = todo.questToday(app.personal.habits.Clock.today()) + 1;
            mainActivity.undoable(todo.title + " · " + (questToday == 1 ? "done" : questToday + "× today"), new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.15
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Actions.completeTodo(app.personal.habits.MainActivity.this, todo.id, app.personal.habits.Clock.today());
                }
            });
        } else {
            final java.time.LocalDate[] localDateArr = new java.time.LocalDate[1];
            mainActivity.undoable("", new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.16
                @Override // java.lang.Runnable
                public void run() {
                    localDateArr[0] = app.personal.habits.Actions.completeTodo(mainActivity, todo.id, app.personal.habits.Clock.today());
                }
            });
            mainActivity.retitleUndo(localDateArr[0] != null ? "Done · back " + app.personal.habits.U.date(localDateArr[0], app.personal.habits.Clock.today()).toLowerCase() : "Done · " + todo.title);
        }
    }

    static void delete(final app.personal.habits.MainActivity mainActivity, final app.personal.habits.Todo todo) {
        mainActivity.undoable("Deleted · " + todo.title, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.17
            @Override // java.lang.Runnable
            public void run() {
                app.personal.habits.Store.Data load = app.personal.habits.Store.load(app.personal.habits.MainActivity.this);
                app.personal.habits.Todo doVar = load.todo(todo.id);
                if (doVar != null) {
                    load.todos.remove(doVar);
                }
                app.personal.habits.Store.save(app.personal.habits.MainActivity.this, load);
            }
        });
    }

    static void menu(app.personal.habits.MainActivity mainActivity, android.view.View view, app.personal.habits.Todo todo) {
        android.widget.PopupMenu popupMenu = new android.widget.PopupMenu(mainActivity, view);
        android.view.Menu menu = popupMenu.getMenu();
        boolean checklist = app.personal.habits.Store.view(mainActivity).listOf(todo).checklist();
        menu.add(0, 6, 0, todo.flagged ? "Remove flag" : "Flag");
        if (todo.quest && todo.questToday(app.personal.habits.Clock.today()) > 0) {
            menu.add(0, 7, 0, "−1 today");
        }
        if (!checklist && !todo.quest) {
            menu.add(0, 1, 0, "Tomorrow");
            menu.add(0, 2, 1, "Next week");
            menu.add(0, 3, 2, "Pick a date…");
        }
        menu.add(0, 4, 3, "Edit");
        menu.add(0, 5, 4, "Delete");
        popupMenu.setOnMenuItemClickListener(new app.personal.habits.TodoPage.AnonymousClass18(mainActivity, todo));
        popupMenu.show();
    }

    /* renamed from: app.personal.habits.TodoPage$18, reason: invalid class name */
    class AnonymousClass18 implements android.widget.PopupMenu.OnMenuItemClickListener {
        final /* synthetic */ app.personal.habits.MainActivity val$a;
        final /* synthetic */ app.personal.habits.Todo val$t;

        AnonymousClass18(app.personal.habits.MainActivity mainActivity, app.personal.habits.Todo todo) {
            this.val$a = mainActivity;
            this.val$t = todo;
        }

        @Override // android.widget.PopupMenu.OnMenuItemClickListener
        public boolean onMenuItemClick(android.view.MenuItem menuItem) {
            final java.time.LocalDate localDate = app.personal.habits.Clock.today();
            switch (menuItem.getItemId()) {
                case 1:
                    this.val$a.undoable("Moved to tomorrow", new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.18.1
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.moveTodo(app.personal.habits.TodoPage.AnonymousClass18.this.val$a, app.personal.habits.TodoPage.AnonymousClass18.this.val$t.id, localDate.plusDays(1L));
                        }
                    });
                    break;
                case 2:
                    this.val$a.undoable("Moved to next week", new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.18.2
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.moveTodo(app.personal.habits.TodoPage.AnonymousClass18.this.val$a, app.personal.habits.TodoPage.AnonymousClass18.this.val$t.id, localDate.plusWeeks(1L));
                        }
                    });
                    break;
                case 3:
                    java.time.LocalDate localDate2 = this.val$t.due != null ? this.val$t.due : localDate;
                    new android.app.DatePickerDialog(this.val$a, new android.app.DatePickerDialog.OnDateSetListener() { // from class: app.personal.habits.TodoPage.18.3
                        @Override // android.app.DatePickerDialog.OnDateSetListener
                        public void onDateSet(android.widget.DatePicker datePicker, int i, int i2, int i3) {
                            final java.time.LocalDate of = java.time.LocalDate.of(i, i2 + 1, i3);
                            app.personal.habits.TodoPage.AnonymousClass18.this.val$a.undoable("Moved to " + app.personal.habits.U.date(of, localDate).toLowerCase(), new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.18.3.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    app.personal.habits.Actions.moveTodo(app.personal.habits.TodoPage.AnonymousClass18.this.val$a, app.personal.habits.TodoPage.AnonymousClass18.this.val$t.id, of);
                                }
                            });
                        }
                    }, localDate2.getYear(), localDate2.getMonthValue() - 1, localDate2.getDayOfMonth()).show();
                    break;
                case 4:
                    app.personal.habits.TodoEditor.show(this.val$a, this.val$t.id, null);
                    break;
                case 5:
                    app.personal.habits.TodoPage.delete(this.val$a, this.val$t);
                    break;
                case 6:
                    this.val$a.undoable(this.val$t.flagged ? "Flag removed" : "Flagged · " + this.val$t.title, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.18.5
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.toggleFlag(app.personal.habits.TodoPage.AnonymousClass18.this.val$a, app.personal.habits.TodoPage.AnonymousClass18.this.val$t.id);
                        }
                    });
                    break;
                case 7:
                    this.val$a.undoable("Took one off · " + this.val$t.title, new java.lang.Runnable() { // from class: app.personal.habits.TodoPage.18.4
                        @Override // java.lang.Runnable
                        public void run() {
                            app.personal.habits.Actions.unquest(app.personal.habits.TodoPage.AnonymousClass18.this.val$a, app.personal.habits.TodoPage.AnonymousClass18.this.val$t.id);
                        }
                    });
                    break;
            }
            return true;
        }
    }

    void share() {
        java.lang.String str;
        app.personal.habits.Store.Data view = app.personal.habits.Store.view(this.a);
        java.time.LocalDate localDate = app.personal.habits.Clock.today();
        boolean equals = FLAGGED.equals(this.a.listFilter);
        app.personal.habits.TodoList list = (this.a.listFilter.isEmpty() || equals) ? null : view.list(this.a.listFilter);
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        if (equals) {
            str = "Flagged";
        } else {
            str = list == null ? "To-do" : list.name;
        }
        sb.append(str).append(":\n");
        java.util.ArrayList<app.personal.habits.Todo> arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it = view.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            app.personal.habits.TodoList listOf = view.listOf(next);
            if (list == null || list.id.equals(listOf.id)) {
                if (!equals || next.flagged) {
                    if (listOf.checklist()) {
                        if (!next.checked) {
                            arrayList.add(next);
                        }
                    } else if (next.isDue(localDate)) {
                        arrayList.add(next);
                    }
                }
            }
        }
        java.util.Collections.sort(arrayList, (list == null || !list.manual()) ? ORDER : MANUAL);
        for (app.personal.habits.Todo todo : arrayList) {
            sb.append("- [ ] ").append(todo.title);
            if (todo.overdue(localDate)) {
                sb.append(" (overdue)");
            }
            sb.append('\n');
            java.util.Iterator<app.personal.habits.Todo.Sub> it2 = todo.subtasks.iterator();
            while (it2.hasNext()) {
                app.personal.habits.Todo.Sub next2 = it2.next();
                if (!next2.done) {
                    sb.append("    - [ ] ").append(next2.text).append('\n');
                }
            }
        }
        if (arrayList.isEmpty()) {
            sb.append("(nothing right now)\n");
        }
        this.a.startActivity(android.content.Intent.createChooser(new android.content.Intent("android.intent.action.SEND").setType("text/plain").putExtra("android.intent.extra.TEXT", sb.toString().trim()), "Share list"));
    }
}
