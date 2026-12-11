package app.personal.habits;

/* loaded from: classes.dex */
public final class Mind {
    static final int MIN_DAYS = 4;
    static final double MIN_DIFF = 0.4d;
    public static final app.personal.habits.Mind.Pack GRATITUDE = new app.personal.habits.Mind.Pack("gratitude", "Gratitude", 3, new java.lang.String[]{"Three things you're grateful for today", "Someone who made your life easier lately", "Something small that went right", "A comfort you'd miss if it were gone", "Something about your home you appreciate", "A skill or ability you're glad you have", "Something you're looking forward to", "A moment from this week you'd keep", "Something your body did for you", "A person who taught you something", "Something in nature you noticed", "A problem that's easier than it used to be", "Something one of the cats did", "A food or drink you really enjoyed", "Something at work that went okay", "A tool or app that saves you time", "A memory that still makes you smile", "Something you got to choose today", "A kind thing someone said or did", "Something you learned recently", "A place you're glad exists", "Something you have now that past-you wanted", "A song, show or game you're enjoying", "Something you did for yourself", "A hard thing you got through", "Something ordinary that's actually great", "A way someone showed up for you", "Something that made you laugh", "A freedom you have that others don't", "Something you're proud of, even a little"}, null);
    public static final app.personal.habits.Mind.Pack REFLECT = new app.personal.habits.Mind.Pack("reflect", "Reflection", 1, new java.lang.String[]{"What's taking up the most room in your head right now?", "What would you tell a friend who had your day?", "What's one thing in your control this week?", "What drained you today, and what gave you energy?", "What are you avoiding, and what's the smallest first step?", "What story are you telling yourself? Is there a fairer version?", "What went better than you expected?", "What do you need more of this week?", "When did you feel most like yourself recently?", "What would make tomorrow 10% easier?", "What's something you're worrying about that might not happen?", "Who would you like to reach out to, and why?", "What did you handle well under pressure?", "What boundary do you need to hold?", "What are you learning about yourself lately?"}, null);
    public static final app.personal.habits.Mind.Pack CUSTOM = new app.personal.habits.Mind.Pack("", "Plain", 3, new java.lang.String[0], null);
    public static final app.personal.habits.Mind.Pack[] HABIT_PACKS = {REFLECT, CUSTOM};
    public static final java.lang.String[] MOOD_ICONS = {"mood-cry", "mood-sad", "mood-empty", "mood-smile", "mood-happy"};
    public static final java.lang.String[] MOOD_NAMES = {"Rough", "Low", "Okay", "Good", "Great"};
    public static final int[] MOOD_COLORS = {app.personal.habits.Pal.ROSE, app.personal.habits.Pal.LAVENDER, app.personal.habits.Pal.MIST, app.personal.habits.Pal.TEAL, app.personal.habits.Pal.AQUA};
    public static final java.lang.String[] DEFAULT_TAGS = {"Slept well", "Slept badly", "Exercised", "Outside", "Social", "Alone time", "Drill", "Gamed a lot", "Productive", "Stressed", "Sick", "Ate well"};
    public static final java.lang.String[] OUTSIDE_LABELS = {"None", "< 15 min", "15–30 min", "30–60 min", "1 hr +"};
    public static final int[] OUTSIDE_MINS = {0, 10, 20, 45, 75};
    public static final java.lang.String[] SLEEP_NAMES = {"Awful", "Poor", "Okay", "Good", "Great"};
    public static final java.lang.String[] COOKED_NAMES = {"Home", "Mix", "Out"};
    public static final java.lang.String[] DEFAULT_MOVES = {"Walk", "Workout", "Run", "Bike", "Stretch", "Yoga"};
    public static final java.lang.String[] DEFAULT_LEARNING = {"Chemistry", "Mandarin", "Duolingo", "Reading"};
    public static final app.personal.habits.Mind.DayTest MORNING_OK = new app.personal.habits.Mind.DayTest() { // from class: app.personal.habits.Mind.2
        @Override // app.personal.habits.Mind.DayTest
        public boolean ok(app.personal.habits.Mind.Day day) {
            return day.morningDone();
        }
    };
    public static final app.personal.habits.Mind.DayTest EVENING_OK = new app.personal.habits.Mind.DayTest() { // from class: app.personal.habits.Mind.3
        @Override // app.personal.habits.Mind.DayTest
        public boolean ok(app.personal.habits.Mind.Day day) {
            return day.evening;
        }
    };

    public interface DayTest {
        boolean ok(app.personal.habits.Mind.Day day);
    }

    private Mind() {
    }

    public static final class Entry {
        public java.lang.String prompt = "";
        public final java.util.ArrayList<java.lang.String> lines = new java.util.ArrayList<>();

        public app.personal.habits.Mind.Entry copy() {
            app.personal.habits.Mind.Entry entry = new app.personal.habits.Mind.Entry();
            entry.prompt = this.prompt;
            entry.lines.addAll(this.lines);
            return entry;
        }

        public boolean isEmpty() {
            java.util.Iterator<java.lang.String> it = this.lines.iterator();
            while (it.hasNext()) {
                if (!it.next().trim().isEmpty()) {
                    return false;
                }
            }
            return true;
        }

        public int filled() {
            int i = 0;
            java.util.Iterator<java.lang.String> it = this.lines.iterator();
            while (true) {
                int i2 = i;
                if (!it.hasNext()) {
                    return i2;
                }
                i = !it.next().trim().isEmpty() ? i2 + 1 : i2;
            }
        }
    }

    public static final class Pack {
        public final java.lang.String key;
        public final java.lang.String[] labels;
        public final int lines;
        public final java.lang.String name;
        public final java.lang.String[] prompts;

        Pack(java.lang.String str, java.lang.String str2, int i, java.lang.String[] strArr, java.lang.String[] strArr2) {
            this.key = str;
            this.name = str2;
            this.lines = i;
            this.prompts = strArr;
            this.labels = strArr2;
        }
    }

    public static app.personal.habits.Mind.Pack pack(java.lang.String str) {
        for (app.personal.habits.Mind.Pack pack : HABIT_PACKS) {
            if (pack.key.equals(str)) {
                return pack;
            }
        }
        return CUSTOM;
    }

    public static java.lang.String prompt(app.personal.habits.Mind.Pack pack, java.lang.String str, java.time.LocalDate localDate, int i) {
        if (pack.prompts.length == 0) {
            return "";
        }
        return pack.prompts[java.lang.Math.floorMod(((int) java.lang.Math.floorMod((str == null ? 0 : str.hashCode()) + (7 * localDate.toEpochDay()), pack.prompts.length)) + i, pack.prompts.length)];
    }

    public static java.lang.String label(app.personal.habits.Mind.Pack pack, int i) {
        return (pack.labels == null || i >= pack.labels.length) ? pack == REFLECT ? "Write as much or as little as you like" : (i + 1) + "." : pack.labels[i];
    }

    public static final class Mood {
        public int score = 3;
        public final java.util.LinkedHashSet<java.lang.String> tags = new java.util.LinkedHashSet<>();
        public java.lang.String note = "";
        public final java.util.LinkedHashSet<java.lang.String> auto = new java.util.LinkedHashSet<>();

        public app.personal.habits.Mind.Mood copy() {
            app.personal.habits.Mind.Mood mood = new app.personal.habits.Mind.Mood();
            mood.score = this.score;
            mood.tags.addAll(this.tags);
            mood.note = this.note;
            mood.auto.addAll(this.auto);
            return mood;
        }
    }

    public static int moodColor(int i) {
        return MOOD_COLORS[java.lang.Math.max(1, java.lang.Math.min(5, i)) - 1];
    }

    public static int moodStreak(java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> treeMap, java.time.LocalDate localDate) {
        java.time.LocalDate firstKey = treeMap.isEmpty() ? localDate : treeMap.firstKey();
        int i = 0;
        int i2 = 0;
        for (java.time.LocalDate localDate2 = localDate; !localDate2.isBefore(firstKey); localDate2 = localDate2.minusDays(1L)) {
            if (treeMap.containsKey(localDate2)) {
                i2++;
                i = 0;
            } else if (!localDate2.equals(localDate) && (i = i + 1) >= 3) {
                break;
            }
        }
        return i2;
    }

    public static double average(java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> treeMap, java.time.LocalDate localDate, java.time.LocalDate localDate2) {
        int i;
        double d = 0.0d;
        int i2 = 0;
        while (true) {
            i = i2;
            if (!treeMap.subMap(localDate, true, localDate2, true).entrySet().iterator().hasNext()) {
                break;
            }
            d += r4.next().getValue().score;
            i2 = i + 1;
        }
        if (i == 0) {
            return Double.NaN;
        }
        return d / i;
    }

    public static final class Insight {
        public final int days;
        public final double diff;
        public final java.lang.String text;

        Insight(java.lang.String str, double d, int i) {
            this.text = str;
            this.diff = d;
            this.days = i;
        }
    }

    public static java.util.List<app.personal.habits.Mind.Insight> insights(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        int i;
        int i2;
        java.lang.Boolean valueOf;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Mood> treeMap = data.moods;
        if (treeMap.size() >= 8) {
            app.personal.habits.Habit.Env env = data.env();
            java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
            while (it.hasNext()) {
                app.personal.habits.Habit next = it.next();
                double d = 0.0d;
                double d2 = 0.0d;
                java.util.Iterator<java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Mood>> it2 = treeMap.entrySet().iterator();
                int i8 = 0;
                int i9 = 0;
                while (it2.hasNext()) {
                    java.time.LocalDate key = it2.next().getKey();
                    if (!key.isAfter(localDate) && next.scheduled(key) && !next.excused(key, env) && (next.created == null || !key.isBefore(next.created))) {
                        if (next.complete(key)) {
                            d += r3.getValue().score;
                            i7 = i9 + 1;
                            i6 = i8;
                        } else {
                            d2 += r3.getValue().score;
                            i6 = i8 + 1;
                            i7 = i9;
                        }
                        i8 = i6;
                        i9 = i7;
                    }
                }
                if (i9 >= MIN_DAYS && i8 >= MIN_DAYS) {
                    double d3 = (d / i9) - (d2 / i8);
                    if (java.lang.Math.abs(d3) >= MIN_DIFF) {
                        arrayList.add(new app.personal.habits.Mind.Insight("Mood is " + fmt(java.lang.Math.abs(d3)) + (d3 > 0.0d ? " higher" : " lower") + " on " + (next.avoid ? "days you stay clear of “" + next.name + "”" : "days you do “" + next.name + "”"), d3, i9 + i8));
                    }
                }
            }
            java.util.LinkedHashSet linkedHashSet = new java.util.LinkedHashSet();
            java.util.Iterator<app.personal.habits.Mind.Mood> it3 = treeMap.values().iterator();
            while (it3.hasNext()) {
                linkedHashSet.addAll(it3.next().tags);
            }
            java.util.Iterator it4 = linkedHashSet.iterator();
            while (it4.hasNext()) {
                java.lang.String str = (java.lang.String) it4.next();
                double d4 = 0.0d;
                double d5 = 0.0d;
                int i10 = 0;
                int i11 = 0;
                java.util.Iterator<app.personal.habits.Mind.Mood> it5 = treeMap.values().iterator();
                while (true) {
                    i5 = i11;
                    if (!it5.hasNext()) {
                        break;
                    }
                    if (it5.next().tags.contains(str)) {
                        d4 += r3.score;
                        i10++;
                        i11 = i5;
                    } else {
                        d5 += r3.score;
                        i11 = i5 + 1;
                    }
                }
                if (i10 >= MIN_DAYS && i5 >= MIN_DAYS) {
                    double d6 = (d4 / i10) - (d5 / i5);
                    if (java.lang.Math.abs(d6) >= MIN_DIFF) {
                        arrayList.add(new app.personal.habits.Mind.Insight("Mood is " + fmt(java.lang.Math.abs(d6)) + (d6 > 0.0d ? " higher" : " lower") + " on “" + str + "” days", d6, i10));
                    }
                }
            }
            java.lang.String[] strArr = {"you got 30+ min outside", "you worked out or ran", "you mostly ate out", "you slept well the night before", "you spent time with your wife", "you made time to learn", "you had caffeine after 2 PM", "you stayed vegan"};
            int i12 = 0;
            while (true) {
                int i13 = i12;
                if (i13 < strArr.length) {
                    double d7 = 0.0d;
                    double d8 = 0.0d;
                    java.util.Iterator<java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Mood>> it6 = treeMap.entrySet().iterator();
                    int i14 = 0;
                    int i15 = 0;
                    while (it6.hasNext()) {
                        app.personal.habits.Mind.Day day = data.journal.get(it6.next().getKey());
                        if (day != null && day.evening) {
                            switch (i13) {
                                case 0:
                                    if (day.outside < 0) {
                                        valueOf = null;
                                        break;
                                    } else {
                                        valueOf = java.lang.Boolean.valueOf(day.outside >= 30);
                                        break;
                                    }
                                case 1:
                                    valueOf = java.lang.Boolean.valueOf(day.moves.contains("Workout") || day.moves.contains("Run"));
                                    break;
                                case 2:
                                    if (day.cooked == 0) {
                                        valueOf = null;
                                        break;
                                    } else {
                                        valueOf = java.lang.Boolean.valueOf(day.cooked == 3);
                                        break;
                                    }
                                case 3:
                                    if (day.sleep == 0) {
                                        valueOf = null;
                                        break;
                                    } else {
                                        valueOf = java.lang.Boolean.valueOf(day.sleep >= MIN_DAYS);
                                        break;
                                    }
                                case MIN_DAYS /* 4 */:
                                    valueOf = java.lang.Boolean.valueOf(!day.wife.trim().isEmpty());
                                    break;
                                case 5:
                                    valueOf = java.lang.Boolean.valueOf(!day.learning.isEmpty() || day.learnMin > 0);
                                    break;
                                case 6:
                                    if (day.caffeine < 0) {
                                        valueOf = null;
                                        break;
                                    } else {
                                        valueOf = java.lang.Boolean.valueOf(day.caffeine > 0 && day.caffeineLast >= 840);
                                        break;
                                    }
                                default:
                                    if (day.vegan == 0) {
                                        valueOf = null;
                                        break;
                                    } else {
                                        valueOf = java.lang.Boolean.valueOf(day.vegan == 1);
                                        break;
                                    }
                            }
                            if (valueOf != null) {
                                if (valueOf.booleanValue()) {
                                    d7 += r2.getValue().score;
                                    i4 = i15 + 1;
                                    i3 = i14;
                                } else {
                                    d8 += r2.getValue().score;
                                    i3 = i14 + 1;
                                    i4 = i15;
                                }
                                i14 = i3;
                                i15 = i4;
                            }
                        }
                    }
                    if (i15 >= MIN_DAYS && i14 >= MIN_DAYS) {
                        double d9 = (d7 / i15) - (d8 / i14);
                        if (java.lang.Math.abs(d9) >= MIN_DIFF) {
                            arrayList.add(new app.personal.habits.Mind.Insight("Mood is " + fmt(java.lang.Math.abs(d9)) + (d9 > 0.0d ? " higher" : " lower") + " on days " + strArr[i13], d9, i14 + i15));
                        }
                    }
                    i12 = i13 + 1;
                } else {
                    java.util.Iterator it7 = linkedHashSet.iterator();
                    while (it7.hasNext()) {
                        java.lang.String str2 = (java.lang.String) it7.next();
                        double d10 = 0.0d;
                        double d11 = 0.0d;
                        int i16 = 0;
                        int i17 = 0;
                        for (java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Mood> entry : treeMap.entrySet()) {
                            if (treeMap.get(entry.getKey().plusDays(1L)) != null) {
                                if (entry.getValue().tags.contains(str2)) {
                                    d10 += r4.score;
                                    i2 = i17 + 1;
                                    i = i16;
                                } else {
                                    d11 += r4.score;
                                    i = i16 + 1;
                                    i2 = i17;
                                }
                                i16 = i;
                                i17 = i2;
                            }
                        }
                        if (i17 >= MIN_DAYS && i16 >= MIN_DAYS) {
                            double d12 = (d10 / i17) - (d11 / i16);
                            if (java.lang.Math.abs(d12) >= 0.5d) {
                                arrayList.add(new app.personal.habits.Mind.Insight("The day after “" + str2 + "”, mood tends to be " + fmt(java.lang.Math.abs(d12)) + (d12 > 0.0d ? " higher" : " lower"), d12 * 0.9d, i17));
                            }
                        }
                    }
                    java.util.Collections.sort(arrayList, new java.util.Comparator<app.personal.habits.Mind.Insight>() { // from class: app.personal.habits.Mind.1
                        @Override // java.util.Comparator
                        public int compare(app.personal.habits.Mind.Insight insight, app.personal.habits.Mind.Insight insight2) {
                            return java.lang.Double.compare(java.lang.Math.abs(insight2.diff), java.lang.Math.abs(insight.diff));
                        }
                    });
                    return arrayList.size() > 8 ? arrayList.subList(0, 8) : arrayList;
                }
            }
        } else {
            return arrayList;
        }
    }

    static java.lang.String fmt(double d) {
        return java.lang.String.format(java.util.Locale.US, "%.1f pts", java.lang.Double.valueOf(d));
    }

    public static final class Done {
        public final java.time.LocalDate date;
        public final java.lang.String list;
        public final java.lang.String title;

        public Done(java.time.LocalDate localDate, java.lang.String str, java.lang.String str2) {
            this.date = localDate;
            this.title = str;
            this.list = str2 == null ? "" : str2;
        }
    }

    public static final class Win {
        public java.time.LocalDate date;
        public java.lang.String id;
        public java.lang.String text = "";

        public app.personal.habits.Mind.Win copy() {
            app.personal.habits.Mind.Win win = new app.personal.habits.Mind.Win();
            win.id = this.id;
            win.date = this.date;
            win.text = this.text;
            return win;
        }
    }

    public static final class Day {
        public int cooked;
        public boolean evening;
        public app.personal.habits.Mind.Entry gratitude;
        public int sleep;
        public int vegan;
        public java.lang.String breakfast = "";
        public java.lang.String lunch = "";
        public java.lang.String dinner = "";
        public java.lang.String snacks = "";
        public java.lang.String drinks = "";
        public java.lang.String favMeal = "";
        public int caffeine = -1;
        public int caffeineLast = -1;
        public int huel = -1;
        public java.lang.String veganNote = "";
        public final java.util.LinkedHashSet<java.lang.String> meds = new java.util.LinkedHashSet<>();
        public final java.util.LinkedHashSet<java.lang.String> moves = new java.util.LinkedHashSet<>();
        public java.lang.String workout = "";
        public int outside = -1;
        public final java.util.ArrayList<java.lang.String> wins = new java.util.ArrayList<>();
        public java.lang.String pleasure = "";
        public java.lang.String laughed = "";
        public java.lang.String kindTo = "";
        public java.lang.String kindBy = "";
        public final java.util.LinkedHashSet<java.lang.String> people = new java.util.LinkedHashSet<>();
        public java.lang.String goodTalk = "";
        public java.lang.String wife = "";
        public final java.util.LinkedHashSet<java.lang.String> learning = new java.util.LinkedHashSet<>();
        public int learnMin = -1;
        public java.lang.String learnNote = "";
        public java.lang.String notes = "";

        public app.personal.habits.Mind.Day copy() {
            app.personal.habits.Mind.Day day = new app.personal.habits.Mind.Day();
            day.gratitude = this.gratitude == null ? null : this.gratitude.copy();
            day.evening = this.evening;
            day.breakfast = this.breakfast;
            day.lunch = this.lunch;
            day.dinner = this.dinner;
            day.snacks = this.snacks;
            day.drinks = this.drinks;
            day.favMeal = this.favMeal;
            day.caffeine = this.caffeine;
            day.caffeineLast = this.caffeineLast;
            day.huel = this.huel;
            day.vegan = this.vegan;
            day.veganNote = this.veganNote;
            day.cooked = this.cooked;
            day.meds.addAll(this.meds);
            day.moves.addAll(this.moves);
            day.workout = this.workout;
            day.outside = this.outside;
            day.sleep = this.sleep;
            day.wins.addAll(this.wins);
            day.pleasure = this.pleasure;
            day.laughed = this.laughed;
            day.kindTo = this.kindTo;
            day.kindBy = this.kindBy;
            day.people.addAll(this.people);
            day.goodTalk = this.goodTalk;
            day.wife = this.wife;
            day.learning.addAll(this.learning);
            day.learnMin = this.learnMin;
            day.learnNote = this.learnNote;
            day.notes = this.notes;
            return day;
        }

        public boolean morningDone() {
            return this.gratitude != null && this.gratitude.filled() >= 3;
        }

        public java.util.List<java.lang.String> winList() {
            java.util.ArrayList arrayList = new java.util.ArrayList();
            java.util.Iterator<java.lang.String> it = this.wins.iterator();
            while (it.hasNext()) {
                java.lang.String next = it.next();
                if (!next.trim().isEmpty()) {
                    arrayList.add(next.trim());
                }
            }
            return arrayList;
        }

        public int eveningFilled() {
            int i = 0;
            for (java.lang.String str : new java.lang.String[]{this.breakfast, this.lunch, this.dinner, this.snacks, this.drinks, this.favMeal, this.workout, this.pleasure, this.laughed, this.kindTo, this.kindBy, this.goodTalk, this.wife, this.learnNote, this.notes}) {
                if (!str.trim().isEmpty()) {
                    i++;
                }
            }
            if (this.caffeine >= 0) {
                i++;
            }
            if (this.huel >= 0) {
                i++;
            }
            if (this.vegan > 0) {
                i++;
            }
            if (this.cooked > 0) {
                i++;
            }
            if (!this.meds.isEmpty()) {
                i++;
            }
            if (!this.moves.isEmpty()) {
                i++;
            }
            if (this.outside >= 0) {
                i++;
            }
            if (this.sleep > 0) {
                i++;
            }
            if (!winList().isEmpty()) {
                i++;
            }
            if (!this.people.isEmpty()) {
                i++;
            }
            return !this.learning.isEmpty() ? i + 1 : i;
        }

        public boolean isEmpty() {
            return (this.gratitude == null || this.gratitude.isEmpty()) && !this.evening && eveningFilled() == 0;
        }
    }

    public static int journalStreak(java.util.TreeMap<java.time.LocalDate, app.personal.habits.Mind.Day> treeMap, java.time.LocalDate localDate, app.personal.habits.Mind.DayTest dayTest) {
        if (treeMap.isEmpty()) {
            return 0;
        }
        int i = 0;
        int i2 = 0;
        for (java.time.LocalDate localDate2 = localDate; !localDate2.isBefore(treeMap.firstKey()); localDate2 = localDate2.minusDays(1L)) {
            app.personal.habits.Mind.Day day = treeMap.get(localDate2);
            if (day != null && dayTest.ok(day)) {
                i2++;
                i = 0;
            } else if (!localDate2.equals(localDate) && (i = i + 1) >= 3) {
                break;
            }
        }
        return i2;
    }

    public static final class Memory {
        public final int color;
        public final java.lang.String habitId;
        public final java.util.List<java.lang.String> lines;
        public final java.lang.String title;
        public final java.lang.String when;

        Memory(java.lang.String str, java.lang.String str2, java.util.List<java.lang.String> list, int i, java.lang.String str3) {
            this.when = str;
            this.title = str2;
            this.lines = list;
            this.color = i;
            this.habitId = str3;
        }
    }

    public static app.personal.habits.Mind.Memory onThisDay(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        app.personal.habits.Mind.Entry entry;
        int i = 0;
        java.time.LocalDate[] localDateArr = {localDate.minusYears(1L), localDate.minusMonths(6L), localDate.minusMonths(3L), localDate.minusMonths(1L), localDate.minusWeeks(1L)};
        java.lang.String[] strArr = {"A year ago today", "Six months ago", "Three months ago", "A month ago", "A week ago"};
        while (true) {
            int i2 = i;
            if (i2 >= localDateArr.length) {
                return null;
            }
            java.time.LocalDate localDate2 = localDateArr[i2];
            app.personal.habits.Mind.Day day = data.journal.get(localDate2);
            if (day != null && day.gratitude != null && !day.gratitude.isEmpty()) {
                java.util.ArrayList arrayList = new java.util.ArrayList();
                java.util.Iterator<java.lang.String> it = day.gratitude.lines.iterator();
                while (it.hasNext()) {
                    java.lang.String next = it.next();
                    if (!next.trim().isEmpty()) {
                        arrayList.add(next.trim());
                    }
                }
                return new app.personal.habits.Mind.Memory(strArr[i2], "Grateful for", arrayList, app.personal.habits.Pal.AQUA, null);
            }
            if (day != null && !day.winList().isEmpty()) {
                return new app.personal.habits.Mind.Memory(strArr[i2], "Wins", day.winList(), app.personal.habits.Pal.PERI, null);
            }
            java.util.Iterator<app.personal.habits.Habit> it2 = data.habits.iterator();
            while (it2.hasNext()) {
                app.personal.habits.Habit next2 = it2.next();
                if (next2.journal && (entry = next2.entries.get(localDate2)) != null && !entry.isEmpty()) {
                    java.util.ArrayList arrayList2 = new java.util.ArrayList();
                    java.util.Iterator<java.lang.String> it3 = entry.lines.iterator();
                    while (it3.hasNext()) {
                        java.lang.String next3 = it3.next();
                        if (!next3.trim().isEmpty()) {
                            arrayList2.add(next3.trim());
                        }
                    }
                    return new app.personal.habits.Mind.Memory(strArr[i2], next2.name, arrayList2, next2.color, next2.id);
                }
            }
            java.util.ArrayList arrayList3 = new java.util.ArrayList();
            java.util.Iterator<app.personal.habits.Mind.Win> it4 = data.wins.iterator();
            while (it4.hasNext()) {
                app.personal.habits.Mind.Win next4 = it4.next();
                if (localDate2.equals(next4.date)) {
                    arrayList3.add(next4.text);
                }
            }
            if (!arrayList3.isEmpty()) {
                return new app.personal.habits.Mind.Memory(strArr[i2], "Wins jar", arrayList3, app.personal.habits.Pal.PERI, null);
            }
            i = i2 + 1;
        }
    }
}
