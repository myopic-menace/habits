package app.personal.habits;

/* loaded from: classes.dex */
public final class QuickAdd {
    private static final java.lang.String MONTH = "(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)";
    private static final java.lang.String ORD = "(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)";
    private static final java.lang.String ORDS = "(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*";
    private static final java.lang.String SEP = "(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)";
    private static final java.lang.String UNIT = "(days?|weeks?|months?|years?)";
    private static final java.util.regex.Pattern TAG = p("(?:^|\\s)#([\\p{L}\\p{N}_-]+)");
    private static final java.util.regex.Pattern FLAG = p("(?:^|\\s)!{1,3}(?=\\s|$)");
    private static final java.util.regex.Pattern FROM_DONE = p("\\b(?:after\\s+(?:i\\s+)?(?:finish(?:ing)?|complet(?:e|ing)|do(?:ing)?)(?:\\s+it)?|after\\s+(?:it'?s\\s+)?done|from\\s+(?:when\\s+)?(?:i\\s+)?(?:finish|complete)(?:\\s+it)?)\\b");
    private static final java.util.regex.Pattern QUARTER = p("\\b(?:quarterly|every\\s+quarter|each\\s+quarter|(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+quarter)\\b");
    private static final java.util.regex.Pattern YEAR_START = p("\\b(?:(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+year|every\\s+new\\s+year|each\\s+new\\s+year|new\\s+year'?s(?:\\s+day)?)\\b");
    private static final java.util.regex.Pattern MONTH_START = p("\\b(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+month\\b");
    private static final java.util.regex.Pattern MONTH_END = p("\\b(?:(?:at\\s+the\\s+)?end\\s+of\\s+(?:each|every|the)\\s+month|(?:on\\s+)?(?:the\\s+)?last\\s+day\\s+of\\s+(?:each|every|the)\\s+month)\\b");
    private static final java.util.regex.Pattern MD_A = p("\\b(?:monthly\\s+)?(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)\\s+(?:of\\s+)?(?:each|every|the)\\s+month\\b");
    private static final java.util.regex.Pattern MD_B = p("\\b(?:every\\s+month|each\\s+month|monthly)\\s+(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)");
    private static final java.util.regex.Pattern MD_C = p("\\b(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)\\s+(?:monthly|every\\s+month|each\\s+month)\\b");
    private static final java.util.regex.Pattern MD_D = p("\\bevery\\s+(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)");
    private static final java.util.regex.Pattern WEEKDAYS = p("\\b(?:every\\s+|on\\s+)?week\\s?days\\b|\\bevery\\s+week\\s?day\\b");
    private static final java.util.regex.Pattern WEEKENDS = p("\\b(?:every\\s+|on\\s+)?weekends\\b|\\bevery\\s+weekend\\b");
    private static final java.util.regex.Pattern EVERY_DAYS = p("\\b(?:every|each)\\s+((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?))*)\\b");
    private static final java.util.regex.Pattern PLURAL_DAYS = p("\\b(?:on\\s+)?((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)s(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)s?)*)\\b");
    private static final java.util.regex.Pattern EVERY_OTHER = p("\\bevery\\s+other\\s+(day|week|month|year)\\b");
    private static final java.util.regex.Pattern EVERY_N = p("\\bevery\\s+(\\d{1,3})\\s+(days?|weeks?|months?|years?)\\b");
    private static final java.util.regex.Pattern EVERY_1 = p("\\bevery\\s+(day|week|month|year)\\b");
    private static final java.util.regex.Pattern ADVERB = p("\\b(daily|weekly|monthly|yearly|annually|biweekly|fortnightly|bimonthly)\\b");
    private static final java.util.regex.Pattern PART_OF_DAY = p("\\b(in\\s+the|this|every)\\s+(morning|afternoon|evening)\\b");
    private static final java.util.regex.Pattern TONIGHT = p("\\btonight\\b");
    private static final java.util.regex.Pattern T_AMPM = p("(?:\\b(?:at\\s+)|@\\s*|\\b)(\\d{1,2})(?::(\\d{2}))?\\s*(a\\.?m\\.?|p\\.?m\\.?)(?=[^a-z]|$)");
    private static final java.util.regex.Pattern T_24 = p("(?:\\b(?:at\\s+)|@\\s*|\\b)(\\d{1,2}):(\\d{2})\\b");
    private static final java.util.regex.Pattern T_AT = p("(?:\\bat\\s+|@\\s*)(\\d{1,2})\\b(?!\\s*(?:st|nd|rd|th|/|(days?|weeks?|months?|years?)))");
    private static final java.util.regex.Pattern NOON = p("\\b(?:at\\s+)?(noon|midday|midnight)\\b");
    private static final java.util.regex.Pattern D_TODAY = p("\\btoday\\b");
    private static final java.util.regex.Pattern D_TOMORROW = p("\\b(?:tomorrow|tmrw|tmr)\\b");
    private static final java.util.regex.Pattern D_NEXT = p("\\bnext\\s+(week|month|year)\\b");
    private static final java.util.regex.Pattern D_IN = p("\\bin\\s+(\\d{1,3}|a|an|one|two|three|four|five|six)\\s+(days?|weeks?|months?|years?)\\b");
    private static final java.util.regex.Pattern D_MONTH_DAY = p("\\b(?:on\\s+)?(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)\\.?\\s+(\\d{1,2})(?:st|nd|rd|th)?(?:,?\\s+(\\d{4}))?\\b");
    private static final java.util.regex.Pattern D_DAY_MONTH = p("\\b(?:on\\s+)?(?:the\\s+)?(\\d{1,2})(?:st|nd|rd|th)?\\s+(?:of\\s+)?(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)\\b(?:,?\\s+(\\d{4}))?");
    private static final java.util.regex.Pattern D_NUMERIC = p("\\b(?:on\\s+)?(\\d{1,2})/(\\d{1,2})(?:/(\\d{2,4}))?\\b");
    private static final java.util.regex.Pattern D_ORDINAL = p("\\b(?:on\\s+)?the\\s+(\\d{1,2})(?:st|nd|rd|th)\\b");
    private static final java.util.regex.Pattern D_WEEKDAY = p("\\b(?:on\\s+)?(?:(next|this)\\s+)?((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?))\\b");
    private static final java.util.regex.Pattern NUM = p("\\d{1,2}|last");
    private static final java.lang.String DAY = "(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)";
    private static final java.util.regex.Pattern DAY_TOKEN = p(DAY);
    private static final java.util.regex.Pattern EDGE = java.util.regex.Pattern.compile("(?i)^(?:\\s|,|-|–|@|\\b(?:on|at|every|each|in|by|the|and|from|starting|beginning|due|for)\\b)+|(?:\\s|,|-|–|@|\\b(?:on|at|every|each|in|by|the|and|from|starting|beginning|due|for)\\b)+$");

    public static final class Result {
        public java.time.LocalDate date;
        public int dayMask;
        public boolean flagged;
        public boolean fromCompletion;
        public java.lang.String listTag;
        public long monthDays;
        public java.lang.String title = "";
        public app.personal.habits.Repeat repeat = app.personal.habits.Repeat.NONE;
        public int every = 1;
        public int time = -1;

        public java.time.LocalDate due(java.time.LocalDate localDate, int i) {
            app.personal.habits.Todo todo = toTodo();
            if (this.repeat.calendar()) {
                if (this.date != null) {
                    localDate = this.date;
                }
                return todo.firstOnOrAfter(localDate);
            }
            if (this.repeat != app.personal.habits.Repeat.NONE) {
                return this.date != null ? this.date : localDate;
            }
            if (this.date != null) {
                return this.date;
            }
            if (this.time >= 0) {
                return this.time <= i ? localDate.plusDays(1L) : localDate;
            }
            return null;
        }

        public app.personal.habits.Todo toTodo() {
            app.personal.habits.Todo todo = new app.personal.habits.Todo();
            todo.title = this.title;
            todo.repeat = this.repeat;
            todo.every = this.every;
            todo.dayMask = this.dayMask;
            todo.monthDays = this.monthDays;
            todo.fromCompletion = this.fromCompletion && this.repeat.interval();
            todo.time = this.time;
            todo.flagged = this.flagged;
            return todo;
        }

        public boolean hasSchedule() {
            return (this.repeat == app.personal.habits.Repeat.NONE && this.date == null && this.time < 0 && this.listTag == null && !this.flagged) ? false : true;
        }
    }

    private QuickAdd() {
    }

    private static java.util.regex.Pattern p(java.lang.String str) {
        return java.util.regex.Pattern.compile(str);
    }

    private static final class Scan {
        final java.lang.String low;
        final java.lang.String orig;
        final boolean[] used;

        Scan(java.lang.String str) {
            this.orig = str;
            char[] charArray = str.toCharArray();
            for (int i = 0; i < charArray.length; i++) {
                charArray[i] = java.lang.Character.toLowerCase(charArray[i]);
            }
            this.low = new java.lang.String(charArray);
            this.used = new boolean[str.length()];
        }

        java.util.regex.Matcher take(java.util.regex.Pattern pattern) {
            boolean z;
            java.util.regex.Matcher matcher = pattern.matcher(this.low);
            for (int i = 0; i <= this.low.length() && matcher.find(i); i = matcher.start() + 1) {
                int start = matcher.start();
                while (true) {
                    if (start >= matcher.end()) {
                        z = false;
                        break;
                    }
                    if (this.used[start]) {
                        z = true;
                        break;
                    }
                    start++;
                }
                if (!z && matcher.end() > matcher.start()) {
                    for (int start2 = matcher.start(); start2 < matcher.end(); start2++) {
                        this.used[start2] = true;
                    }
                    return matcher;
                }
            }
            return null;
        }

        java.lang.String rest() {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            for (int i = 0; i < this.orig.length(); i++) {
                sb.append(this.used[i] ? ' ' : this.orig.charAt(i));
            }
            return sb.toString();
        }
    }

    private static java.time.DayOfWeek day(java.lang.String str) {
        java.lang.String lowerCase = str.toLowerCase(java.util.Locale.ROOT);
        return lowerCase.startsWith("mon") ? java.time.DayOfWeek.MONDAY : lowerCase.startsWith("tue") ? java.time.DayOfWeek.TUESDAY : lowerCase.startsWith("wed") ? java.time.DayOfWeek.WEDNESDAY : lowerCase.startsWith("thu") ? java.time.DayOfWeek.THURSDAY : lowerCase.startsWith("fri") ? java.time.DayOfWeek.FRIDAY : lowerCase.startsWith("sat") ? java.time.DayOfWeek.SATURDAY : java.time.DayOfWeek.SUNDAY;
    }

    private static int dayMask(java.lang.String str) {
        int i = 0;
        java.util.regex.Matcher matcher = DAY_TOKEN.matcher(str);
        while (matcher.find()) {
            i |= app.personal.habits.Habit.bit(day(matcher.group()));
        }
        return i;
    }

    private static long monthDays(java.lang.String str) {
        long j = 0;
        java.util.regex.Matcher matcher = NUM.matcher(str);
        while (matcher.find()) {
            java.lang.String group = matcher.group();
            if (group.equals("last")) {
                j |= 1;
            } else {
                int parseInt = java.lang.Integer.parseInt(group);
                if (parseInt >= 1 && parseInt <= 31) {
                    j |= 1 << parseInt;
                }
            }
        }
        return j;
    }

    private static int month(java.lang.String str) {
        java.lang.String[] strArr = {"jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"};
        for (int i = 0; i < 12; i++) {
            if (str.startsWith(strArr[i])) {
                return i + 1;
            }
        }
        return 1;
    }

    private static int small(java.lang.String str) {
        switch (str) {
            case "a":
            case "an":
            case "one":
                return 1;
            case "two":
                return 2;
            case "three":
                return 3;
            case "four":
                return 4;
            case "five":
                return 5;
            case "six":
                return 6;
            default:
                return java.lang.Integer.parseInt(str);
        }
    }

    private static java.time.LocalDate dateOf(int i, int i2, int i3, boolean z, java.time.LocalDate localDate) {
        try {
            java.time.LocalDate of = java.time.LocalDate.of(i, i2, java.lang.Math.min(i3, java.time.LocalDate.of(i, i2, 1).lengthOfMonth()));
            return (z || !of.isBefore(localDate)) ? of : of.plusYears(1L);
        } catch (java.lang.Exception e) {
            return null;
        }
    }

    private static void setInterval(app.personal.habits.QuickAdd.Result result, java.lang.String str, int i) {
        result.every = java.lang.Math.max(1, i);
        if (!str.startsWith("day")) {
            if (!str.startsWith("week")) {
                if (!str.startsWith("month")) {
                    result.repeat = app.personal.habits.Repeat.YEARS;
                    return;
                } else {
                    result.repeat = app.personal.habits.Repeat.MONTHS;
                    return;
                }
            }
            result.repeat = app.personal.habits.Repeat.WEEKS;
            return;
        }
        result.repeat = app.personal.habits.Repeat.DAYS;
    }

    public static app.personal.habits.QuickAdd.Result parse(java.lang.String str, java.time.LocalDate localDate) {
        int i;
        java.time.LocalDate plusMonths;
        int i2 = 0;
        app.personal.habits.QuickAdd.Result result = new app.personal.habits.QuickAdd.Result();
        if (str == null) {
            return result;
        }
        app.personal.habits.QuickAdd.Scan scan = new app.personal.habits.QuickAdd.Scan(str);
        java.util.regex.Matcher take = scan.take(TAG);
        if (take != null) {
            result.listTag = take.group(1);
        }
        if (scan.take(FLAG) != null) {
            result.flagged = true;
        }
        if (scan.take(FROM_DONE) != null) {
            result.fromCompletion = true;
        }
        if (scan.take(QUARTER) != null) {
            result.repeat = app.personal.habits.Repeat.QUARTER;
        } else if (scan.take(YEAR_START) != null) {
            result.repeat = app.personal.habits.Repeat.YEAR;
        } else if (scan.take(MONTH_START) != null) {
            result.repeat = app.personal.habits.Repeat.MONTH_DAYS;
            result.monthDays = 2L;
        } else if (scan.take(MONTH_END) != null) {
            result.repeat = app.personal.habits.Repeat.MONTH_DAYS;
            result.monthDays = 1L;
        } else {
            java.util.regex.Matcher take2 = scan.take(MD_A);
            if (take2 != null || (take2 = scan.take(MD_B)) != null || (take2 = scan.take(MD_C)) != null || (take2 = scan.take(MD_D)) != null) {
                result.repeat = app.personal.habits.Repeat.MONTH_DAYS;
                result.monthDays = monthDays(take2.group(1));
            } else if (scan.take(WEEKDAYS) != null) {
                result.repeat = app.personal.habits.Repeat.WEEKDAYS;
                result.dayMask = 31;
            } else if (scan.take(WEEKENDS) != null) {
                result.repeat = app.personal.habits.Repeat.WEEKDAYS;
                result.dayMask = 96;
            } else {
                java.util.regex.Matcher take3 = scan.take(EVERY_DAYS);
                if (take3 != null || (take3 = scan.take(PLURAL_DAYS)) != null) {
                    result.repeat = app.personal.habits.Repeat.WEEKDAYS;
                    result.dayMask = dayMask(take3.group(1));
                } else {
                    java.util.regex.Matcher take4 = scan.take(EVERY_OTHER);
                    if (take4 != null) {
                        setInterval(result, take4.group(1), 2);
                    } else {
                        java.util.regex.Matcher take5 = scan.take(EVERY_N);
                        if (take5 != null) {
                            setInterval(result, take5.group(2), java.lang.Integer.parseInt(take5.group(1)));
                        } else {
                            java.util.regex.Matcher take6 = scan.take(EVERY_1);
                            if (take6 != null) {
                                setInterval(result, take6.group(1), 1);
                            } else {
                                java.util.regex.Matcher take7 = scan.take(ADVERB);
                                if (take7 != null) {
                                    java.lang.String group = take7.group(1);
                                    if (group.equals("daily")) {
                                        setInterval(result, "day", 1);
                                    } else if (group.equals("weekly")) {
                                        setInterval(result, "week", 1);
                                    } else if (group.equals("biweekly") || group.equals("fortnightly")) {
                                        setInterval(result, "week", 2);
                                    } else if (group.equals("monthly")) {
                                        setInterval(result, "month", 1);
                                    } else if (group.equals("bimonthly")) {
                                        setInterval(result, "month", 2);
                                    } else {
                                        setInterval(result, "year", 1);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        java.util.regex.Matcher take8 = scan.take(T_AMPM);
        if (take8 != null) {
            int parseInt = java.lang.Integer.parseInt(take8.group(1)) % 12;
            int parseInt2 = take8.group(2) == null ? 0 : java.lang.Integer.parseInt(take8.group(2));
            if (take8.group(3).startsWith("p")) {
                parseInt += 12;
            }
            if (parseInt < 24 && parseInt2 < 60) {
                result.time = parseInt2 + (parseInt * 60);
            }
        } else {
            java.util.regex.Matcher take9 = scan.take(T_24);
            if (take9 != null) {
                int parseInt3 = java.lang.Integer.parseInt(take9.group(1));
                int parseInt4 = java.lang.Integer.parseInt(take9.group(2));
                if (parseInt3 < 24 && parseInt4 < 60) {
                    result.time = parseInt4 + (parseInt3 * 60);
                }
            } else {
                java.util.regex.Matcher take10 = scan.take(NOON);
                if (take10 != null) {
                    result.time = take10.group(1).equals("midnight") ? 0 : 720;
                } else {
                    java.util.regex.Matcher take11 = scan.take(PART_OF_DAY);
                    if (take11 != null) {
                        java.lang.String group2 = take11.group(2);
                        if (group2.equals("morning")) {
                            i = 540;
                        } else {
                            i = group2.equals("afternoon") ? 840 : 1140;
                        }
                        result.time = i;
                        if (take11.group(1).equals("every") && result.repeat == app.personal.habits.Repeat.NONE) {
                            setInterval(result, "day", 1);
                        }
                        if (take11.group(1).equals("this") && result.date == null) {
                            result.date = localDate;
                        }
                    } else if (scan.take(TONIGHT) != null) {
                        result.time = 1200;
                        result.date = localDate;
                    } else {
                        java.util.regex.Matcher take12 = scan.take(T_AT);
                        if (take12 != null) {
                            int parseInt5 = java.lang.Integer.parseInt(take12.group(1));
                            if (parseInt5 >= 1 && parseInt5 <= 6) {
                                parseInt5 += 12;
                            }
                            if (parseInt5 < 24) {
                                result.time = parseInt5 * 60;
                            }
                        }
                    }
                }
            }
        }
        if (scan.take(D_TODAY) != null) {
            result.date = localDate;
        } else if (scan.take(D_TOMORROW) != null) {
            result.date = localDate.plusDays(1L);
        } else {
            java.util.regex.Matcher take13 = scan.take(D_NEXT);
            if (take13 != null) {
                java.lang.String group3 = take13.group(1);
                result.date = group3.equals("week") ? localDate.plusWeeks(1L) : group3.equals("month") ? localDate.plusMonths(1L) : localDate.plusYears(1L);
            } else {
                java.util.regex.Matcher take14 = scan.take(D_IN);
                if (take14 != null) {
                    int small = small(take14.group(1));
                    java.lang.String group4 = take14.group(2);
                    if (group4.startsWith("day")) {
                        plusMonths = localDate.plusDays(small);
                    } else if (group4.startsWith("week")) {
                        plusMonths = localDate.plusWeeks(small);
                    } else {
                        plusMonths = group4.startsWith("month") ? localDate.plusMonths(small) : localDate.plusYears(small);
                    }
                    result.date = plusMonths;
                } else {
                    java.util.regex.Matcher take15 = scan.take(D_MONTH_DAY);
                    if (take15 != null) {
                        boolean z = take15.group(3) != null;
                        result.date = dateOf(z ? java.lang.Integer.parseInt(take15.group(3)) : localDate.getYear(), month(take15.group(1)), java.lang.Integer.parseInt(take15.group(2)), z, localDate);
                    } else {
                        java.util.regex.Matcher take16 = scan.take(D_DAY_MONTH);
                        if (take16 != null) {
                            boolean z2 = take16.group(3) != null;
                            result.date = dateOf(z2 ? java.lang.Integer.parseInt(take16.group(3)) : localDate.getYear(), month(take16.group(2)), java.lang.Integer.parseInt(take16.group(1)), z2, localDate);
                        } else {
                            java.util.regex.Matcher take17 = scan.take(D_NUMERIC);
                            if (take17 != null) {
                                int parseInt6 = java.lang.Integer.parseInt(take17.group(1));
                                int parseInt7 = java.lang.Integer.parseInt(take17.group(2));
                                if (parseInt6 >= 1 && parseInt6 <= 12 && parseInt7 >= 1 && parseInt7 <= 31) {
                                    boolean z3 = take17.group(3) != null;
                                    int parseInt8 = z3 ? java.lang.Integer.parseInt(take17.group(3)) : localDate.getYear();
                                    if (parseInt8 < 100) {
                                        parseInt8 += 2000;
                                    }
                                    result.date = dateOf(parseInt8, parseInt6, parseInt7, z3, localDate);
                                }
                            } else {
                                java.util.regex.Matcher take18 = scan.take(D_ORDINAL);
                                if (take18 != null) {
                                    int parseInt9 = java.lang.Integer.parseInt(take18.group(1));
                                    if (parseInt9 >= 1 && parseInt9 <= 31) {
                                        while (i2 < 62 && localDate.getDayOfMonth() != java.lang.Math.min(parseInt9, localDate.lengthOfMonth())) {
                                            i2++;
                                            localDate = localDate.plusDays(1L);
                                        }
                                        result.date = localDate;
                                    }
                                } else {
                                    java.util.regex.Matcher take19 = scan.take(D_WEEKDAY);
                                    if (take19 != null) {
                                        java.time.DayOfWeek day = day(take19.group(2));
                                        boolean equals = "next".equals(take19.group(1));
                                        java.time.LocalDate with = localDate.with(java.time.temporal.TemporalAdjusters.next(day));
                                        if ("this".equals(take19.group(1)) && localDate.getDayOfWeek() == day) {
                                            with = localDate;
                                        }
                                        if (!equals || !with.isBefore(localDate.plusDays(7L)) || localDate.getDayOfWeek().getValue() >= day.getValue()) {
                                        }
                                        result.date = with;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        result.title = cleanTitle(scan.rest(), str);
        return result;
    }

    static java.lang.String cleanTitle(java.lang.String str, java.lang.String str2) {
        java.lang.String trim;
        java.lang.String trim2 = str.replaceAll("\\s+", " ").trim();
        while (true) {
            trim = EDGE.matcher(trim2).replaceAll("").trim();
            if (trim.equals(trim2)) {
                break;
            }
            trim2 = trim;
        }
        java.lang.String replaceAll = trim.replaceAll("\\s+([,.!?])", "$1");
        if (replaceAll.isEmpty()) {
            replaceAll = str2.trim();
        }
        return !replaceAll.isEmpty() ? replaceAll.substring(0, 1).toUpperCase(java.util.Locale.getDefault()) + replaceAll.substring(1) : replaceAll;
    }
}
