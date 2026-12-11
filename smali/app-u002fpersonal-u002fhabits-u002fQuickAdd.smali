.class public final Lapp/personal/habits/QuickAdd;
.super Ljava/lang/Object;
.source "QuickAdd.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lapp/personal/habits/QuickAdd$Result;,
    Lapp/personal/habits/QuickAdd$Scan;
  }
.end annotation

.field private final static ADVERB:Ljava/util/regex/Pattern;

.field private final static DAY:Ljava/lang/String; = "(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)"

.field private final static DAY_TOKEN:Ljava/util/regex/Pattern;

.field private final static D_DAY_MONTH:Ljava/util/regex/Pattern;

.field private final static D_IN:Ljava/util/regex/Pattern;

.field private final static D_MONTH_DAY:Ljava/util/regex/Pattern;

.field private final static D_NEXT:Ljava/util/regex/Pattern;

.field private final static D_NUMERIC:Ljava/util/regex/Pattern;

.field private final static D_ORDINAL:Ljava/util/regex/Pattern;

.field private final static D_TODAY:Ljava/util/regex/Pattern;

.field private final static D_TOMORROW:Ljava/util/regex/Pattern;

.field private final static D_WEEKDAY:Ljava/util/regex/Pattern;

.field private final static EDGE:Ljava/util/regex/Pattern;

.field private final static EVERY_1:Ljava/util/regex/Pattern;

.field private final static EVERY_DAYS:Ljava/util/regex/Pattern;

.field private final static EVERY_N:Ljava/util/regex/Pattern;

.field private final static EVERY_OTHER:Ljava/util/regex/Pattern;

.field private final static FLAG:Ljava/util/regex/Pattern;

.field private final static FROM_DONE:Ljava/util/regex/Pattern;

.field private final static MD_A:Ljava/util/regex/Pattern;

.field private final static MD_B:Ljava/util/regex/Pattern;

.field private final static MD_C:Ljava/util/regex/Pattern;

.field private final static MD_D:Ljava/util/regex/Pattern;

.field private final static MONTH:Ljava/lang/String; = "(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)"

.field private final static MONTH_END:Ljava/util/regex/Pattern;

.field private final static MONTH_START:Ljava/util/regex/Pattern;

.field private final static NOON:Ljava/util/regex/Pattern;

.field private final static NUM:Ljava/util/regex/Pattern;

.field private final static ORD:Ljava/lang/String; = "(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)"

.field private final static ORDS:Ljava/lang/String; = "(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*"

.field private final static PART_OF_DAY:Ljava/util/regex/Pattern;

.field private final static PLURAL_DAYS:Ljava/util/regex/Pattern;

.field private final static QUARTER:Ljava/util/regex/Pattern;

.field private final static SEP:Ljava/lang/String; = "(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)"

.field private final static TAG:Ljava/util/regex/Pattern;

.field private final static TONIGHT:Ljava/util/regex/Pattern;

.field private final static T_24:Ljava/util/regex/Pattern;

.field private final static T_AMPM:Ljava/util/regex/Pattern;

.field private final static T_AT:Ljava/util/regex/Pattern;

.field private final static UNIT:Ljava/lang/String; = "(days?|weeks?|months?|years?)"

.field private final static WEEKDAYS:Ljava/util/regex/Pattern;

.field private final static WEEKENDS:Ljava/util/regex/Pattern;

.field private final static YEAR_START:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 74
    const-string v0, "(?:^|\\s)#([\\p{L}\\p{N}_-]+)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->TAG:Ljava/util/regex/Pattern;
  .line 75
    const-string v0, "(?:^|\\s)!{1,3}(?=\\s|$)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->FLAG:Ljava/util/regex/Pattern;
  .line 76
    const-string v0, "\\b(?:after\\s+(?:i\\s+)?(?:finish(?:ing)?|complet(?:e|ing)|do(?:ing)?)(?:\\s+it)?|after\\s+(?:it'?s\\s+)?done|from\\s+(?:when\\s+)?(?:i\\s+)?(?:finish|complete)(?:\\s+it)?)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->FROM_DONE:Ljava/util/regex/Pattern;
  .line 77
    const-string v0, "\\b(?:quarterly|every\\s+quarter|each\\s+quarter|(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+quarter)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->QUARTER:Ljava/util/regex/Pattern;
  .line 78
    const-string v0, "\\b(?:(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+year|every\\s+new\\s+year|each\\s+new\\s+year|new\\s+year'?s(?:\\s+day)?)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->YEAR_START:Ljava/util/regex/Pattern;
  .line 79
    const-string v0, "\\b(?:at\\s+the\\s+)?(?:start|beginning)\\s+of\\s+(?:each|every|the)\\s+month\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MONTH_START:Ljava/util/regex/Pattern;
  .line 80
    const-string v0, "\\b(?:(?:at\\s+the\\s+)?end\\s+of\\s+(?:each|every|the)\\s+month|(?:on\\s+)?(?:the\\s+)?last\\s+day\\s+of\\s+(?:each|every|the)\\s+month)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MONTH_END:Ljava/util/regex/Pattern;
  .line 81
    const-string v0, "\\b(?:monthly\\s+)?(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)\\s+(?:of\\s+)?(?:each|every|the)\\s+month\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MD_A:Ljava/util/regex/Pattern;
  .line 82
    const-string v0, "\\b(?:every\\s+month|each\\s+month|monthly)\\s+(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MD_B:Ljava/util/regex/Pattern;
  .line 83
    const-string v0, "\\b(?:on\\s+)?(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)\\s+(?:monthly|every\\s+month|each\\s+month)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MD_C:Ljava/util/regex/Pattern;
  .line 84
    const-string v0, "\\bevery\\s+(?:the\\s+)?((?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:the\\s+)?(?:\\d{1,2}(?:st|nd|rd|th)|last(?:\\s+day)?))*)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->MD_D:Ljava/util/regex/Pattern;
  .line 85
    const-string v0, "\\b(?:every\\s+|on\\s+)?week\\s?days\\b|\\bevery\\s+week\\s?day\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->WEEKDAYS:Ljava/util/regex/Pattern;
  .line 86
    const-string v0, "\\b(?:every\\s+|on\\s+)?weekends\\b|\\bevery\\s+weekend\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->WEEKENDS:Ljava/util/regex/Pattern;
  .line 87
    const-string v0, "\\b(?:every|each)\\s+((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?))*)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->EVERY_DAYS:Ljava/util/regex/Pattern;
  .line 88
    const-string v0, "\\b(?:on\\s+)?((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)s(?:(?:\\s*,\\s*(?:and\\s+)?|\\s+and\\s+|\\s*&\\s*|\\s*/\\s*)(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)s?)*)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->PLURAL_DAYS:Ljava/util/regex/Pattern;
  .line 89
    const-string v0, "\\bevery\\s+other\\s+(day|week|month|year)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->EVERY_OTHER:Ljava/util/regex/Pattern;
  .line 90
    const-string v0, "\\bevery\\s+(\\d{1,3})\\s+(days?|weeks?|months?|years?)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->EVERY_N:Ljava/util/regex/Pattern;
  .line 91
    const-string v0, "\\bevery\\s+(day|week|month|year)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->EVERY_1:Ljava/util/regex/Pattern;
  .line 92
    const-string v0, "\\b(daily|weekly|monthly|yearly|annually|biweekly|fortnightly|bimonthly)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->ADVERB:Ljava/util/regex/Pattern;
  .line 93
    const-string v0, "\\b(in\\s+the|this|every)\\s+(morning|afternoon|evening)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->PART_OF_DAY:Ljava/util/regex/Pattern;
  .line 94
    const-string v0, "\\btonight\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->TONIGHT:Ljava/util/regex/Pattern;
  .line 95
    const-string v0, "(?:\\b(?:at\\s+)|@\\s*|\\b)(\\d{1,2})(?::(\\d{2}))?\\s*(a\\.?m\\.?|p\\.?m\\.?)(?=[^a-z]|$)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->T_AMPM:Ljava/util/regex/Pattern;
  .line 96
    const-string v0, "(?:\\b(?:at\\s+)|@\\s*|\\b)(\\d{1,2}):(\\d{2})\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->T_24:Ljava/util/regex/Pattern;
  .line 97
    const-string v0, "(?:\\bat\\s+|@\\s*)(\\d{1,2})\\b(?!\\s*(?:st|nd|rd|th|/|(days?|weeks?|months?|years?)))"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->T_AT:Ljava/util/regex/Pattern;
  .line 98
    const-string v0, "\\b(?:at\\s+)?(noon|midday|midnight)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->NOON:Ljava/util/regex/Pattern;
  .line 99
    const-string v0, "\\btoday\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_TODAY:Ljava/util/regex/Pattern;
  .line 100
    const-string v0, "\\b(?:tomorrow|tmrw|tmr)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_TOMORROW:Ljava/util/regex/Pattern;
  .line 101
    const-string v0, "\\bnext\\s+(week|month|year)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_NEXT:Ljava/util/regex/Pattern;
  .line 102
    const-string v0, "\\bin\\s+(\\d{1,3}|a|an|one|two|three|four|five|six)\\s+(days?|weeks?|months?|years?)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_IN:Ljava/util/regex/Pattern;
  .line 103
    const-string v0, "\\b(?:on\\s+)?(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)\\.?\\s+(\\d{1,2})(?:st|nd|rd|th)?(?:,?\\s+(\\d{4}))?\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_MONTH_DAY:Ljava/util/regex/Pattern;
  .line 104
    const-string v0, "\\b(?:on\\s+)?(?:the\\s+)?(\\d{1,2})(?:st|nd|rd|th)?\\s+(?:of\\s+)?(jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?)\\b(?:,?\\s+(\\d{4}))?"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_DAY_MONTH:Ljava/util/regex/Pattern;
  .line 105
    const-string v0, "\\b(?:on\\s+)?(\\d{1,2})/(\\d{1,2})(?:/(\\d{2,4}))?\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_NUMERIC:Ljava/util/regex/Pattern;
  .line 106
    const-string v0, "\\b(?:on\\s+)?the\\s+(\\d{1,2})(?:st|nd|rd|th)\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_ORDINAL:Ljava/util/regex/Pattern;
  .line 107
    const-string v0, "\\b(?:on\\s+)?(?:(next|this)\\s+)?((?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?))\\b"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->D_WEEKDAY:Ljava/util/regex/Pattern;
  .line 108
    const-string v0, "\\d{1,2}|last"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->NUM:Ljava/util/regex/Pattern;
  .line 109
    const-string v0, "(?:mon(?:day)?|tue(?:s(?:day)?)?|wed(?:s|nesday)?|thu(?:r(?:s(?:day)?)?)?|fri(?:day)?|sat(?:urday)?|sun(?:day)?)"
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->p(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->DAY_TOKEN:Ljava/util/regex/Pattern;
  .line 324
    const-string v0, "(?i)^(?:\\s|,|-|\u2013|@|\\b(?:on|at|every|each|in|by|the|and|from|starting|beginning|due|for)\\b)+|(?:\\s|,|-|\u2013|@|\\b(?:on|at|every|each|in|by|the|and|from|starting|beginning|due|for)\\b)+$"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lapp/personal/habits/QuickAdd;->EDGE:Ljava/util/regex/Pattern;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static cleanTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .prologue
    const/4 v4, 1
  .line 328
    const-string v0, "\\s+"
    const-string v1, " "
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 332
    sget-object v1, Lapp/personal/habits/QuickAdd;->EDGE:Ljava/util/regex/Pattern;
    invoke-virtual { v1, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
    const-string v2, ""
    invoke-virtual { v1, v2 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  .line 333
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 334
    const-string v0, "\\s+([,.!?])"
    const-string v2, "$1"
    invoke-virtual { v1, v0, v2 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 335
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 336
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
    invoke-virtual { v0, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v0, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 337
    return-object v0
  :L3
    move-object v0, v1
    goto :L0
.end method

.method private static dateOf(IIIZLjava/time/LocalDate;)Ljava/time/LocalDate;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .registers 9
  .prologue
  .line 198
    const/4 v0, 1
  :L0
    invoke-static { p0, p1, v0 }, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/time/LocalDate;->lengthOfMonth()I
    move-result v0
    invoke-static { p2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { p0, p1, v0 }, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;
    move-result-object v0
  .line 199
    if-nez p3, :L2
    invoke-virtual { v0, p4 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v1
    if-eqz v1, :L2
    const-wide/16 v2, 1
    invoke-virtual { v0, v2, v3 }, Ljava/time/LocalDate;->plusYears(J)Ljava/time/LocalDate;
  :L1
    move-result-object v0
  :L2
  .line 202
    return-object v0
  :L3
  .line 201
    move-exception v0
  .line 202
    const/4 v0, 0
    goto :L2
.end method

.method private static day(Ljava/lang/String;)Ljava/time/DayOfWeek;
  .registers 3
  .prologue
  .line 147
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
  .line 148
    const-string v1, "mon"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    sget-object v0, Ljava/time/DayOfWeek;->MONDAY:Ljava/time/DayOfWeek;
  :L0
  .line 154
    return-object v0
  :L1
  .line 149
    const-string v1, "tue"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
    sget-object v0, Ljava/time/DayOfWeek;->TUESDAY:Ljava/time/DayOfWeek;
    goto :L0
  :L2
  .line 150
    const-string v1, "wed"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    sget-object v0, Ljava/time/DayOfWeek;->WEDNESDAY:Ljava/time/DayOfWeek;
    goto :L0
  :L3
  .line 151
    const-string v1, "thu"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
    sget-object v0, Ljava/time/DayOfWeek;->THURSDAY:Ljava/time/DayOfWeek;
    goto :L0
  :L4
  .line 152
    const-string v1, "fri"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    sget-object v0, Ljava/time/DayOfWeek;->FRIDAY:Ljava/time/DayOfWeek;
    goto :L0
  :L5
  .line 153
    const-string v1, "sat"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L6
    sget-object v0, Ljava/time/DayOfWeek;->SATURDAY:Ljava/time/DayOfWeek;
    goto :L0
  :L6
  .line 154
    sget-object v0, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    goto :L0
.end method

.method private static dayMask(Ljava/lang/String;)I
  .registers 4
  .prologue
  .line 158
    const/4 v0, 0
  .line 159
    sget-object v1, Lapp/personal/habits/QuickAdd;->DAY_TOKEN:Ljava/util/regex/Pattern;
    invoke-virtual { v1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
  :L0
  .line 160
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :L1
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->group()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/QuickAdd;->day(Ljava/lang/String;)Ljava/time/DayOfWeek;
    move-result-object v2
    invoke-static { v2 }, Lapp/personal/habits/Habit;->bit(Ljava/time/DayOfWeek;)I
    move-result v2
    or-int/2addr v0, v2
    goto :L0
  :L1
  .line 161
    return v0
.end method

.method private static month(Ljava/lang/String;)I
  .registers 7
  .prologue
    const/16 v5, 12
    const/4 v0, 1
    const/4 v1, 0
  .line 179
    new-array v2, v5, [Ljava/lang/String;
    const-string v3, "jan"
    aput-object v3, v2, v1
    const-string v3, "feb"
    aput-object v3, v2, v0
    const/4 v3, 2
    const-string v4, "mar"
    aput-object v4, v2, v3
    const/4 v3, 3
    const-string v4, "apr"
    aput-object v4, v2, v3
    const/4 v3, 4
    const-string v4, "may"
    aput-object v4, v2, v3
    const/4 v3, 5
    const-string v4, "jun"
    aput-object v4, v2, v3
    const/4 v3, 6
    const-string v4, "jul"
    aput-object v4, v2, v3
    const/4 v3, 7
    const-string v4, "aug"
    aput-object v4, v2, v3
    const/16 v3, 8
    const-string v4, "sep"
    aput-object v4, v2, v3
    const/16 v3, 9
    const-string v4, "oct"
    aput-object v4, v2, v3
    const/16 v3, 10
    const-string v4, "nov"
    aput-object v4, v2, v3
    const/16 v3, 11
    const-string v4, "dec"
    aput-object v4, v2, v3
  :L0
  .line 180
    if-ge v1, v5, :L1
    aget-object v3, v2, v1
    invoke-virtual { p0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L2
    add-int/lit8 v0, v1, 1
  :L1
  .line 181
    return v0
  :L2
  .line 180
    add-int/lit8 v1, v1, 1
    goto :L0
.end method

.method private static monthDays(Ljava/lang/String;)J
  .registers 9
  .prologue
    const-wide/16 v6, 1
  .line 165
    const-wide/16 v0, 0
  .line 166
    sget-object v2, Lapp/personal/habits/QuickAdd;->NUM:Ljava/util/regex/Pattern;
    invoke-virtual { v2, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v2
  :L0
  .line 167
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->find()Z
    move-result v3
    if-eqz v3, :L2
  .line 168
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->group()Ljava/lang/String;
    move-result-object v3
  .line 169
    const-string v4, "last"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
    or-long/2addr v0, v6
    goto :L0
  :L1
  .line 171
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
  .line 172
    const/4 v4, 1
    if-lt v3, v4, :L0
    const/16 v4, 31
    if-gt v3, v4, :L0
    shl-long v4, v6, v3
    or-long/2addr v0, v4
    goto :L0
  :L2
  .line 175
    return-wide v0
.end method

.method private static p(Ljava/lang/String;)Ljava/util/regex/Pattern;
  .registers 2
  .prologue
  .line 71
    invoke-static { p0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    return-object v0
.end method

.method public static parse(Ljava/lang/String;Ljava/time/LocalDate;)Lapp/personal/habits/QuickAdd$Result;
  .registers 14
  .prologue
    const-wide/16 v10, 1
    const/4 v1, 0
    const/4 v9, 3
    const/4 v8, 2
    const/4 v3, 1
  .line 215
    new-instance v2, Lapp/personal/habits/QuickAdd$Result;
    invoke-direct { v2 }, Lapp/personal/habits/QuickAdd$Result;-><init>()V
  .line 216
    if-nez p0, :L1
    move-object v0, v2
  :L0
  .line 321
    return-object v0
  :L1
  .line 217
    new-instance v5, Lapp/personal/habits/QuickAdd$Scan;
    invoke-direct { v5, p0 }, Lapp/personal/habits/QuickAdd$Scan;-><init>(Ljava/lang/String;)V
  .line 220
    sget-object v0, Lapp/personal/habits/QuickAdd;->TAG:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L2
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->listTag:Ljava/lang/String;
  :L2
  .line 221
    sget-object v0, Lapp/personal/habits/QuickAdd;->FLAG:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L3
    iput-boolean v3, v2, Lapp/personal/habits/QuickAdd$Result;->flagged:Z
  :L3
  .line 222
    sget-object v0, Lapp/personal/habits/QuickAdd;->FROM_DONE:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L4
    iput-boolean v3, v2, Lapp/personal/habits/QuickAdd$Result;->fromCompletion:Z
  :L4
  .line 225
    sget-object v0, Lapp/personal/habits/QuickAdd;->QUARTER:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L10
    sget-object v0, Lapp/personal/habits/Repeat;->QUARTER:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
  :L5
  .line 252
    sget-object v0, Lapp/personal/habits/QuickAdd;->T_AMPM:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v6
    if-eqz v6, :L30
  .line 253
    invoke-virtual { v6, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    rem-int/lit8 v4, v0, 12
    invoke-virtual { v6, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L29
    move v0, v1
  :L6
  .line 254
    invoke-virtual { v6, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v6
    const-string v7, "p"
    invoke-virtual { v6, v7 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L7
    add-int/lit8 v4, v4, 12
  :L7
  .line 255
    const/16 v6, 24
    if-ge v4, v6, :L8
    const/16 v6, 60
    if-ge v0, v6, :L8
    mul-int/lit8 v4, v4, 60
    add-int/2addr v0, v4
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
  :L8
  .line 276
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_TODAY:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L42
    iput-object p1, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
  :L9
  .line 320
    invoke-virtual { v5 }, Lapp/personal/habits/QuickAdd$Scan;->rest()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p0 }, Lapp/personal/habits/QuickAdd;->cleanTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->title:Ljava/lang/String;
    move-object v0, v2
  .line 321
    goto :L0
  :L10
  .line 226
    sget-object v0, Lapp/personal/habits/QuickAdd;->YEAR_START:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L11
    sget-object v0, Lapp/personal/habits/Repeat;->YEAR:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    goto :L5
  :L11
  .line 227
    sget-object v0, Lapp/personal/habits/QuickAdd;->MONTH_START:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L12
    sget-object v0, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    const-wide/16 v6, 2
    iput-wide v6, v2, Lapp/personal/habits/QuickAdd$Result;->monthDays:J
    goto :L5
  :L12
  .line 228
    sget-object v0, Lapp/personal/habits/QuickAdd;->MONTH_END:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L13
    sget-object v0, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    iput-wide v10, v2, Lapp/personal/habits/QuickAdd$Result;->monthDays:J
    goto :L5
  :L13
  .line 229
    sget-object v0, Lapp/personal/habits/QuickAdd;->MD_A:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-nez v0, :L14
    sget-object v0, Lapp/personal/habits/QuickAdd;->MD_B:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-nez v0, :L14
    sget-object v0, Lapp/personal/habits/QuickAdd;->MD_C:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-nez v0, :L14
    sget-object v0, Lapp/personal/habits/QuickAdd;->MD_D:Ljava/util/regex/Pattern;
  .line 230
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L15
  :L14
  .line 231
    sget-object v4, Lapp/personal/habits/Repeat;->MONTH_DAYS:Lapp/personal/habits/Repeat;
    iput-object v4, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
  .line 232
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->monthDays(Ljava/lang/String;)J
    move-result-wide v6
    iput-wide v6, v2, Lapp/personal/habits/QuickAdd$Result;->monthDays:J
    goto/16 :L5
  :L15
  .line 233
    sget-object v0, Lapp/personal/habits/QuickAdd;->WEEKDAYS:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L16
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    const/16 v0, 31
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->dayMask:I
    goto/16 :L5
  :L16
  .line 234
    sget-object v0, Lapp/personal/habits/QuickAdd;->WEEKENDS:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L17
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    const/16 v0, 96
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->dayMask:I
    goto/16 :L5
  :L17
  .line 235
    sget-object v0, Lapp/personal/habits/QuickAdd;->EVERY_DAYS:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-nez v0, :L18
    sget-object v0, Lapp/personal/habits/QuickAdd;->PLURAL_DAYS:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L19
  :L18
  .line 236
    sget-object v4, Lapp/personal/habits/Repeat;->WEEKDAYS:Lapp/personal/habits/Repeat;
    iput-object v4, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
  .line 237
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->dayMask(Ljava/lang/String;)I
    move-result v0
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->dayMask:I
    goto/16 :L5
  :L19
  .line 238
    sget-object v0, Lapp/personal/habits/QuickAdd;->EVERY_OTHER:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L20
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0, v8 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L20
  .line 239
    sget-object v0, Lapp/personal/habits/QuickAdd;->EVERY_N:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L21
    invoke-virtual { v0, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-static { v2, v4, v0 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L21
  .line 240
    sget-object v0, Lapp/personal/habits/QuickAdd;->EVERY_1:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L22
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L22
  .line 241
    sget-object v0, Lapp/personal/habits/QuickAdd;->ADVERB:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L5
  .line 242
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
  .line 243
    const-string v4, "daily"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L23
    const-string v0, "day"
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L23
  .line 244
    const-string v4, "weekly"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L24
    const-string v0, "week"
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L24
  .line 245
    const-string v4, "biweekly"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L25
    const-string v4, "fortnightly"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L26
  :L25
    const-string v0, "week"
    invoke-static { v2, v0, v8 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L26
  .line 246
    const-string v4, "monthly"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L27
    const-string v0, "month"
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L27
  .line 247
    const-string v4, "bimonthly"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L28
    const-string v0, "month"
    invoke-static { v2, v0, v8 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L28
  .line 248
    const-string v0, "year"
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
    goto/16 :L5
  :L29
  .line 253
    invoke-virtual { v6, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    goto/16 :L6
  :L30
  .line 256
    sget-object v0, Lapp/personal/habits/QuickAdd;->T_24:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L31
  .line 257
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 258
    const/16 v6, 24
    if-ge v4, v6, :L8
    const/16 v6, 60
    if-ge v0, v6, :L8
    mul-int/lit8 v4, v4, 60
    add-int/2addr v0, v4
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
    goto/16 :L8
  :L31
  .line 259
    sget-object v0, Lapp/personal/habits/QuickAdd;->NOON:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L34
  .line 260
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    const-string v4, "midnight"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L33
    move v0, v1
  :L32
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
    goto/16 :L8
  :L33
    const/16 v0, 720
    goto :L32
  :L34
  .line 261
    sget-object v0, Lapp/personal/habits/QuickAdd;->PART_OF_DAY:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v4
    if-eqz v4, :L39
  .line 262
    invoke-virtual { v4, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
  .line 263
    const-string v6, "morning"
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L37
    const/16 v0, 540
  :L35
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
  .line 264
    invoke-virtual { v4, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    const-string v6, "every"
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L36
    iget-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    sget-object v6, Lapp/personal/habits/Repeat;->NONE:Lapp/personal/habits/Repeat;
    if-ne v0, v6, :L36
    const-string v0, "day"
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/QuickAdd;->setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
  :L36
  .line 265
    invoke-virtual { v4, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    const-string v4, "this"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L8
    iget-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    if-nez v0, :L8
    iput-object p1, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L8
  :L37
  .line 263
    const-string v6, "afternoon"
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L38
    const/16 v0, 840
    goto :L35
  :L38
    const/16 v0, 1140
    goto :L35
  :L39
  .line 266
    sget-object v0, Lapp/personal/habits/QuickAdd;->TONIGHT:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L40
  .line 267
    const/16 v0, 1200
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
  .line 268
    iput-object p1, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L8
  :L40
  .line 269
    sget-object v0, Lapp/personal/habits/QuickAdd;->T_AT:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L8
  .line 270
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 271
    if-lt v0, v3, :L41
    const/4 v4, 6
    if-gt v0, v4, :L41
    add-int/lit8 v0, v0, 12
  :L41
  .line 272
    const/16 v4, 24
    if-ge v0, v4, :L8
    mul-int/lit8 v0, v0, 60
    iput v0, v2, Lapp/personal/habits/QuickAdd$Result;->time:I
    goto/16 :L8
  :L42
  .line 277
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_TOMORROW:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L43
    invoke-virtual { p1, v10, v11 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L43
  .line 278
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_NEXT:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L47
  .line 279
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
  .line 280
    const-string v1, "week"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L45
    invoke-virtual { p1, v10, v11 }, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;
    move-result-object v0
  :L44
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L45
    const-string v1, "month"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L46
    invoke-virtual { p1, v10, v11 }, Ljava/time/LocalDate;->plusMonths(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L44
  :L46
    invoke-virtual { p1, v10, v11 }, Ljava/time/LocalDate;->plusYears(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L44
  :L47
  .line 281
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_IN:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L52
  .line 282
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lapp/personal/habits/QuickAdd;->small(Ljava/lang/String;)I
    move-result v1
  .line 283
    invoke-virtual { v0, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
  .line 284
    const-string v3, "day"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L49
    int-to-long v0, v1
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v0
  :L48
  .line 285
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L49
  .line 284
    const-string v3, "week"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L50
    int-to-long v0, v1
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L48
  :L50
  .line 285
    const-string v3, "month"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L51
    int-to-long v0, v1
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusMonths(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L48
  :L51
    int-to-long v0, v1
    invoke-virtual { p1, v0, v1 }, Ljava/time/LocalDate;->plusYears(J)Ljava/time/LocalDate;
    move-result-object v0
    goto :L48
  :L52
  .line 286
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_MONTH_DAY:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v4
    if-eqz v4, :L56
  .line 287
    invoke-virtual { v4, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L53
    move v1, v3
  :L53
  .line 288
    if-eqz v1, :L55
    invoke-virtual { v4, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L54
    invoke-virtual { v4, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lapp/personal/habits/QuickAdd;->month(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v4, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-static { v0, v3, v4, v1, p1 }, Lapp/personal/habits/QuickAdd;->dateOf(IIIZLjava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L55
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getYear()I
    move-result v0
    goto :L54
  :L56
  .line 289
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_DAY_MONTH:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v4
    if-eqz v4, :L60
  .line 290
    invoke-virtual { v4, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L57
    move v1, v3
  :L57
  .line 291
    if-eqz v1, :L59
    invoke-virtual { v4, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L58
    invoke-virtual { v4, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Lapp/personal/habits/QuickAdd;->month(Ljava/lang/String;)I
    move-result v6
    invoke-virtual { v4, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    invoke-static { v0, v6, v3, v1, p1 }, Lapp/personal/habits/QuickAdd;->dateOf(IIIZLjava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L59
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getYear()I
    move-result v0
    goto :L58
  :L60
  .line 292
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_NUMERIC:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L65
  .line 293
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v6
  .line 294
    if-lt v4, v3, :L9
    const/16 v7, 12
    if-gt v4, v7, :L9
    if-lt v6, v3, :L9
    const/16 v7, 31
    if-gt v6, v7, :L9
  .line 295
    invoke-virtual { v0, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v7
    if-eqz v7, :L61
    move v1, v3
  :L61
  .line 296
    if-eqz v1, :L64
    invoke-virtual { v0, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L62
  .line 297
    const/16 v3, 100
    if-ge v0, v3, :L63
    add-int/lit16 v0, v0, 2000
  :L63
  .line 298
    invoke-static { v0, v4, v6, v1, p1 }, Lapp/personal/habits/QuickAdd;->dateOf(IIIZLjava/time/LocalDate;)Ljava/time/LocalDate;
    move-result-object v0
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L64
  .line 296
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getYear()I
    move-result v0
    goto :L62
  :L65
  .line 300
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_ORDINAL:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v0
    if-eqz v0, :L69
  .line 301
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 302
    if-lt v0, v3, :L9
    const/16 v3, 31
    if-gt v0, v3, :L9
  :L66
  .line 304
    const/16 v3, 62
    if-ge v1, v3, :L67
  .line 305
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfMonth()I
    move-result v3
    invoke-virtual { p1 }, Ljava/time/LocalDate;->lengthOfMonth()I
    move-result v4
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(II)I
    move-result v4
    if-ne v3, v4, :L68
  :L67
  .line 307
    iput-object p1, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
  :L68
  .line 304
    add-int/lit8 v1, v1, 1
    invoke-virtual { p1, v10, v11 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object p1
    goto :L66
  :L69
  .line 309
    sget-object v0, Lapp/personal/habits/QuickAdd;->D_WEEKDAY:Ljava/util/regex/Pattern;
    invoke-virtual { v5, v0 }, Lapp/personal/habits/QuickAdd$Scan;->take(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    move-result-object v1
    if-eqz v1, :L9
  .line 310
    invoke-virtual { v1, v8 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/QuickAdd;->day(Ljava/lang/String;)Ljava/time/DayOfWeek;
    move-result-object v4
  .line 311
    const-string v0, "next"
    invoke-virtual { v1, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
  .line 312
    invoke-static { v4 }, Ljava/time/temporal/TemporalAdjusters;->next(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/time/LocalDate;->with(Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDate;
    move-result-object v0
  .line 313
    const-string v7, "this"
    invoke-virtual { v1, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v7, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L70
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v1
    if-ne v1, v4, :L70
    move-object v0, p1
  :L70
  .line 314
    if-eqz v6, :L71
    const-wide/16 v6, 7
    invoke-virtual { p1, v6, v7 }, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z
    move-result v1
    if-eqz v1, :L71
    invoke-virtual { p1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/time/DayOfWeek;->getValue()I
    move-result v1
    invoke-virtual { v4 }, Ljava/time/DayOfWeek;->getValue()I
    move-result v3
    if-lt v1, v3, :L71
  :L71
  .line 317
    iput-object v0, v2, Lapp/personal/habits/QuickAdd$Result;->date:Ljava/time/LocalDate;
    goto/16 :L9
.end method

.method private static setInterval(Lapp/personal/habits/QuickAdd$Result;Ljava/lang/String;I)V
  .registers 4
  .prologue
  .line 207
    const/4 v0, 1
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lapp/personal/habits/QuickAdd$Result;->every:I
  .line 208
    const-string v0, "day"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lapp/personal/habits/Repeat;->DAYS:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
  :L0
  .line 212
    return-void
  :L1
  .line 209
    const-string v0, "week"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
    sget-object v0, Lapp/personal/habits/Repeat;->WEEKS:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    goto :L0
  :L2
  .line 210
    const-string v0, "month"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    sget-object v0, Lapp/personal/habits/Repeat;->MONTHS:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    goto :L0
  :L3
  .line 211
    sget-object v0, Lapp/personal/habits/Repeat;->YEARS:Lapp/personal/habits/Repeat;
    iput-object v0, p0, Lapp/personal/habits/QuickAdd$Result;->repeat:Lapp/personal/habits/Repeat;
    goto :L0
.end method

.method private static small(Ljava/lang/String;)I
  .registers 8
  .prologue
    const/4 v4, 5
    const/4 v3, 4
    const/4 v2, 3
    const/4 v1, 2
    const/4 v0, 1
  .line 185
    const/4 v5, -1
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v6
    sparse-switch v6, :L15
  :L0
    packed-switch v5, :L16
  .line 192
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L1
    return v0
  :L2
  .line 185
    const-string v6, "a"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    const/4 v5, 0
    goto :L0
  :L3
    const-string v6, "an"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v5, v0
    goto :L0
  :L4
    const-string v6, "one"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v5, v1
    goto :L0
  :L5
    const-string v6, "two"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v5, v2
    goto :L0
  :L6
    const-string v6, "three"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v5, v3
    goto :L0
  :L7
    const-string v6, "four"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v5, v4
    goto :L0
  :L8
    const-string v6, "five"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    const/4 v5, 6
    goto :L0
  :L9
    const-string v6, "six"
    invoke-virtual { p0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    const/4 v5, 7
    goto :L0
  :L10
    move v0, v1
  .line 187
    goto :L1
  :L11
    move v0, v2
  .line 188
    goto :L1
  :L12
    move v0, v3
  .line 189
    goto :L1
  :L13
    move v0, v4
  .line 190
    goto :L1
  :L14
  .line 191
    const/4 v0, 6
    goto :L1
  .line 185
  :L15
  .sparse-switch
    97 -> :L2
    3117 -> :L3
    110182 -> :L4
    113890 -> :L9
    115276 -> :L5
    3143346 -> :L8
    3149094 -> :L7
    110339486 -> :L6
  .end sparse-switch
  :L16
  .packed-switch 0
    :L1
    :L1
    :L1
    :L10
    :L11
    :L12
    :L13
    :L14
  .end packed-switch
.end method
