package app.personal.habits;

/* loaded from: classes.dex */
public final class Md {
    static final java.lang.String DAYS = "<!-- habits-app:days -->";
    static final java.lang.String HEAD = "<!-- habits-app:header -->";
    static final int REWRITE_DAYS = 7;
    private static final java.util.regex.Pattern DAY = java.util.regex.Pattern.compile("(?m)^<!-- day:(\\d{4}-\\d{2}-\\d{2}) -->$");
    private static final java.time.format.DateTimeFormatter TITLE = java.time.format.DateTimeFormatter.ofPattern("EEEE, MMMM d, yyyy", java.util.Locale.US);

    private Md() {
    }

    static java.lang.String time(int i) {
        int i2 = (i / 60) % 24;
        int i3 = i % 60;
        return (i2 % 12 == 0 ? 12 : i2 % 12) + ":" + (i3 < 10 ? "0" : "") + i3 + (i2 < 12 ? " AM" : " PM");
    }

    private static java.lang.String clean(java.lang.String str) {
        return str.trim().replace("\r", "").replace("\n", " / ");
    }

    private static void item(java.lang.StringBuilder sb, java.lang.String str, java.lang.String str2) {
        if (str2 != null && !str2.trim().isEmpty()) {
            sb.append("- ").append(str).append(": ").append(clean(str2)).append('\n');
        }
    }

    private static java.lang.String join(java.lang.Iterable<java.lang.String> iterable) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (java.lang.String str : iterable) {
            if (str != null && !str.trim().isEmpty()) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(clean(str));
            }
        }
        return sb.toString();
    }

    public static java.lang.String day(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        java.lang.String str;
        java.lang.String str2;
        app.personal.habits.Habit.Env env = data.env();
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        app.personal.habits.Mind.Mood mood = data.moods.get(localDate);
        app.personal.habits.Mind.Day day = data.journal.get(localDate);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (data.lowDays.contains(localDate)) {
            arrayList.add("low day (only essentials)");
        }
        if (data.drill(localDate)) {
            arrayList.add("drill day");
        }
        if (data.vacation(localDate)) {
            arrayList.add("vacation");
        }
        if (mood != null) {
            java.lang.String str3 = mood.score + "/5 (" + app.personal.habits.Mind.MOOD_NAMES[mood.score - 1] + ")";
            if (!mood.tags.isEmpty()) {
                str3 = str3 + " · " + join(mood.tags);
            }
            item(sb, "Mood", str3);
            item(sb, "Mood note", mood.note);
        }
        if (!arrayList.isEmpty()) {
            item(sb, "Day", join(arrayList));
        }
        if (day != null && day.gratitude != null && !day.gratitude.isEmpty()) {
            sb.append("\n**Morning gratitude**");
            if (!day.gratitude.prompt.isEmpty()) {
                sb.append(" (prompt: ").append(clean(day.gratitude.prompt)).append(')');
            }
            sb.append('\n');
            java.util.Iterator<java.lang.String> it = day.gratitude.lines.iterator();
            while (it.hasNext()) {
                java.lang.String next = it.next();
                if (!next.trim().isEmpty()) {
                    sb.append("- ").append(clean(next)).append('\n');
                }
            }
        }
        if (day != null && (day.evening || day.eveningFilled() > 0)) {
            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
            if (day.sleep > 0) {
                item(sb2, "Sleep last night", day.sleep + "/5 (" + app.personal.habits.Mind.SLEEP_NAMES[day.sleep - 1] + ")");
            }
            item(sb2, "Breakfast", day.breakfast);
            item(sb2, "Lunch", day.lunch);
            item(sb2, "Dinner", day.dinner);
            item(sb2, "Snacks", day.snacks);
            item(sb2, "Drinks", day.drinks);
            item(sb2, "Meal enjoyed most", day.favMeal);
            if (day.cooked > 0) {
                if (day.cooked == 1) {
                    str2 = "mostly home";
                } else {
                    str2 = day.cooked == 2 ? "mix of home and out" : "mostly eating out";
                }
                item(sb2, "Food from", str2);
            }
            if (day.caffeine >= 0) {
                item(sb2, "Caffeine", day.caffeine + (day.caffeine == 1 ? " drink" : " drinks") + ((day.caffeine <= 0 || day.caffeineLast < 0) ? "" : ", last at " + time(day.caffeineLast)));
            }
            if (day.huel >= 0) {
                item(sb2, "Huel shakes", java.lang.String.valueOf(day.huel));
            }
            if (day.vegan == 1) {
                item(sb2, "Stayed vegan", "yes");
            }
            if (day.vegan == 2) {
                item(sb2, "Stayed vegan", "slipped" + (day.veganNote.isEmpty() ? "" : " (" + clean(day.veganNote) + ")"));
            }
            item(sb2, "Meds & supplements taken", join(day.meds));
            item(sb2, "Movement", join(day.moves));
            item(sb2, "Workout notes", day.workout);
            if (day.outside >= 0) {
                int i = 0;
                for (int i2 = 0; i2 < app.personal.habits.Mind.OUTSIDE_MINS.length; i2++) {
                    if (app.personal.habits.Mind.OUTSIDE_MINS[i2] == day.outside) {
                        i = i2;
                    }
                }
                item(sb2, "Time outside", app.personal.habits.Mind.OUTSIDE_LABELS[i]);
            }
            item(sb2, "Wins", join(day.winList()));
            item(sb2, "Small pleasure", day.pleasure);
            item(sb2, "Made me laugh", day.laughed);
            item(sb2, "Kindness received", day.kindBy);
            item(sb2, "Kindness given", day.kindTo);
            item(sb2, "Talked to", join(day.people));
            item(sb2, "Good interaction", day.goodTalk);
            item(sb2, "Time with wife", day.wife);
            java.lang.String join = join(day.learning);
            if (day.learnMin > 0) {
                join = join + (join.isEmpty() ? "" : " · ") + "about " + day.learnMin + " min";
            }
            item(sb2, "Learning & hobbies", join);
            item(sb2, "What I worked on", day.learnNote);
            item(sb2, "Notes", day.notes);
            if (sb2.length() > 0) {
                sb.append("\n**Evening wind-down**").append(day.evening ? "" : " (not finished)").append('\n').append((java.lang.CharSequence) sb2);
            }
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        java.util.ArrayList arrayList3 = new java.util.ArrayList();
        java.util.ArrayList arrayList4 = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Habit> it2 = data.habits.iterator();
        boolean z = false;
        while (it2.hasNext()) {
            app.personal.habits.Habit next2 = it2.next();
            if (next2.created == null || !localDate.isBefore(next2.created)) {
                if (next2.scheduled(localDate)) {
                    java.lang.String clean = clean(next2.name);
                    if (next2.excused(localDate, env)) {
                        arrayList4.add(clean);
                    } else if (next2.avoid) {
                        if (next2.slipped(localDate)) {
                            arrayList3.add(clean + " (slipped " + next2.count(localDate) + "×)");
                            z = true;
                        } else {
                            arrayList2.add(clean + " (clean)");
                        }
                    } else {
                        if (next2.journal && next2.entries.containsKey(localDate)) {
                            java.lang.String join2 = join(next2.entries.get(localDate).lines);
                            if (!join2.isEmpty()) {
                                clean = clean + ": \"" + join2 + "\"";
                            }
                        }
                        if (next2.kind == 0) {
                            str = next2.dayTarget() > 1.0d ? " (" + next2.count(localDate) + "/" + ((int) next2.dayTarget()) + ")" : "";
                        } else {
                            str = next2.value(localDate) > 0.0d ? " (" + next2.fmt(next2.value(localDate)) + ")" : "";
                        }
                        boolean z2 = next2.value(localDate) > 0.0d ? true : z;
                        if (next2.complete(localDate) && next2.value(localDate) > 0.0d) {
                            arrayList2.add(clean + str);
                        } else if (!next2.weekly()) {
                            arrayList3.add(clean + str);
                        } else if (next2.value(localDate) > 0.0d) {
                            arrayList2.add(clean + str);
                        }
                        z = z2;
                    }
                }
            }
        }
        if (!arrayList2.isEmpty() || !arrayList3.isEmpty()) {
            sb.append("\n**Habits**\n");
            item(sb, "Done", join(arrayList2));
            item(sb, "Not done", join(arrayList3));
            item(sb, "Paused", join(arrayList4));
        }
        java.util.List<java.lang.String> doneOn = data.doneOn(localDate);
        if (!doneOn.isEmpty()) {
            sb.append("\n**Checked off**\n- ").append(join(doneOn)).append('\n');
        }
        java.util.ArrayList arrayList5 = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Mind.Win> it3 = data.wins.iterator();
        while (it3.hasNext()) {
            app.personal.habits.Mind.Win next3 = it3.next();
            if (localDate.equals(next3.date)) {
                arrayList5.add(next3.text);
            }
        }
        if (!arrayList5.isEmpty()) {
            sb.append("\n**Added to the wins jar**\n- ").append(join(arrayList5)).append('\n');
        }
        if (mood == null && ((day == null || day.isEmpty()) && !z && doneOn.isEmpty() && arrayList5.isEmpty())) {
            return null;
        }
        return "<!-- day:" + localDate + " -->\n## " + localDate.format(TITLE) + "\n" + sb.toString().replaceAll("^\n+", "") + "\n";
    }

    static java.lang.String header(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        double d;
        int i;
        app.personal.habits.Habit.Env env = data.env();
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("# Habits journal\n").append(HEAD).append('\n');
        sb.append("> Written automatically by Ev's Habits app (Android). One section per day is added at the bottom and kept forever until he resets the file; the part above \"Days\" is rewritten on every export. Mood and sleep are rated 1 (worst) to 5 (best). \"Low day\" means he chose to do only the essentials; \"drill day\" is military reserve duty. Habits marked paused didn't count that day. Use this to spot patterns and suggest changes that would help.\n\n");
        sb.append("Last updated: ").append(localDate.format(TITLE)).append("\n\n");
        sb.append("## Habits right now\n");
        if (data.habits.isEmpty()) {
            sb.append("- (none)\n");
        }
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            sb.append("- ").append(clean(next.name)).append(" — ").append(next.scheduleText(data.weekStart));
            int streak = next.streak(localDate, env);
            int rate = next.rate(localDate, env);
            sb.append(" · streak ").append(streak).append(' ').append(next.unit(streak));
            if (rate >= 0) {
                sb.append(" · ").append(rate).append("% over the last ").append(next.weekly() ? "12 weeks" : "30 days");
            }
            if (next.essential) {
                sb.append(" · essential");
            }
            sb.append('\n');
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.Iterator<app.personal.habits.Todo> it2 = data.todos.iterator();
        while (it2.hasNext()) {
            app.personal.habits.Todo next2 = it2.next();
            if (next2.quest) {
                arrayList.add(clean(next2.title) + " (" + next2.doneCount + "× total)");
            }
        }
        if (!arrayList.isEmpty()) {
            sb.append("- Side quests (optional, no due date): ").append(join(arrayList)).append('\n');
        }
        sb.append("\n## Last 30 days at a glance\n");
        java.time.LocalDate minusDays = localDate.minusDays(29L);
        double average = app.personal.habits.Mind.average(data.moods, minusDays, localDate);
        int size = data.moods.subMap(minusDays, true, localDate, true).size();
        if (!java.lang.Double.isNaN(average)) {
            sb.append("- Mood average: ").append(java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(average))).append("/5 over ").append(size).append(" check-ins\n");
        }
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        double d2 = 0.0d;
        java.util.Iterator<java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Day>> it3 = data.journal.subMap(minusDays, true, localDate, true).entrySet().iterator();
        while (true) {
            d = d2;
            if (!it3.hasNext()) {
                break;
            }
            java.util.Map.Entry<java.time.LocalDate, app.personal.habits.Mind.Day> next3 = it3.next();
            if (next3.getValue().morningDone()) {
                i2++;
            }
            if (next3.getValue().evening) {
                i3++;
            }
            if (next3.getValue().sleep > 0) {
                d2 = next3.getValue().sleep + d;
                i4++;
            } else {
                d2 = d;
            }
        }
        java.util.Iterator<java.time.LocalDate> it4 = data.lowDays.iterator();
        int i5 = 0;
        while (it4.hasNext()) {
            java.time.LocalDate next4 = it4.next();
            if (!next4.isBefore(minusDays) && !next4.isAfter(localDate)) {
                i5++;
            }
            i5 = i5;
        }
        sb.append("- Morning gratitude: ").append(i2).append(" of 30 days · evening wind-down: ").append(i3).append(" of 30\n");
        if (i4 > 0) {
            sb.append("- Sleep average: ").append(java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(d / i4))).append("/5\n");
        }
        if (i5 > 0) {
            sb.append("- Low days: ").append(i5).append('\n');
        }
        int i6 = 0;
        java.util.Iterator<app.personal.habits.Mind.Done> it5 = data.log.iterator();
        while (true) {
            i = i6;
            if (!it5.hasNext()) {
                break;
            }
            app.personal.habits.Mind.Done next5 = it5.next();
            if (!next5.date.isBefore(minusDays) && !next5.date.isAfter(localDate)) {
                i++;
            }
            i6 = i;
        }
        sb.append("- Tasks and side quests checked off: ").append(i).append('\n');
        java.util.List<app.personal.habits.Mind.Insight> insights = app.personal.habits.Mind.insights(data, localDate);
        if (!insights.isEmpty()) {
            sb.append("- Patterns the app noticed (from his own check-ins, not proof):\n");
            java.util.Iterator<app.personal.habits.Mind.Insight> it6 = insights.iterator();
            while (it6.hasNext()) {
                sb.append("  - ").append(it6.next().text).append('\n');
            }
        }
        sb.append("\n## Days\n").append(DAYS).append('\n');
        return sb.toString();
    }

    static java.util.TreeMap<java.time.LocalDate, java.lang.String> parseDays(java.lang.String str) {
        java.util.TreeMap<java.time.LocalDate, java.lang.String> treeMap = new java.util.TreeMap<>();
        if (str == null) {
            return treeMap;
        }
        int indexOf = str.indexOf(DAYS);
        if (indexOf >= 0) {
            str = str.substring(indexOf + DAYS.length());
        }
        java.util.regex.Matcher matcher = DAY.matcher(str);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        while (matcher.find()) {
            arrayList.add(new int[]{matcher.start()});
            arrayList2.add(java.time.LocalDate.parse(matcher.group(1)));
        }
        for (int i = 0; i < arrayList.size(); i++) {
            treeMap.put((java.time.LocalDate) arrayList2.get(i), str.substring(((int[]) arrayList.get(i))[0], i + 1 < arrayList.size() ? ((int[]) arrayList.get(i + 1))[0] : str.length()).replaceAll("\\s+$", "") + "\n\n");
        }
        return treeMap;
    }

    public static java.lang.String build(app.personal.habits.Store.Data data, java.lang.String str, java.time.LocalDate localDate, java.time.LocalDate localDate2) {
        java.util.TreeMap<java.time.LocalDate, java.lang.String> parseDays = parseDays(str);
        if (localDate == null) {
            localDate = firstDay(data, localDate2);
        }
        while (!localDate.isAfter(localDate2)) {
            boolean z = !localDate.isBefore(localDate2.minusDays(6L));
            if (z || !parseDays.containsKey(localDate)) {
                java.lang.String day = day(data, localDate);
                if (day != null) {
                    parseDays.put(localDate, day + "\n");
                } else if (z) {
                    parseDays.remove(localDate);
                }
            }
            localDate = localDate.plusDays(1L);
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(header(data, localDate2));
        java.util.Iterator<java.lang.String> it = parseDays.values().iterator();
        while (it.hasNext()) {
            sb.append('\n').append(it.next().trim()).append('\n');
        }
        return sb.toString();
    }

    static java.time.LocalDate firstDay(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        java.time.LocalDate localDate2;
        java.time.LocalDate firstKey = (data.moods.isEmpty() || !data.moods.firstKey().isBefore(localDate)) ? localDate : data.moods.firstKey();
        if (!data.journal.isEmpty() && data.journal.firstKey().isBefore(firstKey)) {
            firstKey = data.journal.firstKey();
        }
        if (!data.log.isEmpty() && data.log.get(0).date.isBefore(firstKey)) {
            firstKey = data.log.get(0).date;
        }
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        while (true) {
            localDate2 = firstKey;
            if (!it.hasNext()) {
                break;
            }
            app.personal.habits.Habit next = it.next();
            firstKey = (next.values.isEmpty() || !next.values.firstKey().isBefore(localDate2)) ? localDate2 : next.values.firstKey();
        }
        return localDate2.isBefore(localDate.minusYears(5L)) ? localDate.minusYears(5L) : localDate2;
    }
}
