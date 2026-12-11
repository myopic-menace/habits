package app.personal.habits;

/* loaded from: classes.dex */
public final class Store {
    private static final int MAX_LOG = 5000;
    private static final java.lang.String PREFS = "habit_store";
    private static app.personal.habits.Store.Data cache;
    private static int generation;
    private static app.personal.habits.Store.Data view;
    static final int[] PALETTE = {app.personal.habits.Pal.AQUA, app.personal.habits.Pal.VIOLET, app.personal.habits.Pal.ROSE, app.personal.habits.Pal.TEAL, app.personal.habits.Pal.PERI, app.personal.habits.Pal.LAVENDER, app.personal.habits.Pal.SKY, app.personal.habits.Pal.ICE, app.personal.habits.Pal.LINK, app.personal.habits.Pal.MIST};
    private static final int[] V3_PALETTE = {-8395798, -5796870, -30080, -9508937, -208051, -415532, -8530948, -4263324, -148876, -3418655};
    private static final int[] OLD_PALETTE = {-13656457, -12877066, -7643914, -1292135, -1096636, -429290, -1395960, -15419226, -10193781, -6200825};
    private static final int[] OLD_TO_NEW = {3, 6, 1, 5, 2, 8, 4, 0, 9, 8};
    private static final java.util.concurrent.ExecutorService IO = java.util.concurrent.Executors.newSingleThreadExecutor();

    static int upgradeColor(int i, int i2) {
        int i3;
        if (i2 < 3) {
            for (int i4 = 0; i4 < OLD_PALETTE.length; i4++) {
                if (OLD_PALETTE[i4] == i) {
                    i3 = V3_PALETTE[OLD_TO_NEW[i4]];
                    break;
                }
            }
        }
        i3 = i;
        if (i2 < 4) {
            for (int i5 = 0; i5 < V3_PALETTE.length; i5++) {
                if (V3_PALETTE[i5] == i3) {
                    return PALETTE[i5];
                }
            }
            return i3;
        }
        return i3;
    }

    private Store() {
    }

    public static final class Data {
        private app.personal.habits.Habit.Env env;
        public final java.util.ArrayList<app.personal.habits.Habit> habits = new java.util.ArrayList<>();
        public final java.util.ArrayList<app.personal.habits.Todo> todos = new java.util.ArrayList<>();
        public final java.util.ArrayList<app.personal.habits.TodoList> lists = new java.util.ArrayList<>();
        public java.time.DayOfWeek weekStart = java.time.DayOfWeek.SUNDAY;
        public final java.util.ArrayList<java.time.LocalDate[]> vacations = new java.util.ArrayList<>();
        public java.lang.String accent = "cyan";
        public final java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> moods = new java.util.TreeMap<>();
        public final java.util.ArrayList<java.lang.String> moodTags = new java.util.ArrayList<>();
        public final java.util.ArrayList<app.personal.habits.Mind.Win> wins = new java.util.ArrayList<>();
        public final java.util.TreeSet<java.time.LocalDate> lowDays = new java.util.TreeSet<>();
        public final java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Day> journal = new java.util.TreeMap<>();
        public final java.util.TreeMap<java.lang.String, java.util.ArrayList<java.lang.String>> chips = new java.util.TreeMap<>();
        public int morningAt = -1;
        public int eveningAt = -1;
        public int dayStart = 180;
        public final java.util.ArrayList<java.time.LocalDate[]> drills = new java.util.ArrayList<>();
        public final java.util.ArrayList<app.personal.habits.Mind.Done> log = new java.util.ArrayList<>();

        public boolean drill(java.time.LocalDate localDate) {
            java.util.Iterator<java.time.LocalDate[]> it = this.drills.iterator();
            while (it.hasNext()) {
                java.time.LocalDate[] next = it.next();
                if (!localDate.isBefore(next[0]) && !localDate.isAfter(next[1])) {
                    return true;
                }
            }
            return false;
        }

        public java.util.List<java.lang.String> doneOn(java.time.LocalDate localDate) {
            java.util.LinkedHashMap linkedHashMap = new java.util.LinkedHashMap();
            java.util.Iterator<app.personal.habits.Mind.Done> it = this.log.iterator();
            while (it.hasNext()) {
                app.personal.habits.Mind.Done next = it.next();
                if (localDate.equals(next.date)) {
                    linkedHashMap.put(next.title, java.lang.Integer.valueOf(linkedHashMap.containsKey(next.title) ? ((java.lang.Integer) linkedHashMap.get(next.title)).intValue() + 1 : 1));
                }
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            for (java.util.Map.Entry entry : linkedHashMap.entrySet()) {
                arrayList.add(((java.lang.Integer) entry.getValue()).intValue() > 1 ? ((java.lang.String) entry.getKey()) + " ×" + entry.getValue() : (java.lang.String) entry.getKey());
            }
            return arrayList;
        }

        public app.personal.habits.Mind.Day day(java.time.LocalDate localDate) {
            app.personal.habits.Mind.Day day = this.journal.get(localDate);
            if (day == null) {
                app.personal.habits.Mind.Day day2 = new app.personal.habits.Mind.Day();
                this.journal.put(localDate, day2);
                return day2;
            }
            return day;
        }

        public java.util.ArrayList<java.lang.String> chips(java.lang.String str, java.lang.String[] strArr) {
            java.util.ArrayList<java.lang.String> arrayList = this.chips.get(str);
            if (arrayList == null) {
                arrayList = new java.util.ArrayList<>();
                if (strArr != null) {
                    for (java.lang.String str2 : strArr) {
                        arrayList.add(str2);
                    }
                }
                this.chips.put(str, arrayList);
            }
            return arrayList;
        }

        public app.personal.habits.Store.Data copy() {
            app.personal.habits.Store.Data data = new app.personal.habits.Store.Data();
            java.util.Iterator<app.personal.habits.Habit> it = this.habits.iterator();
            while (it.hasNext()) {
                data.habits.add(it.next().copy());
            }
            java.util.Iterator<app.personal.habits.Todo> it2 = this.todos.iterator();
            while (it2.hasNext()) {
                data.todos.add(it2.next().copy());
            }
            java.util.Iterator<app.personal.habits.TodoList> it3 = this.lists.iterator();
            while (it3.hasNext()) {
                data.lists.add(it3.next().copy());
            }
            data.weekStart = this.weekStart;
            java.util.Iterator<java.time.LocalDate[]> it4 = this.vacations.iterator();
            while (it4.hasNext()) {
                java.time.LocalDate[] next = it4.next();
                data.vacations.add(new java.time.LocalDate[]{next[0], next[1]});
            }
            data.accent = this.accent;
            for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Mood> entry : this.moods.entrySet()) {
                data.moods.put(entry.getKey(), entry.getValue().copy());
            }
            data.moodTags.addAll(this.moodTags);
            java.util.Iterator<app.personal.habits.Mind.Win> it5 = this.wins.iterator();
            while (it5.hasNext()) {
                data.wins.add(it5.next().copy());
            }
            data.lowDays.addAll(this.lowDays);
            for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Day> entry2 : this.journal.entrySet()) {
                data.journal.put(entry2.getKey(), entry2.getValue().copy());
            }
            for (java.util.Map.Entry<java.lang.String, java.util.ArrayList<java.lang.String>> entry3 : this.chips.entrySet()) {
                data.chips.put(entry3.getKey(), new java.util.ArrayList<>(entry3.getValue()));
            }
            data.morningAt = this.morningAt;
            data.eveningAt = this.eveningAt;
            data.dayStart = this.dayStart;
            java.util.Iterator<java.time.LocalDate[]> it6 = this.drills.iterator();
            while (it6.hasNext()) {
                java.time.LocalDate[] next2 = it6.next();
                data.drills.add(new java.time.LocalDate[]{next2[0], next2[1]});
            }
            data.log.addAll(this.log);
            return data;
        }

        public long nextOrder(java.lang.String str) {
            long j = 0;
            java.util.Iterator<app.personal.habits.Todo> it = this.todos.iterator();
            while (true) {
                long j2 = j;
                if (!it.hasNext()) {
                    return 1 + j2;
                }
                app.personal.habits.Todo next = it.next();
                j = str.equals(next.listId) ? java.lang.Math.max(j2, next.order) : j2;
            }
        }

        public app.personal.habits.Habit habit(java.lang.String str) {
            java.util.Iterator<app.personal.habits.Habit> it = this.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                if (next.id.equals(str)) {
                    return next;
                }
            }
            return null;
        }

        public app.personal.habits.Todo todo(java.lang.String str) {
            java.util.Iterator<app.personal.habits.Todo> it = this.todos.iterator();
            while (it.hasNext()) {
                app.personal.habits.Todo next = it.next();
                if (next.id.equals(str)) {
                    return next;
                }
            }
            return null;
        }

        public app.personal.habits.TodoList list(java.lang.String str) {
            java.util.Iterator<app.personal.habits.TodoList> it = this.lists.iterator();
            while (it.hasNext()) {
                app.personal.habits.TodoList next = it.next();
                if (next.id.equals(str)) {
                    return next;
                }
            }
            return null;
        }

        public app.personal.habits.TodoList listOf(app.personal.habits.Todo todo) {
            app.personal.habits.TodoList list = list(todo.listId);
            return list != null ? list : this.lists.get(0);
        }

        public boolean vacation(java.time.LocalDate localDate) {
            java.util.Iterator<java.time.LocalDate[]> it = this.vacations.iterator();
            while (it.hasNext()) {
                java.time.LocalDate[] next = it.next();
                if (!localDate.isBefore(next[0]) && (next[1] == null || !localDate.isAfter(next[1]))) {
                    return true;
                }
            }
            return false;
        }

        public boolean onVacation() {
            return !this.vacations.isEmpty() && this.vacations.get(this.vacations.size() + (-1))[1] == null;
        }

        public void setVacation(boolean z, java.time.LocalDate localDate) {
            if (z != onVacation()) {
                if (z) {
                    this.vacations.add(new java.time.LocalDate[]{localDate, null});
                    return;
                }
                java.time.LocalDate[] localDateArr = this.vacations.get(this.vacations.size() - 1);
                localDateArr[1] = localDate.minusDays(1L);
                if (localDateArr[1].isBefore(localDateArr[0])) {
                    this.vacations.remove(this.vacations.size() - 1);
                }
            }
        }

        public app.personal.habits.Habit.Env env() {
            if (this.env == null) {
                this.env = new app.personal.habits.Habit.Env() { // from class: app.personal.habits.Store.Data.1
                    @Override // app.personal.habits.Habit.Env
                    public boolean vacation(java.time.LocalDate localDate) {
                        return app.personal.habits.Store.Data.this.vacation(localDate);
                    }

                    @Override // app.personal.habits.Habit.Env
                    public java.time.DayOfWeek weekStart() {
                        return app.personal.habits.Store.Data.this.weekStart;
                    }

                    @Override // app.personal.habits.Habit.Env
                    public boolean lowDay(java.time.LocalDate localDate) {
                        return app.personal.habits.Store.Data.this.lowDays.contains(localDate);
                    }

                    @Override // app.personal.habits.Habit.Env
                    public boolean drill(java.time.LocalDate localDate) {
                        return app.personal.habits.Store.Data.this.drill(localDate);
                    }
                };
            }
            return this.env;
        }
    }

    static java.lang.String newId() {
        return java.util.UUID.randomUUID().toString();
    }

    static android.content.SharedPreferences prefs(android.content.Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, 0);
    }

    private static void ensure(android.content.Context context) {
        if (cache == null) {
            cache = readDisk(prefs(context));
            app.personal.habits.Clock.dayStart = cache.dayStart;
        }
    }

    public static synchronized app.personal.habits.Store.Data load(android.content.Context context) {
        app.personal.habits.Store.Data copy;
        synchronized (app.personal.habits.Store.class) {
            ensure(context);
            copy = cache.copy();
        }
        return copy;
    }

    public static synchronized app.personal.habits.Store.Data view(android.content.Context context) {
        app.personal.habits.Store.Data data;
        synchronized (app.personal.habits.Store.class) {
            ensure(context);
            if (view == null) {
                view = cache.copy();
            }
            data = view;
        }
        return data;
    }

    static synchronized java.lang.String accent(android.content.Context context) {
        java.lang.String str;
        synchronized (app.personal.habits.Store.class) {
            ensure(context);
            str = cache.accent;
        }
        return str;
    }

    private static app.personal.habits.Store.Data readDisk(android.content.SharedPreferences sharedPreferences) {
        app.personal.habits.Store.Data data = null;
        java.lang.String string = sharedPreferences.getString("data", null);
        if (string != null) {
            try {
                data = fromJson(string);
            } catch (java.lang.Exception e) {
            }
        }
        if (data == null) {
            data = migrateV1(sharedPreferences);
        }
        fixUp(data);
        return data;
    }

    public static synchronized void save(android.content.Context context, app.personal.habits.Store.Data data) {
        synchronized (app.personal.habits.Store.class) {
            cache = data.copy();
            fixUp(cache);
            view = null;
            app.personal.habits.Clock.dayStart = cache.dayStart;
            final int i = generation + 1;
            generation = i;
            final android.content.SharedPreferences prefs = prefs(context);
            IO.execute(new java.lang.Runnable() { // from class: app.personal.habits.Store.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.Store.write(prefs, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void write(android.content.SharedPreferences sharedPreferences, int i) {
        synchronized (app.personal.habits.Store.class) {
            if (i == generation) {
                app.personal.habits.Store.Data data = cache;
                try {
                    sharedPreferences.edit().putString("data", toJson(data).toString()).commit();
                } catch (org.json.JSONException e) {
                }
            }
        }
    }

    static void flush() {
        try {
            IO.submit(new java.lang.Runnable() { // from class: app.personal.habits.Store.2
                @Override // java.lang.Runnable
                public void run() {
                }
            }).get(3L, java.util.concurrent.TimeUnit.SECONDS);
        } catch (java.lang.Exception e) {
        }
    }

    private static void fixUp(app.personal.habits.Store.Data data) {
        if (data.lists.isEmpty()) {
            data.lists.add(new app.personal.habits.TodoList("default", "To-do", PALETTE[0]));
        }
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (next.listId == null || data.list(next.listId) == null) {
                next.listId = data.lists.get(0).id;
            }
        }
        data.dayStart = java.lang.Math.max(0, java.lang.Math.min(480, data.dayStart));
        while (data.log.size() > MAX_LOG) {
            data.log.remove(0);
        }
    }

    private static java.lang.String str(java.time.LocalDate localDate) {
        if (localDate == null) {
            return null;
        }
        return localDate.toString();
    }

    private static java.time.LocalDate date(org.json.JSONObject jSONObject, java.lang.String str) {
        java.lang.String optString = jSONObject.optString(str, "");
        if (optString.isEmpty() || optString.equals("null")) {
            return null;
        }
        return java.time.LocalDate.parse(optString);
    }

    static org.json.JSONObject toJson(app.personal.habits.Store.Data data) throws org.json.JSONException {
        org.json.JSONObject jSONObject = new org.json.JSONObject();
        jSONObject.put("v", 4);
        org.json.JSONArray jSONArray = new org.json.JSONArray();
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            org.json.JSONObject jSONObject2 = new org.json.JSONObject();
            for (java.util.Map.Entry<java.time.LocalDate, java.lang.Double> entry : next.values.entrySet()) {
                jSONObject2.put(entry.getKey().toString(), entry.getValue().doubleValue());
            }
            org.json.JSONArray jSONArray2 = new org.json.JSONArray();
            java.util.Iterator<java.time.LocalDate> it2 = next.skips.iterator();
            while (it2.hasNext()) {
                jSONArray2.put(it2.next().toString());
            }
            org.json.JSONArray jSONArray3 = new org.json.JSONArray();
            java.util.Iterator<java.lang.Integer> it3 = next.reminders.iterator();
            while (it3.hasNext()) {
                jSONArray3.put(it3.next().intValue());
            }
            jSONArray.put(new org.json.JSONObject().put("id", next.id).put("name", next.name).put("emoji", next.emoji).put("color", next.color).put("avoid", next.avoid).put("sched", next.sched).put("dayMask", next.dayMask).put("perWeek", next.perWeek).put("perDay", next.perDay).put("values", jSONObject2).put("skips", jSONArray2).put("reminders", jSONArray3).put("created", str(next.created)).put("icon", next.icon).put("limit", next.limit).put("kind", next.kind).put("goal", next.goal).put("unit", next.unit).put("step", next.step).put("tod", next.tod).put("nag", next.nag).put("timerStart", next.timerStart).put("journal", next.journal).put("lines", next.lines).put("pack", next.pack).put("gentle", next.gentle).put("essential", next.essential).put("breath", next.breath).put("pattern", next.pattern).put("drill", next.drill).put("dice", next.dice).put("entries", entriesJson(next)));
        }
        jSONObject.put("habits", jSONArray);
        org.json.JSONArray jSONArray4 = new org.json.JSONArray();
        java.util.Iterator<app.personal.habits.Todo> it4 = data.todos.iterator();
        while (it4.hasNext()) {
            app.personal.habits.Todo next2 = it4.next();
            org.json.JSONObject put = new org.json.JSONObject().put("id", next2.id).put("listId", next2.listId).put("title", next2.title).put("notes", next2.notes).put("repeat", next2.repeat.name()).put("every", next2.every).put("dayMask", next2.dayMask).put("monthDays", next2.monthDays).put("fromCompletion", next2.fromCompletion).put("time", next2.time).put("doneCount", next2.doneCount).put("snoozeUntil", next2.snoozeUntil).put("nag", next2.nag).put("checked", next2.checked).put("flagged", next2.flagged).put("order", next2.order).put("quest", next2.quest).put("todayCount", next2.todayCount).put("roll", next2.roll).put("dice", next2.dice);
            if (!next2.subtasks.isEmpty()) {
                org.json.JSONArray jSONArray5 = new org.json.JSONArray();
                java.util.Iterator<app.personal.habits.Todo.Sub> it5 = next2.subtasks.iterator();
                while (it5.hasNext()) {
                    app.personal.habits.Todo.Sub next3 = it5.next();
                    jSONArray5.put(new org.json.JSONObject().put("text", next3.text).put("done", next3.done));
                }
                put.put("subtasks", jSONArray5);
            }
            if (next2.due != null) {
                put.put("due", next2.due.toString());
            }
            if (next2.lastDone != null) {
                put.put("lastDone", next2.lastDone.toString());
            }
            jSONArray4.put(put);
        }
        jSONObject.put("todos", jSONArray4);
        org.json.JSONArray jSONArray6 = new org.json.JSONArray();
        java.util.Iterator<app.personal.habits.TodoList> it6 = data.lists.iterator();
        while (it6.hasNext()) {
            app.personal.habits.TodoList next4 = it6.next();
            jSONArray6.put(new org.json.JSONObject().put("id", next4.id).put("name", next4.name).put("color", next4.color).put("type", next4.type).put("sort", next4.sort));
        }
        jSONObject.put("lists", jSONArray6);
        org.json.JSONArray jSONArray7 = new org.json.JSONArray();
        java.util.Iterator<java.time.LocalDate[]> it7 = data.vacations.iterator();
        while (it7.hasNext()) {
            java.time.LocalDate[] next5 = it7.next();
            org.json.JSONObject put2 = new org.json.JSONObject().put("from", next5[0].toString());
            if (next5[1] != null) {
                put2.put("to", next5[1].toString());
            }
            jSONArray7.put(put2);
        }
        org.json.JSONObject jSONObject3 = new org.json.JSONObject();
        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Mood> entry2 : data.moods.entrySet()) {
            app.personal.habits.Mind.Mood value = entry2.getValue();
            org.json.JSONArray jSONArray8 = new org.json.JSONArray();
            java.util.Iterator<java.lang.String> it8 = value.tags.iterator();
            while (it8.hasNext()) {
                jSONArray8.put(it8.next());
            }
            jSONObject3.put(entry2.getKey().toString(), new org.json.JSONObject().put("score", value.score).put("tags", jSONArray8).put("note", value.note).put("auto", arr(value.auto)));
        }
        jSONObject.put("moods", jSONObject3);
        org.json.JSONArray jSONArray9 = new org.json.JSONArray();
        java.util.Iterator<java.lang.String> it9 = data.moodTags.iterator();
        while (it9.hasNext()) {
            jSONArray9.put(it9.next());
        }
        jSONObject.put("moodTags", jSONArray9);
        org.json.JSONArray jSONArray10 = new org.json.JSONArray();
        java.util.Iterator<app.personal.habits.Mind.Win> it10 = data.wins.iterator();
        while (it10.hasNext()) {
            app.personal.habits.Mind.Win next6 = it10.next();
            jSONArray10.put(new org.json.JSONObject().put("id", next6.id).put("date", str(next6.date)).put("text", next6.text));
        }
        jSONObject.put("wins", jSONArray10);
        org.json.JSONArray jSONArray11 = new org.json.JSONArray();
        java.util.Iterator<java.time.LocalDate> it11 = data.lowDays.iterator();
        while (it11.hasNext()) {
            jSONArray11.put(it11.next().toString());
        }
        jSONObject.put("lowDays", jSONArray11);
        org.json.JSONObject jSONObject4 = new org.json.JSONObject();
        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Day> entry3 : data.journal.entrySet()) {
            if (!entry3.getValue().isEmpty()) {
                jSONObject4.put(entry3.getKey().toString(), dayJson(entry3.getValue()));
            }
        }
        jSONObject.put("journal", jSONObject4);
        org.json.JSONObject jSONObject5 = new org.json.JSONObject();
        for (java.util.Map.Entry<java.lang.String, java.util.ArrayList<java.lang.String>> entry4 : data.chips.entrySet()) {
            jSONObject5.put(entry4.getKey(), arr(entry4.getValue()));
        }
        jSONObject.put("chips", jSONObject5);
        jSONObject.put("morningAt", data.morningAt).put("eveningAt", data.eveningAt);
        org.json.JSONArray jSONArray12 = new org.json.JSONArray();
        java.util.Iterator<java.time.LocalDate[]> it12 = data.drills.iterator();
        while (it12.hasNext()) {
            java.time.LocalDate[] next7 = it12.next();
            jSONArray12.put(new org.json.JSONObject().put("from", next7[0].toString()).put("to", next7[1].toString()));
        }
        jSONObject.put("drills", jSONArray12);
        org.json.JSONArray jSONArray13 = new org.json.JSONArray();
        java.util.Iterator<app.personal.habits.Mind.Done> it13 = data.log.iterator();
        while (it13.hasNext()) {
            app.personal.habits.Mind.Done next8 = it13.next();
            jSONArray13.put(new org.json.JSONObject().put("d", next8.date.toString()).put("t", next8.title).put("l", next8.list));
        }
        jSONObject.put("log", jSONArray13);
        jSONObject.put("settings", new org.json.JSONObject().put("weekStart", data.weekStart.name()).put("vacations", jSONArray7).put("accent", data.accent).put("dayStart", data.dayStart));
        return jSONObject;
    }

    private static org.json.JSONArray arr(java.util.Collection<java.lang.String> collection) {
        org.json.JSONArray jSONArray = new org.json.JSONArray();
        java.util.Iterator<java.lang.String> it = collection.iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next());
        }
        return jSONArray;
    }

    private static void fill(java.util.Collection<java.lang.String> collection, org.json.JSONArray jSONArray) throws org.json.JSONException {
        if (jSONArray != null) {
            for (int i = 0; i < jSONArray.length(); i++) {
                collection.add(jSONArray.getString(i));
            }
        }
    }

    private static org.json.JSONObject dayJson(app.personal.habits.Mind.Day day) throws org.json.JSONException {
        org.json.JSONObject jSONObject = new org.json.JSONObject();
        if (day.gratitude != null) {
            jSONObject.put("gratitude", new org.json.JSONObject().put("prompt", day.gratitude.prompt).put("lines", arr(day.gratitude.lines)));
        }
        jSONObject.put("evening", day.evening).put("breakfast", day.breakfast).put("lunch", day.lunch).put("dinner", day.dinner).put("snacks", day.snacks).put("drinks", day.drinks).put("favMeal", day.favMeal).put("caffeine", day.caffeine).put("caffeineLast", day.caffeineLast).put("huel", day.huel).put("vegan", day.vegan).put("veganNote", day.veganNote).put("cooked", day.cooked).put("meds", arr(day.meds)).put("moves", arr(day.moves)).put("workout", day.workout).put("outside", day.outside).put("sleep", day.sleep).put("wins", arr(day.wins)).put("pleasure", day.pleasure).put("laughed", day.laughed).put("kindTo", day.kindTo).put("kindBy", day.kindBy).put("people", arr(day.people)).put("goodTalk", day.goodTalk).put("wife", day.wife).put("learning", arr(day.learning)).put("learnMin", day.learnMin).put("learnNote", day.learnNote).put("notes", day.notes);
        return jSONObject;
    }

    private static app.personal.habits.Mind.Day dayFrom(org.json.JSONObject jSONObject) throws org.json.JSONException {
        app.personal.habits.Mind.Day day = new app.personal.habits.Mind.Day();
        org.json.JSONObject optJSONObject = jSONObject.optJSONObject("gratitude");
        if (optJSONObject != null) {
            day.gratitude = new app.personal.habits.Mind.Entry();
            day.gratitude.prompt = optJSONObject.optString("prompt", "");
            fill(day.gratitude.lines, optJSONObject.optJSONArray("lines"));
        }
        day.evening = jSONObject.optBoolean("evening", false);
        day.breakfast = jSONObject.optString("breakfast", "");
        day.lunch = jSONObject.optString("lunch", "");
        day.dinner = jSONObject.optString("dinner", "");
        day.snacks = jSONObject.optString("snacks", "");
        day.drinks = jSONObject.optString("drinks", "");
        day.favMeal = jSONObject.optString("favMeal", "");
        day.caffeine = jSONObject.optInt("caffeine", -1);
        day.caffeineLast = jSONObject.optInt("caffeineLast", -1);
        day.huel = jSONObject.optInt("huel", -1);
        day.vegan = jSONObject.optInt("vegan", 0);
        day.veganNote = jSONObject.optString("veganNote", "");
        day.cooked = jSONObject.optInt("cooked", 0);
        fill(day.meds, jSONObject.optJSONArray("meds"));
        fill(day.moves, jSONObject.optJSONArray("moves"));
        day.workout = jSONObject.optString("workout", "");
        day.outside = jSONObject.optInt("outside", -1);
        day.sleep = jSONObject.optInt("sleep", 0);
        fill(day.wins, jSONObject.optJSONArray("wins"));
        day.pleasure = jSONObject.optString("pleasure", "");
        day.laughed = jSONObject.optString("laughed", "");
        day.kindTo = jSONObject.optString("kindTo", "");
        day.kindBy = jSONObject.optString("kindBy", "");
        fill(day.people, jSONObject.optJSONArray("people"));
        day.goodTalk = jSONObject.optString("goodTalk", "");
        day.wife = jSONObject.optString("wife", "");
        fill(day.learning, jSONObject.optJSONArray("learning"));
        day.learnMin = jSONObject.optInt("learnMin", -1);
        day.learnNote = jSONObject.optString("learnNote", "");
        day.notes = jSONObject.optString("notes", "");
        return day;
    }

    private static org.json.JSONObject entriesJson(app.personal.habits.Habit habit) throws org.json.JSONException {
        org.json.JSONObject jSONObject = new org.json.JSONObject();
        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Entry> entry : habit.entries.entrySet()) {
            org.json.JSONArray jSONArray = new org.json.JSONArray();
            java.util.Iterator<java.lang.String> it = entry.getValue().lines.iterator();
            while (it.hasNext()) {
                jSONArray.put(it.next());
            }
            jSONObject.put(entry.getKey().toString(), new org.json.JSONObject().put("prompt", entry.getValue().prompt).put("lines", jSONArray));
        }
        return jSONObject;
    }

    static app.personal.habits.Store.Data fromJson(java.lang.String str) throws org.json.JSONException {
        java.lang.String str2;
        org.json.JSONObject jSONObject = new org.json.JSONObject(str);
        if (!jSONObject.has("habits") || !jSONObject.has("todos")) {
            throw new org.json.JSONException("Not a Habits backup");
        }
        app.personal.habits.Store.Data data = new app.personal.habits.Store.Data();
        int optInt = jSONObject.optInt("v", 2);
        java.util.HashSet hashSet = new java.util.HashSet();
        org.json.JSONArray jSONArray = jSONObject.getJSONArray("habits");
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= jSONArray.length()) {
                break;
            }
            org.json.JSONObject jSONObject2 = jSONArray.getJSONObject(i2);
            app.personal.habits.Habit habit = new app.personal.habits.Habit();
            habit.id = jSONObject2.getString("id");
            habit.name = jSONObject2.optString("name", "");
            habit.emoji = jSONObject2.optString("emoji", "");
            habit.color = jSONObject2.optInt("color", PALETTE[i2 % PALETTE.length]);
            habit.avoid = jSONObject2.optBoolean("avoid", false);
            if (jSONObject2.optBoolean("free", false)) {
                hashSet.add(habit.id);
            }
            habit.sched = jSONObject2.optInt("sched", 0);
            habit.dayMask = jSONObject2.optInt("dayMask", 127);
            habit.perWeek = java.lang.Math.max(1, jSONObject2.optInt("perWeek", 3));
            habit.perDay = java.lang.Math.max(1, jSONObject2.optInt("perDay", 1));
            org.json.JSONObject optJSONObject = jSONObject2.optJSONObject("values");
            org.json.JSONObject optJSONObject2 = optJSONObject == null ? jSONObject2.optJSONObject("counts") : optJSONObject;
            if (optJSONObject2 != null) {
                java.util.Iterator<java.lang.String> keys = optJSONObject2.keys();
                while (keys.hasNext()) {
                    java.lang.String next = keys.next();
                    double optDouble = optJSONObject2.optDouble(next, 0.0d);
                    if (optDouble > 0.0d) {
                        habit.values.put(java.time.LocalDate.parse(next), java.lang.Double.valueOf(optDouble));
                    }
                }
            }
            habit.icon = jSONObject2.optString("icon", "");
            habit.limit = java.lang.Math.max(0, jSONObject2.optInt("limit", 0));
            habit.kind = jSONObject2.optInt("kind", 0);
            habit.goal = jSONObject2.optDouble("goal", 1.0d);
            if (habit.goal <= 0.0d) {
                habit.goal = 1.0d;
            }
            habit.unit = jSONObject2.optString("unit", "");
            habit.step = jSONObject2.optDouble("step", 1.0d);
            if (habit.step <= 0.0d) {
                habit.step = 1.0d;
            }
            habit.tod = jSONObject2.optInt("tod", 0);
            habit.nag = java.lang.Math.max(0, jSONObject2.optInt("nag", 0));
            habit.timerStart = jSONObject2.optLong("timerStart", 0L);
            habit.journal = jSONObject2.optBoolean("journal", false);
            habit.lines = java.lang.Math.max(1, java.lang.Math.min(10, jSONObject2.optInt("lines", 3)));
            habit.pack = jSONObject2.optString("pack", "");
            habit.gentle = jSONObject2.optBoolean("gentle", false);
            habit.essential = jSONObject2.optBoolean("essential", false);
            habit.breath = jSONObject2.optBoolean("breath", false);
            habit.pattern = java.lang.Math.max(0, jSONObject2.optInt("pattern", 0));
            habit.drill = jSONObject2.optBoolean("drill", false);
            habit.dice = java.lang.Math.max(0, java.lang.Math.min(2, jSONObject2.optInt("dice", 0)));
            org.json.JSONObject optJSONObject3 = jSONObject2.optJSONObject("entries");
            if (optJSONObject3 != null) {
                java.util.Iterator<java.lang.String> keys2 = optJSONObject3.keys();
                while (keys2.hasNext()) {
                    java.lang.String next2 = keys2.next();
                    org.json.JSONObject jSONObject3 = optJSONObject3.getJSONObject(next2);
                    app.personal.habits.Mind.Entry entry = new app.personal.habits.Mind.Entry();
                    entry.prompt = jSONObject3.optString("prompt", "");
                    org.json.JSONArray optJSONArray = jSONObject3.optJSONArray("lines");
                    if (optJSONArray != null) {
                        for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
                            entry.lines.add(optJSONArray.optString(i3, ""));
                        }
                    }
                    habit.entries.put(java.time.LocalDate.parse(next2), entry);
                }
            }
            habit.color = upgradeColor(habit.color, optInt);
            if (optInt < 3 && habit.avoid) {
                habit.values.clear();
                habit.perDay = 1;
            }
            if (habit.avoid) {
                habit.kind = 0;
                habit.sched = 0;
            }
            org.json.JSONArray optJSONArray2 = jSONObject2.optJSONArray("skips");
            if (optJSONArray2 != null) {
                for (int i4 = 0; i4 < optJSONArray2.length(); i4++) {
                    habit.skips.add(java.time.LocalDate.parse(optJSONArray2.getString(i4)));
                }
            }
            org.json.JSONArray optJSONArray3 = jSONObject2.optJSONArray("reminders");
            if (optJSONArray3 != null) {
                for (int i5 = 0; i5 < optJSONArray3.length(); i5++) {
                    habit.reminders.add(java.lang.Integer.valueOf(optJSONArray3.getInt(i5)));
                }
            }
            habit.created = date(jSONObject2, "created");
            if (habit.created == null) {
                habit.created = habit.values.isEmpty() ? app.personal.habits.Clock.today() : habit.values.firstKey();
            }
            data.habits.add(habit);
            i = i2 + 1;
        }
        org.json.JSONArray jSONArray2 = jSONObject.getJSONArray("todos");
        for (int i6 = 0; i6 < jSONArray2.length(); i6++) {
            org.json.JSONObject jSONObject4 = jSONArray2.getJSONObject(i6);
            app.personal.habits.Todo todo = new app.personal.habits.Todo();
            todo.id = jSONObject4.getString("id");
            todo.listId = jSONObject4.optString("listId", null);
            todo.title = jSONObject4.optString("title", "");
            todo.notes = jSONObject4.optString("notes", "");
            try {
                todo.repeat = app.personal.habits.Repeat.valueOf(jSONObject4.optString("repeat", "NONE"));
            } catch (java.lang.IllegalArgumentException e) {
                todo.repeat = app.personal.habits.Repeat.NONE;
            }
            todo.every = java.lang.Math.max(1, jSONObject4.optInt("every", 1));
            todo.dayMask = jSONObject4.optInt("dayMask", 0);
            todo.monthDays = jSONObject4.optLong("monthDays", 0L);
            todo.fromCompletion = jSONObject4.optBoolean("fromCompletion", false);
            todo.due = date(jSONObject4, "due");
            todo.time = jSONObject4.optInt("time", -1);
            todo.lastDone = date(jSONObject4, "lastDone");
            todo.doneCount = jSONObject4.optInt("doneCount", 0);
            todo.snoozeUntil = jSONObject4.optLong("snoozeUntil", 0L);
            todo.nag = java.lang.Math.max(0, jSONObject4.optInt("nag", 0));
            todo.checked = jSONObject4.optBoolean("checked", false);
            todo.flagged = jSONObject4.optBoolean("flagged", false);
            todo.order = jSONObject4.optLong("order", i6 + 1);
            todo.quest = jSONObject4.optBoolean("quest", false);
            todo.todayCount = java.lang.Math.max(0, jSONObject4.optInt("todayCount", 0));
            todo.roll = jSONObject4.optBoolean("roll", false);
            todo.dice = java.lang.Math.max(0, java.lang.Math.min(2, jSONObject4.optInt("dice", 0)));
            if (optInt < 4 && !jSONObject4.has("roll")) {
                todo.roll = todo.repeat == app.personal.habits.Repeat.WEEKDAYS || (todo.repeat == app.personal.habits.Repeat.DAYS && todo.every <= 2);
            }
            org.json.JSONArray optJSONArray4 = jSONObject4.optJSONArray("subtasks");
            if (optJSONArray4 != null) {
                for (int i7 = 0; i7 < optJSONArray4.length(); i7++) {
                    org.json.JSONObject jSONObject5 = optJSONArray4.getJSONObject(i7);
                    todo.subtasks.add(new app.personal.habits.Todo.Sub(jSONObject5.optString("text", ""), jSONObject5.optBoolean("done", false)));
                }
            }
            if (todo.due == null && todo.repeat != app.personal.habits.Repeat.NONE) {
                todo.due = app.personal.habits.Clock.today();
            }
            data.todos.add(todo);
        }
        org.json.JSONArray optJSONArray5 = jSONObject.optJSONArray("lists");
        if (optJSONArray5 != null) {
            for (int i8 = 0; i8 < optJSONArray5.length(); i8++) {
                org.json.JSONObject jSONObject6 = optJSONArray5.getJSONObject(i8);
                app.personal.habits.TodoList todoList = new app.personal.habits.TodoList(jSONObject6.getString("id"), jSONObject6.optString("name", "List"), jSONObject6.optInt("color", PALETTE[0]));
                todoList.color = upgradeColor(todoList.color, optInt);
                todoList.type = jSONObject6.optInt("type", 0);
                todoList.sort = jSONObject6.optInt("sort", 0);
                data.lists.add(todoList);
            }
        }
        java.util.Iterator<app.personal.habits.TodoList> it = data.lists.iterator();
        while (true) {
            if (!it.hasNext()) {
                str2 = "default";
                break;
            }
            app.personal.habits.TodoList next3 = it.next();
            if (!next3.checklist()) {
                str2 = next3.id;
                break;
            }
        }
        java.util.Iterator it2 = new java.util.ArrayList(data.habits).iterator();
        while (it2.hasNext()) {
            app.personal.habits.Habit habit2 = (app.personal.habits.Habit) it2.next();
            if (hashSet.contains(habit2.id)) {
                app.personal.habits.Todo todo2 = new app.personal.habits.Todo();
                todo2.id = habit2.id;
                todo2.listId = str2;
                todo2.title = habit2.name;
                todo2.quest = true;
                todo2.order = data.todos.size() + 1;
                if (!habit2.values.isEmpty()) {
                    todo2.lastDone = habit2.values.lastKey();
                    todo2.todayCount = java.lang.Math.max(1, (int) java.lang.Math.round(habit2.values.lastEntry().getValue().doubleValue()));
                    java.util.Iterator<java.lang.Double> it3 = habit2.values.values().iterator();
                    while (it3.hasNext()) {
                        todo2.doneCount += java.lang.Math.max(1, (int) java.lang.Math.round(it3.next().doubleValue()));
                    }
                }
                data.todos.add(todo2);
                data.habits.remove(habit2);
            }
        }
        org.json.JSONObject optJSONObject4 = jSONObject.optJSONObject("moods");
        if (optJSONObject4 != null) {
            java.util.Iterator<java.lang.String> keys3 = optJSONObject4.keys();
            while (keys3.hasNext()) {
                java.lang.String next4 = keys3.next();
                org.json.JSONObject jSONObject7 = optJSONObject4.getJSONObject(next4);
                app.personal.habits.Mind.Mood mood = new app.personal.habits.Mind.Mood();
                mood.score = java.lang.Math.max(1, java.lang.Math.min(5, jSONObject7.optInt("score", 3)));
                org.json.JSONArray optJSONArray6 = jSONObject7.optJSONArray("tags");
                if (optJSONArray6 != null) {
                    for (int i9 = 0; i9 < optJSONArray6.length(); i9++) {
                        mood.tags.add(optJSONArray6.getString(i9));
                    }
                }
                mood.note = jSONObject7.optString("note", "");
                fill(mood.auto, jSONObject7.optJSONArray("auto"));
                data.moods.put(java.time.LocalDate.parse(next4), mood);
            }
        }
        org.json.JSONArray optJSONArray7 = jSONObject.optJSONArray("moodTags");
        if (optJSONArray7 != null) {
            for (int i10 = 0; i10 < optJSONArray7.length(); i10++) {
                data.moodTags.add(optJSONArray7.getString(i10));
            }
        }
        org.json.JSONArray optJSONArray8 = jSONObject.optJSONArray("wins");
        if (optJSONArray8 != null) {
            for (int i11 = 0; i11 < optJSONArray8.length(); i11++) {
                org.json.JSONObject jSONObject8 = optJSONArray8.getJSONObject(i11);
                app.personal.habits.Mind.Win win = new app.personal.habits.Mind.Win();
                win.id = jSONObject8.optString("id", newId());
                win.date = date(jSONObject8, "date");
                if (win.date == null) {
                    win.date = app.personal.habits.Clock.today();
                }
                win.text = jSONObject8.optString("text", "");
                data.wins.add(win);
            }
        }
        org.json.JSONObject optJSONObject5 = jSONObject.optJSONObject("journal");
        if (optJSONObject5 != null) {
            java.util.Iterator<java.lang.String> keys4 = optJSONObject5.keys();
            while (keys4.hasNext()) {
                java.lang.String next5 = keys4.next();
                data.journal.put(java.time.LocalDate.parse(next5), dayFrom(optJSONObject5.getJSONObject(next5)));
            }
        }
        org.json.JSONObject optJSONObject6 = jSONObject.optJSONObject("chips");
        if (optJSONObject6 != null) {
            java.util.Iterator<java.lang.String> keys5 = optJSONObject6.keys();
            while (keys5.hasNext()) {
                java.lang.String next6 = keys5.next();
                java.util.ArrayList<java.lang.String> arrayList = new java.util.ArrayList<>();
                fill(arrayList, optJSONObject6.optJSONArray(next6));
                data.chips.put(next6, arrayList);
            }
        }
        data.morningAt = jSONObject.optInt("morningAt", -1);
        data.eveningAt = jSONObject.optInt("eveningAt", -1);
        java.util.Iterator it4 = new java.util.ArrayList(data.habits).iterator();
        while (it4.hasNext()) {
            app.personal.habits.Habit habit3 = (app.personal.habits.Habit) it4.next();
            if (habit3.journal && (habit3.pack.equals("gratitude") || habit3.pack.equals("evening"))) {
                boolean equals = habit3.pack.equals("gratitude");
                for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Entry> entry2 : habit3.entries.entrySet()) {
                    app.personal.habits.Mind.Day day = data.day(entry2.getKey());
                    app.personal.habits.Mind.Entry value = entry2.getValue();
                    if (equals) {
                        if (day.gratitude == null) {
                            day.gratitude = value.copy();
                        }
                    } else {
                        java.lang.String trim = value.lines.size() > 0 ? value.lines.get(0).trim() : "";
                        java.lang.String trim2 = value.lines.size() > 1 ? value.lines.get(1).trim() : "";
                        java.lang.String trim3 = value.lines.size() > 2 ? value.lines.get(2).trim() : "";
                        if (!trim.isEmpty()) {
                            day.wins.add(trim);
                        }
                        java.lang.StringBuilder sb = new java.lang.StringBuilder(day.notes);
                        if (!trim2.isEmpty()) {
                            sb.append(sb.length() > 0 ? "\n" : "").append("Let go: ").append(trim2);
                        }
                        if (!trim3.isEmpty()) {
                            sb.append(sb.length() > 0 ? "\n" : "").append("Tomorrow: ").append(trim3);
                        }
                        day.notes = sb.toString();
                        if (!value.isEmpty()) {
                            day.evening = true;
                        }
                    }
                }
                if (!habit3.reminders.isEmpty()) {
                    if (equals && data.morningAt < 0) {
                        data.morningAt = habit3.reminders.get(0).intValue();
                    }
                    if (!equals && data.eveningAt < 0) {
                        data.eveningAt = habit3.reminders.get(0).intValue();
                    }
                }
                data.habits.remove(habit3);
            }
        }
        org.json.JSONArray optJSONArray9 = jSONObject.optJSONArray("drills");
        if (optJSONArray9 != null) {
            for (int i12 = 0; i12 < optJSONArray9.length(); i12++) {
                org.json.JSONObject jSONObject9 = optJSONArray9.getJSONObject(i12);
                java.time.LocalDate date = date(jSONObject9, "from");
                java.time.LocalDate date2 = date(jSONObject9, "to");
                if (date != null) {
                    java.util.ArrayList<java.time.LocalDate[]> arrayList2 = data.drills;
                    java.time.LocalDate[] localDateArr = new java.time.LocalDate[2];
                    localDateArr[0] = date;
                    if (date2 == null || date2.isBefore(date)) {
                        date2 = date;
                    }
                    localDateArr[1] = date2;
                    arrayList2.add(localDateArr);
                }
            }
        }
        org.json.JSONArray optJSONArray10 = jSONObject.optJSONArray("log");
        if (optJSONArray10 != null) {
            for (int i13 = 0; i13 < optJSONArray10.length(); i13++) {
                org.json.JSONObject jSONObject10 = optJSONArray10.getJSONObject(i13);
                java.time.LocalDate date3 = date(jSONObject10, "d");
                if (date3 != null) {
                    data.log.add(new app.personal.habits.Mind.Done(date3, jSONObject10.optString("t", ""), jSONObject10.optString("l", "")));
                }
            }
        }
        org.json.JSONArray optJSONArray11 = jSONObject.optJSONArray("lowDays");
        if (optJSONArray11 != null) {
            for (int i14 = 0; i14 < optJSONArray11.length(); i14++) {
                data.lowDays.add(java.time.LocalDate.parse(optJSONArray11.getString(i14)));
            }
        }
        org.json.JSONObject optJSONObject7 = jSONObject.optJSONObject("settings");
        if (optJSONObject7 != null) {
            try {
                data.weekStart = java.time.DayOfWeek.valueOf(optJSONObject7.optString("weekStart", "SUNDAY"));
            } catch (java.lang.IllegalArgumentException e2) {
                data.weekStart = java.time.DayOfWeek.SUNDAY;
            }
            data.accent = optJSONObject7.optString("accent", "cyan");
            data.dayStart = optJSONObject7.optInt("dayStart", 180);
            org.json.JSONArray optJSONArray12 = optJSONObject7.optJSONArray("vacations");
            if (optJSONArray12 != null) {
                for (int i15 = 0; i15 < optJSONArray12.length(); i15++) {
                    org.json.JSONObject jSONObject11 = optJSONArray12.getJSONObject(i15);
                    java.time.LocalDate date4 = date(jSONObject11, "from");
                    if (date4 != null) {
                        data.vacations.add(new java.time.LocalDate[]{date4, date(jSONObject11, "to")});
                    }
                }
            }
        }
        return data;
    }

    private static app.personal.habits.Store.Data migrateV1(android.content.SharedPreferences sharedPreferences) {
        app.personal.habits.Store.Data data = new app.personal.habits.Store.Data();
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(sharedPreferences.getString("habits", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
                app.personal.habits.Habit habit = new app.personal.habits.Habit();
                habit.id = jSONObject.getString("id");
                habit.name = jSONObject.optString("name", "");
                habit.avoid = jSONObject.optBoolean("avoid", false);
                habit.color = PALETTE[i % PALETTE.length];
                org.json.JSONArray optJSONArray = jSONObject.optJSONArray("done");
                if (optJSONArray != null && !habit.avoid) {
                    for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                        habit.values.put(java.time.LocalDate.parse(optJSONArray.getString(i2)), java.lang.Double.valueOf(1.0d));
                    }
                }
                java.time.LocalDate localDate = null;
                if (optJSONArray != null && optJSONArray.length() > 0) {
                    localDate = java.time.LocalDate.parse(optJSONArray.getString(0));
                }
                if (localDate == null) {
                    localDate = app.personal.habits.Clock.today();
                }
                habit.created = localDate;
                data.habits.add(habit);
            }
        } catch (java.lang.Exception e) {
        }
        try {
            org.json.JSONArray jSONArray2 = new org.json.JSONArray(sharedPreferences.getString("todos", "[]"));
            for (int i3 = 0; i3 < jSONArray2.length(); i3++) {
                org.json.JSONObject jSONObject2 = jSONArray2.getJSONObject(i3);
                app.personal.habits.Todo todo = new app.personal.habits.Todo();
                todo.id = jSONObject2.getString("id");
                todo.title = jSONObject2.optString("title", "");
                try {
                    todo.repeat = app.personal.habits.Repeat.valueOf(jSONObject2.optString("repeat", "NONE"));
                } catch (java.lang.IllegalArgumentException e2) {
                    todo.repeat = app.personal.habits.Repeat.NONE;
                }
                todo.every = java.lang.Math.max(1, jSONObject2.optInt("every", 1));
                todo.due = date(jSONObject2, "due");
                if (todo.due == null) {
                    todo.due = app.personal.habits.Clock.today();
                }
                data.todos.add(todo);
            }
        } catch (java.lang.Exception e3) {
        }
        return data;
    }
}
