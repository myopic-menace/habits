package app.personal.habits;

/* loaded from: classes.dex */
public final class Review {
    private Review() {
    }

    public static final class Line {
        public final java.lang.String icon;
        public final java.lang.String label;
        public final java.lang.String value;

        Line(java.lang.String str, java.lang.String str2, java.lang.String str3) {
            this.icon = str;
            this.label = str2;
            this.value = str3;
        }

        public java.lang.String toString() {
            return this.label + ": " + this.value;
        }
    }

    public static boolean reviewTime(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        return localDate.getDayOfWeek() == data.weekStart.minus(1L) || localDate.getDayOfWeek() == data.weekStart;
    }

    private static java.lang.String f1(double d) {
        return java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(d));
    }

    public static java.util.List<app.personal.habits.Review.Line> week(app.personal.habits.Store.Data data, java.time.LocalDate localDate) {
        int i;
        int i2;
        java.lang.String str;
        int intValue;
        int i3;
        double d;
        java.time.LocalDate minusDays = localDate.minusDays(6L);
        java.time.LocalDate minusDays2 = minusDays.minusDays(7L);
        java.time.LocalDate minusDays3 = minusDays.minusDays(1L);
        app.personal.habits.Habit.Env env = data.env();
        java.util.ArrayList arrayList = new java.util.ArrayList();
        double average = app.personal.habits.Mind.average(data.moods, minusDays, localDate);
        double average2 = app.personal.habits.Mind.average(data.moods, minusDays2, minusDays3);
        if (!java.lang.Double.isNaN(average)) {
            java.lang.String str2 = f1(average) + " / 5";
            if (!java.lang.Double.isNaN(average2)) {
                double d2 = average - average2;
                str2 = str2 + (java.lang.Math.abs(d2) < 0.15d ? " · about the same as last week" : d2 > 0.0d ? " · up " + f1(d2) + " from last week" : " · down " + f1(-d2) + " from last week");
            }
            arrayList.add(new app.personal.habits.Review.Line(diff(average, average2), "Mood", str2));
        }
        int i4 = 0;
        java.lang.String str3 = null;
        double d3 = 2.0d;
        java.util.Iterator<app.personal.habits.Habit> it = data.habits.iterator();
        double d4 = -1.0d;
        java.lang.String str4 = null;
        int i5 = 0;
        while (it.hasNext()) {
            app.personal.habits.Habit next = it.next();
            int i6 = 0;
            int i7 = 0;
            for (java.time.LocalDate localDate2 = minusDays; !localDate2.isAfter(localDate); localDate2 = localDate2.plusDays(1L)) {
                if ((next.created == null || !localDate2.isBefore(next.created)) && next.scheduled(localDate2) && !next.excused(localDate2, env) && !next.weekly()) {
                    i7++;
                    if (next.complete(localDate2)) {
                        i6++;
                    }
                }
            }
            if (next.weekly()) {
                i7 = 1;
                i3 = next.weekProgress(localDate, env) >= 0.9999d ? 1 : 0;
            } else {
                i3 = i6;
            }
            if (i7 != 0) {
                i5 += i3;
                int i8 = i4 + i7;
                double d5 = i3 / i7;
                if (d5 > d4) {
                    str4 = next.name;
                    d4 = d5;
                }
                if (d5 < d3) {
                    java.lang.String str5 = next.name;
                    d = d5;
                    str3 = str5;
                } else {
                    d = d3;
                }
                d3 = d;
                i4 = i8;
            }
        }
        if (i4 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("flame", "Habits kept", java.lang.Math.round((100.0d * i5) / i4) + "% of the time"));
            if (str4 != null && str3 != null && !str4.equals(str3) && d4 > d3) {
                arrayList.add(new app.personal.habits.Review.Line("target", "Strongest · needs love", str4 + " · " + str3));
            }
        }
        int i9 = 0;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        double d6 = 0.0d;
        java.util.HashMap hashMap = new java.util.HashMap();
        java.util.HashMap hashMap2 = new java.util.HashMap();
        int i13 = 0;
        for (java.time.LocalDate localDate3 = minusDays; !localDate3.isAfter(localDate); localDate3 = localDate3.plusDays(1L)) {
            app.personal.habits.Mind.Day day = data.journal.get(localDate3);
            if (day != null) {
                if (day.morningDone()) {
                    i9++;
                }
                if (day.evening) {
                    i10++;
                }
                if (day.sleep > 0) {
                    d6 += day.sleep;
                    i11++;
                }
                if (day.outside > 0) {
                    i12 += day.outside;
                }
                i13 += day.winList().size();
                java.lang.String[] strArr = {day.breakfast, day.lunch, day.dinner, day.snacks};
                int length = strArr.length;
                int i14 = 0;
                while (true) {
                    int i15 = i14;
                    if (i15 < length) {
                        java.lang.String[] split = strArr[i15].split(",");
                        int length2 = split.length;
                        int i16 = 0;
                        while (true) {
                            int i17 = i16;
                            if (i17 < length2) {
                                java.lang.String str6 = split[i17];
                                java.lang.String lowerCase = str6.trim().toLowerCase(java.util.Locale.ROOT);
                                if (!lowerCase.isEmpty() && lowerCase.length() <= 40) {
                                    hashMap.put(lowerCase, java.lang.Integer.valueOf(hashMap.containsKey(lowerCase) ? ((java.lang.Integer) hashMap.get(lowerCase)).intValue() + 1 : 1));
                                    hashMap2.put(lowerCase, str6.trim());
                                }
                                i16 = i17 + 1;
                            }
                        }
                        i14 = i15 + 1;
                    }
                }
            }
        }
        java.util.Iterator<app.personal.habits.Mind.Win> it2 = data.wins.iterator();
        while (it2.hasNext()) {
            app.personal.habits.Mind.Win next2 = it2.next();
            if (!next2.date.isBefore(minusDays) && !next2.date.isAfter(localDate)) {
                i13++;
            }
        }
        if (i9 + i10 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("notebook", "Journal", "gratitude " + i9 + " of 7 · wind-down " + i10 + " of 7"));
        }
        if (i11 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("moon", "Sleep", f1(d6 / i11) + " / 5"));
        }
        if (i12 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("sun", "Outside", "about " + app.personal.habits.Habit.minutes(i12)));
        }
        if (i13 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("sparkles", "Wins written down", java.lang.String.valueOf(i13)));
        }
        int i18 = 0;
        java.util.Iterator<app.personal.habits.Mind.Done> it3 = data.log.iterator();
        while (true) {
            i = i18;
            if (!it3.hasNext()) {
                break;
            }
            app.personal.habits.Mind.Done next3 = it3.next();
            if (!next3.date.isBefore(minusDays) && !next3.date.isAfter(localDate)) {
                i++;
            }
            i18 = i;
        }
        if (i > 0) {
            arrayList.add(new app.personal.habits.Review.Line("checklist", "Checked off", i + (i == 1 ? " task" : " tasks")));
        }
        java.lang.String str7 = null;
        int i19 = 1;
        for (java.util.Map.Entry entry : hashMap.entrySet()) {
            if (((java.lang.Integer) entry.getValue()).intValue() > i19 || (((java.lang.Integer) entry.getValue()).intValue() == i19 && str7 != null && ((java.lang.String) entry.getKey()).compareTo(str7) < 0 && ((java.lang.Integer) entry.getValue()).intValue() > 1)) {
                str = (java.lang.String) entry.getKey();
                intValue = ((java.lang.Integer) entry.getValue()).intValue();
            } else {
                intValue = i19;
                str = str7;
            }
            i19 = intValue;
            str7 = str;
        }
        if (str7 != null) {
            arrayList.add(new app.personal.habits.Review.Line("tools-kitchen-2", "Ate most", ((java.lang.String) hashMap2.get(str7)) + " (" + i19 + "×)"));
        }
        int i20 = 0;
        java.util.Iterator<java.time.LocalDate> it4 = data.lowDays.iterator();
        while (true) {
            i2 = i20;
            if (!it4.hasNext()) {
                break;
            }
            java.time.LocalDate next4 = it4.next();
            if (!next4.isBefore(minusDays) && !next4.isAfter(localDate)) {
                i2++;
            }
            i20 = i2;
        }
        if (i2 > 0) {
            arrayList.add(new app.personal.habits.Review.Line("battery-2", "Low days", java.lang.String.valueOf(i2)));
        }
        return arrayList;
    }

    private static java.lang.String diff(double d, double d2) {
        return (java.lang.Double.isNaN(d2) || java.lang.Math.abs(d - d2) < 0.15d) ? "mood-smile" : d > d2 ? "trending-up" : "trending-down";
    }
}
