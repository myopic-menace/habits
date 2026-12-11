package app.personal.habits;

/* loaded from: classes.dex */
public final class Auto {
    private static final java.lang.String[] MOVE_WORDS = {"walk", "run", "exercise", "workout", "work out", "gym", "yoga", "bike", "cycle", "stretch", "swim", "lift", "hike"};

    private Auto() {
    }

    public static int rollForward(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        java.util.Iterator<app.personal.habits.Todo> it = data.todos.iterator();
        int i = 0;
        while (it.hasNext()) {
            app.personal.habits.Todo next = it.next();
            if (next.roll && !next.quest && next.repeat != app.personal.habits.Repeat.NONE && next.due != null && next.due.isBefore(localDate)) {
                next.due = next.repeat == app.personal.habits.Repeat.WEEKDAYS ? next.firstOnOrAfter(localDate) : localDate;
                next.snoozeUntil = 0L;
                i++;
            }
        }
        return i;
    }

    private static boolean has(java.lang.String str, java.lang.String... strArr) {
        java.lang.String lowerCase = str.toLowerCase(java.util.Locale.ROOT);
        for (java.lang.String str2 : strArr) {
            if (lowerCase.contains(str2)) {
                return true;
            }
        }
        return false;
    }

    private static boolean sameThing(java.lang.String str, java.lang.String str2) {
        java.lang.String trim = str.toLowerCase(java.util.Locale.ROOT).trim();
        java.lang.String trim2 = str2.toLowerCase(java.util.Locale.ROOT).trim();
        if (trim2.isEmpty()) {
            return false;
        }
        if (trim.equals(trim2) || trim.contains(trim2)) {
            return true;
        }
        if (trim2.equals("workout")) {
            return has(trim, "workout", "work out", "exercise", "gym");
        }
        return false;
    }

    public static void prefill(app.personal.habits.Store.Data data, app.personal.habits.Mind.Day day, java.time.LocalDate localDate) {
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (!next.journal) {
                if (has(next.name, "huel") && day.huel < 0 && next.value(localDate) > 0.0d) {
                    day.huel = (int) java.lang.Math.round(next.value(localDate));
                }
                if (has(next.name, "vegan") && day.vegan == 0 && next.scheduled(localDate)) {
                    if (next.avoid) {
                        if (next.slipped(localDate)) {
                            day.vegan = 2;
                        }
                    } else if (next.complete(localDate)) {
                        day.vegan = 1;
                    }
                }
                if (!next.avoid && next.complete(localDate) && next.scheduled(localDate)) {
                    if (has(next.name, "walk")) {
                        day.moves.add("Walk");
                    } else if (has(next.name, "workout", "work out", "exercise", "gym")) {
                        day.moves.add("Workout");
                    } else if (has(next.name, "run")) {
                        day.moves.add("Run");
                    } else if (has(next.name, "yoga")) {
                        day.moves.add("Yoga");
                    } else if (has(next.name, "stretch")) {
                        day.moves.add("Stretch");
                    } else if (has(next.name, "bike", "cycle")) {
                        day.moves.add("Bike");
                    }
                }
            }
        }
        java.util.Iterator<app.personal.habits.Mind.Done> it2 = data.log.iterator();
        while (it2.hasNext()) {
            app.personal.habits.Mind.Done next2 = it2.next();
            if (localDate.equals(next2.date) && has(next2.title, "exercise", "workout", "work out", "gym")) {
                day.moves.add("Workout");
            }
        }
    }

    public static java.util.List<java.lang.String> pushToHabits(app.personal.habits.Store.Data data, app.personal.habits.Mind.Day day, java.time.LocalDate localDate) {
        boolean z;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            if (!next.journal && next.kind != 2) {
                double value = next.value(localDate);
                if (!has(next.name, "huel") || day.huel <= 0 || next.avoid) {
                    if (has(next.name, "vegan")) {
                        if (next.avoid) {
                            if (day.vegan == 2 && value < 1.0d) {
                                next.setValue(localDate, 1.0d);
                            }
                        } else if (day.vegan == 1 && !next.complete(localDate)) {
                            next.setValue(localDate, java.lang.Math.max(1.0d, next.dayTarget()));
                        }
                    } else if (!next.avoid && next.kind == 0) {
                        if (day.meds.isEmpty()) {
                            z = false;
                        } else {
                            boolean z2 = has(next.name, "meds", "medication", "medicine", "vitamin", "supplement");
                            java.util.Iterator<java.lang.String> it2 = day.meds.iterator();
                            while (true) {
                                z = z2;
                                if (!it2.hasNext()) {
                                    break;
                                }
                                z2 = next.name.trim().equalsIgnoreCase(it2.next().trim()) ? true : z;
                            }
                        }
                        java.util.Iterator<java.lang.String> it3 = day.moves.iterator();
                        while (it3.hasNext()) {
                            if (sameThing(next.name, it3.next())) {
                                z = true;
                            }
                        }
                        if (z && value < 1.0d) {
                            next.setValue(localDate, java.lang.Math.max(value, 1.0d));
                        }
                    }
                } else if (day.huel > value) {
                    next.setValue(localDate, day.huel);
                }
                if (next.value(localDate) != value) {
                    arrayList.add(next.name);
                }
            }
        }
        return arrayList;
    }

    public static java.util.LinkedHashSet<java.lang.String> tagsFor(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        boolean z;
        int i = 0;
        java.util.LinkedHashSet<java.lang.String> linkedHashSet = new java.util.LinkedHashSet<>();
        app.personal.habits.Mind.Day day = data.journal.get(localDate);
        boolean z2 = (day == null || day.moves.isEmpty()) ? false : true;
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (true) {
            z = z2;
            if (!it.hasNext()) {
                break;
            }
            app.personal.habits.Habit next = it.next();
            z2 = (next.avoid || next.journal || !has(next.name, MOVE_WORDS) || next.value(localDate) <= 0.0d || !next.complete(localDate)) ? z : true;
        }
        java.util.Iterator<app.personal.habits.Mind.Done> it2 = data.log.iterator();
        while (it2.hasNext()) {
            app.personal.habits.Mind.Done next2 = it2.next();
            if (localDate.equals(next2.date)) {
                i++;
                if (has(next2.title, MOVE_WORDS)) {
                    z = true;
                }
            }
        }
        if (z) {
            linkedHashSet.add("Exercised");
        }
        if (day != null && day.sleep >= 4) {
            linkedHashSet.add("Slept well");
        }
        if (day != null && day.sleep >= 1 && day.sleep <= 2) {
            linkedHashSet.add("Slept badly");
        }
        if (day != null && day.outside >= 30) {
            linkedHashSet.add("Outside");
        }
        if (day != null && day.people.size() >= 2) {
            linkedHashSet.add("Social");
        }
        if (i >= 5) {
            linkedHashSet.add("Productive");
        }
        if (data.drill(localDate)) {
            linkedHashSet.add("Drill");
        }
        return linkedHashSet;
    }

    public static boolean applyTags(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        java.lang.String str;
        app.personal.habits.Mind.Mood mood = data.moods.get(localDate);
        if (mood == null) {
            return false;
        }
        java.util.Iterator<java.lang.String> it = tagsFor(data, localDate).iterator();
        boolean z = false;
        while (it.hasNext()) {
            java.lang.String next = it.next();
            if (!mood.auto.contains(next)) {
                mood.auto.add(next);
                z = true;
                if (next.equals("Slept well")) {
                    str = "Slept badly";
                } else {
                    str = next.equals("Slept badly") ? "Slept well" : null;
                }
                if (str != null && mood.auto.contains(str)) {
                    mood.tags.remove(str);
                }
                mood.tags.add(next);
            }
        }
        return z;
    }

    public static java.lang.String field(app.personal.habits.Mind.Day day, java.lang.String str) {
        switch (str) {
            case "breakfast":
                return day.breakfast;
            case "lunch":
                return day.lunch;
            case "dinner":
                return day.dinner;
            case "snacks":
                return day.snacks;
            case "drinks":
                return day.drinks;
            case "favMeal":
                return day.favMeal;
            default:
                return "";
        }
    }

    public static java.util.List<java.lang.String> suggestions(app.personal.habits.Store.Data data, java.lang.String str, java.time.LocalDate localDate, java.lang.String str2, int i) {
        final java.util.HashMap hashMap = new java.util.HashMap();
        java.util.HashMap hashMap2 = new java.util.HashMap();
        int i2 = 0;
        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Day> entry : data.journal.entrySet()) {
            if (!entry.getKey().equals(localDate)) {
                int i3 = i2 + 1;
                for (java.lang.String str3 : field(entry.getValue(), str).split(",")) {
                    java.lang.String trim = str3.trim();
                    if (!trim.isEmpty() && trim.length() <= 40) {
                        java.lang.String lowerCase = trim.toLowerCase(java.util.Locale.ROOT);
                        int[] iArr = (int[]) hashMap.get(lowerCase);
                        if (iArr == null) {
                            iArr = new int[2];
                            hashMap.put(lowerCase, iArr);
                        }
                        iArr[0] = iArr[0] + 1;
                        iArr[1] = i3;
                        hashMap2.put(lowerCase, trim);
                    }
                }
                i2 = i3;
            }
        }
        java.util.LinkedHashSet linkedHashSet = new java.util.LinkedHashSet();
        for (java.lang.String str4 : str2.split(",")) {
            linkedHashSet.add(str4.trim().toLowerCase(java.util.Locale.ROOT));
        }
        java.util.ArrayList<java.lang.String> arrayList = new java.util.ArrayList(hashMap.keySet());
        arrayList.removeAll(linkedHashSet);
        java.util.Collections.sort(arrayList, new java.util.Comparator<java.lang.String>() { // from class: app.personal.habits.Auto.1
            @Override // java.util.Comparator
            public int compare(java.lang.String str5, java.lang.String str6) {
                int[] iArr2 = (int[]) hashMap.get(str5);
                int[] iArr3 = (int[]) hashMap.get(str6);
                return iArr2[0] != iArr3[0] ? iArr3[0] - iArr2[0] : iArr2[1] != iArr3[1] ? iArr3[1] - iArr2[1] : str5.compareTo(str6);
            }
        });
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        for (java.lang.String str5 : arrayList) {
            if (arrayList2.size() >= i) {
                break;
            }
            arrayList2.add((java.lang.String) hashMap2.get(str5));
        }
        return arrayList2;
    }

    public static java.lang.String addTo(java.lang.String str, java.lang.String str2) {
        java.lang.String trim = str.trim();
        if (trim.isEmpty()) {
            return str2;
        }
        return trim.endsWith(",") ? trim + " " + str2 : trim + ", " + str2;
    }

    public static boolean daily(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        return (rollForward(data, localDate) > 0) | applyTags(data, localDate) | applyTags(data, localDate.minusDays(1L));
    }

    static boolean rollable(app.personal.habits.Habit habit, java.time.LocalDate localDate, app.personal.habits.Habit.Env env) {
        return (habit.avoid || !habit.scheduled(localDate) || habit.complete(localDate) || habit.excused(localDate, env) || (habit.weekly() && habit.weekProgress(localDate, env) >= 1.0d) || habit.timerStart > 0 || !habit.inDice()) ? false : true;
    }

    static boolean rollable(app.personal.habits.Store.Data data, app.personal.habits.Todo todo, java.time.LocalDate localDate) {
        if (data.listOf(todo).checklist()) {
            return false;
        }
        if (!todo.quest && !todo.isDue(localDate)) {
            return false;
        }
        if (!data.lowDays.contains(localDate) || todo.flagged) {
            return todo.inDice();
        }
        return false;
    }
}
