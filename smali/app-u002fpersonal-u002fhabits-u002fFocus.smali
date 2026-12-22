.class final Lapp/personal/habits/Focus;
.super Ljava/lang/Object;
.source "Focus.java"

.field final static ACTION_ALARM:Ljava/lang/String; = "app.personal.habits.FOCUS_ALARM"

.field final static ACTION_SKIP:Ljava/lang/String; = "app.personal.habits.N_FOCUS_SKIP"

.field final static ACTION_STOP:Ljava/lang/String; = "app.personal.habits.N_FOCUS_STOP"

.field private final static CHIME_ID:I = 1179599666

.field private final static KEY:Ljava/lang/String; = "focus"

.field private final static ONGOING_ID:I = 1179599665

.field private final static PRESETS:[[I

.field private final static PRESET_NAMES:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 7
  .prologue
    const/4 v6, 4
    const/4 v5, 3
    const/4 v4, 1
    const/4 v3, 0
    const/4 v2, 2
  .line 33
    new-array v0, v6, [Ljava/lang/String;
    const-string v1, "Pomodoro"
    aput-object v1, v0, v3
    const-string v1, "Movie"
    aput-object v1, v0, v4
    const-string v1, "Deep work"
    aput-object v1, v0, v2
    const-string v1, "Just nudge me"
    aput-object v1, v0, v5
    sput-object v0, Lapp/personal/habits/Focus;->PRESET_NAMES:[Ljava/lang/String;
  .line 34
    new-array v0, v6, [[I
    new-array v1, v2, [I
    fill-array-data v1, :L0
    aput-object v1, v0, v3
    new-array v1, v2, [I
    fill-array-data v1, :L1
    aput-object v1, v0, v4
    new-array v1, v2, [I
    fill-array-data v1, :L2
    aput-object v1, v0, v2
    new-array v1, v2, [I
    fill-array-data v1, :L3
    aput-object v1, v0, v5
    sput-object v0, Lapp/personal/habits/Focus;->PRESETS:[[I
    return-void
  :L0
  .array-data 4
    25t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    20t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    50t 0t 0t 0t
    10t 0t 0t 0t
  .end array-data
  :L3
  .array-data 4
    20t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()[[I
  .registers 1
  .prologue
  .line 25
    sget-object v0, Lapp/personal/habits/Focus;->PRESETS:[[I
    return-object v0
.end method

.method static synthetic access$100()[Ljava/lang/String;
  .registers 1
  .prologue
  .line 25
    sget-object v0, Lapp/personal/habits/Focus;->PRESET_NAMES:[Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$200(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .registers 7
  .prologue
  .line 25
    invoke-static/range { p0 .. p5 }, Lapp/personal/habits/Focus;->stepRow(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method static banner(Lapp/personal/habits/MainActivity;)Landroid/view/View;
  .registers 10
  .prologue
    const/4 v0, 0
    const/high16 v8, 16736
    const/high16 v7, 16672
    const/4 v6, 0
  .line 187
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v2
  .line 188
    iget-boolean v1, v2, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v1, :L1
  :L0
  .line 214
    return-object v0
  :L1
  .line 189
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Lapp/personal/habits/FocusPlan;->advance(J)I
  .line 190
    iget-boolean v1, v2, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v1, :L0
  .line 191
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 192
    const/16 v0, 16
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 193
    sget v0, Lapp/personal/habits/Glass;->ACCENT:I
    const/high16 v3, 16800
    invoke-static { p0, v0, v3 }, Lapp/personal/habits/Glass;->selected(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 194
    invoke-static { p0, v8 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 16640
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v1, v0, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 195
    iget v0, v2, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L3
    const-string v0, "hourglass"
  :L2
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
    invoke-static { v3 }, Lapp/personal/habits/U;->lighten(I)I
    move-result v3
    const/16 v4, 20
    invoke-static { p0, v0, v3, v4 }, Lapp/personal/habits/Ico;->view(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 196
    invoke-virtual { v2 }, Lapp/personal/habits/FocusPlan;->title()Ljava/lang/String;
    move-result-object v0
    const v3, -0xb0906
    const/4 v4, 1
    invoke-static { p0, v0, v8, v3, v4 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 197
    invoke-static { p0, v7 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v3, v6, v6, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 198
    const/high16 v3, 16256
    invoke-static { v3 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 199
    const/high16 v0, 16752
    invoke-static { p0, v2, v0 }, Lapp/personal/habits/Focus;->countdown(Lapp/personal/habits/MainActivity;Lapp/personal/habits/FocusPlan;F)Landroid/widget/Chronometer;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 200
    const-string v0, "player-stop"
    const v3, -0x342c18
    const/16 v4, 36
    invoke-static { p0, v0, v3, v4, v6 }, Lapp/personal/habits/U;->iconButton(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/ImageView;
    move-result-object v0
  .line 201
    const-string v3, "Stop focus timer"
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 202
    new-instance v3, Lapp/personal/habits/Focus$1;
    invoke-direct { v3, p0 }, Lapp/personal/habits/Focus$1;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { v0, v3 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 209
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 210
    invoke-virtual { v2 }, Lapp/personal/habits/FocusPlan;->title()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 211
    new-instance v0, Lapp/personal/habits/Focus$2;
    invoke-direct { v0, p0 }, Lapp/personal/habits/Focus$2;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-static { v1, v0 }, Lapp/personal/habits/U;->tap(Landroid/view/View;Ljava/lang/Runnable;)V
    move-object v0, v1
  .line 214
    goto/16 :L0
  :L3
  .line 195
    const-string v0, "coffee"
    goto :L2
.end method

.method private static chime(Landroid/content/Context;Lapp/personal/habits/FocusPlan;I)V
  .registers 10
  .prologue
    const/4 v6, 3
    const/4 v5, 1
  .line 135
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 136
    invoke-virtual { v0 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 165
    return-void
  :L1
  .line 137
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->ensureChannel(Landroid/content/Context;)V
  .line 139
    invoke-static { p0 }, Lapp/personal/habits/Focus;->idea(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
  .line 140
    if-ne p2, v6, :L7
  .line 141
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Focus done \u00b7 "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p1, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v1, p1, Lapp/personal/habits/FocusPlan;->rounds:I
    if-ne v1, v5, :L6
    const-string v1, " round"
  :L2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 142
    const-string v1, "Nice work."
  :L3
  .line 153
    new-instance v3, Landroid/app/Notification$Builder;
    const-string v4, "reminders"
    invoke-direct { v3, p0, v4 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v4, 2130837508
  .line 154
    invoke-virtual { v3, v4 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v3
    sget v4, Lapp/personal/habits/Glass;->ACCENT:I
  .line 155
    invoke-virtual { v3, v4 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v3
  .line 156
    invoke-virtual { v3, v2 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v2
  .line 157
    invoke-virtual { v2, v1 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v2
    new-instance v3, Landroid/app/Notification$BigTextStyle;
    invoke-direct { v3 }, Landroid/app/Notification$BigTextStyle;-><init>()V
  .line 158
    invoke-virtual { v3, v1 }, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;
    move-result-object v1
    invoke-virtual { v2, v1 }, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 159
    invoke-virtual { v1, v5 }, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
    move-result-object v1
    const-wide/32 v4, 60000
  .line 160
    iget-boolean v2, p1, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v2, :L12
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseMs()J
    move-result-wide v2
  :L4
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;
    move-result-object v1
    const-string v2, "alarm"
  .line 161
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v1
    const-string v2, "focusChime"
  .line 162
    invoke-static { p0, v6, v2 }, Lapp/personal/habits/Scheduler;->open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v1
  .line 163
    iget-boolean v2, p1, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v2, :L5
    const-string v2, "Stop"
    const-string v3, "app.personal.habits.N_FOCUS_STOP"
    const-string v4, "focus"
    invoke-static { p0, v3, v4 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
  :L5
  .line 164
    const v2, 1179599666
    invoke-virtual { v1 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    goto/16 :L0
  :L6
  .line 141
    const-string v1, " rounds"
    goto :L2
  :L7
  .line 143
    if-ne p2, v5, :L9
    iget v2, p1, Lapp/personal/habits/FocusPlan;->brk:I
    if-lez v2, :L9
  .line 144
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Break \u00b7 "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, p1, Lapp/personal/habits/FocusPlan;->brk:I
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " min"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 145
    if-eqz v1, :L8
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Get up and: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L3
  :L8
    const-string v1, "Get up, stretch, get some water."
    goto/16 :L3
  :L9
  .line 146
    if-ne p2, v5, :L11
  .line 147
    const-string v2, "Time to get up"
  .line 148
    if-eqz v1, :L10
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Quick one: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L3
  :L10
    const-string v1, "Stretch, refill your water, move a bit."
    goto/16 :L3
  :L11
  .line 150
    const-string v2, "Back to it"
  .line 151
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->title()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " \u00b7 "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v3, p1, Lapp/personal/habits/FocusPlan;->focus:I
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " min"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto/16 :L3
  :L12
  .line 160
    const-wide/32 v2, 600000
    goto/16 :L4
.end method

.method private static countdown(Lapp/personal/habits/MainActivity;Lapp/personal/habits/FocusPlan;F)Landroid/widget/Chronometer;
  .registers 12
  .prologue
    const/4 v8, 0
  .line 218
    new-instance v0, Landroid/widget/Chronometer;
    invoke-direct { v0, p0 }, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V
  .line 219
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/Chronometer;->setCountDown(Z)V
  .line 220
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    sub-long/2addr v4, v6
    add-long/2addr v2, v4
    invoke-virtual { v0, v2, v3 }, Landroid/widget/Chronometer;->setBase(J)V
  .line 221
    invoke-virtual { v0, p2 }, Landroid/widget/Chronometer;->setTextSize(F)V
  .line 222
    const v1, -0xb0906
    invoke-virtual { v0, v1 }, Landroid/widget/Chronometer;->setTextColor(I)V
  .line 223
    invoke-static { }, Lapp/personal/habits/U;->medium()Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/Chronometer;->setTypeface(Landroid/graphics/Typeface;)V
  .line 224
    const/high16 v1, 16640
    invoke-static { p0, v1 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    const/high16 v2, 16512
    invoke-static { p0, v2 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v8, v2, v8 }, Landroid/widget/Chronometer;->setPadding(IIII)V
  .line 225
    new-instance v1, Lapp/personal/habits/Focus$3;
    invoke-direct { v1, p0 }, Lapp/personal/habits/Focus$3;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/Chronometer;->setOnChronometerTickListener(Landroid/widget/Chronometer$OnChronometerTickListener;)V
  .line 237
    invoke-virtual { v0 }, Landroid/widget/Chronometer;->start()V
  .line 238
    return-object v0
.end method

.method static idea(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/RuntimeException; { :L0 .. :L8 } :L2
  .registers 9
  .prologue
    const/4 v1, 0
  :L0
  .line 170
    invoke-static { p0 }, Lapp/personal/habits/Store;->view(Landroid/content/Context;)Lapp/personal/habits/Store$Data;
    move-result-object v2
  .line 171
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v3
  .line 172
    invoke-virtual { v2 }, Lapp/personal/habits/Store$Data;->env()Lapp/personal/habits/Habit$Env;
    move-result-object v4
  .line 173
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  .line 174
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->todos:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L1
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Todo;
    invoke-static { v2, v0, v3 }, Lapp/personal/habits/Auto;->rollable(Lapp/personal/habits/Store$Data;Lapp/personal/habits/Todo;Ljava/time/LocalDate;)Z
    move-result v7
    if-eqz v7, :L1
    iget-object v0, v0, Lapp/personal/habits/Todo;->title:Ljava/lang/String;
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->plain(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v5, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 178
    move-exception v0
    move-object v0, v1
  :L3
  .line 179
    return-object v0
  :L4
  .line 175
    iget-object v0, v2, Lapp/personal/habits/Store$Data;->habits:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L5
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lapp/personal/habits/Habit;
    invoke-static { v0, v3, v4 }, Lapp/personal/habits/Auto;->rollable(Lapp/personal/habits/Habit;Ljava/time/LocalDate;Lapp/personal/habits/Habit$Env;)Z
    move-result v6
    if-eqz v6, :L5
    iget-object v0, v0, Lapp/personal/habits/Habit;->name:Ljava/lang/String;
    invoke-static { v0 }, Lapp/personal/habits/Glyph;->plain(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v5, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L5
  :L6
  .line 176
    const-string v0, ""
    invoke-interface { v5, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 177
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L7
    move-object v0, v1
    goto :L3
  :L7
    new-instance v0, Ljava/util/Random;
    invoke-direct { v0 }, Ljava/util/Random;-><init>()V
    invoke-interface { v5 }, Ljava/util/List;->size()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/util/Random;->nextInt(I)I
    move-result v0
    invoke-interface { v5, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  :L8
    goto :L3
.end method

.method static onAlarm(Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 74
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v0
  .line 75
    iget-boolean v1, v0, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v1, :L1
  :L0
  .line 80
    return-void
  :L1
  .line 76
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Lapp/personal/habits/FocusPlan;->advance(J)I
    move-result v1
  .line 77
    invoke-static { p0, v0 }, Lapp/personal/habits/Focus;->save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 78
    if-eqz v1, :L2
    invoke-static { p0, v0, v1 }, Lapp/personal/habits/Focus;->chime(Landroid/content/Context;Lapp/personal/habits/FocusPlan;I)V
  :L2
  .line 79
    invoke-static { p0, v0 }, Lapp/personal/habits/Focus;->refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
    goto :L0
.end method

.method static plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
  .registers 4
  .prologue
  .line 39
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "focus"
    const-string v2, ""
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lapp/personal/habits/FocusPlan;->load(Ljava/lang/String;)Lapp/personal/habits/FocusPlan;
    move-result-object v0
    return-object v0
.end method

.method private static refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .catch Ljava/lang/SecurityException; { :L1 .. :L2 } :L8
  .catch Ljava/lang/SecurityException; { :L6 .. :L7 } :L8
  .registers 11
  .prologue
    const v8, 1179599665
    const/4 v7, 0
    const/4 v6, 1
  .line 93
    const-class v0, Landroid/app/AlarmManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 94
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lapp/personal/habits/ReminderReceiver;
    invoke-direct { v1, p0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v2, "app.personal.habits.FOCUS_ALARM"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 95
    const/16 v2, 9
    const/high16 v3, 3072
    invoke-static { p0, v2, v1, v3 }, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v2
  .line 96
    const-class v1, Landroid/app/NotificationManager;
    invoke-virtual { p0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/NotificationManager;
  .line 97
    iget-boolean v3, p1, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v3, :L1
  .line 98
    invoke-virtual { v0, v2 }, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
  .line 99
    invoke-virtual { v1, v8 }, Landroid/app/NotificationManager;->cancel(I)V
  :L0
  .line 131
    return-void
  :L1
  .line 103
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z
    move-result v3
    if-eqz v3, :L5
    const/4 v3, 0
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
    invoke-virtual { v0, v3, v4, v5, v2 }, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
  :L2
  .line 108
    invoke-virtual { v1 }, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 109
    invoke-static { p0 }, Lapp/personal/habits/Scheduler;->ensureChannel(Landroid/content/Context;)V
  .line 110
    iget v0, p1, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L10
  .line 111
    iget v0, p1, Lapp/personal/habits/FocusPlan;->brk:I
    if-lez v0, :L9
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Then a "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p1, Lapp/personal/habits/FocusPlan;->brk:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " min break"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 113
    new-instance v2, Landroid/app/Notification$Builder;
    const-string v3, "timers"
    invoke-direct { v2, p0, v3 }, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v3, 2130837508
  .line 114
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    move-result-object v2
    sget v3, Lapp/personal/habits/Glass;->ACCENT:I
  .line 115
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    move-result-object v2
  .line 116
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->title()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v2
  .line 117
    invoke-virtual { v2, v0 }, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 118
    invoke-virtual { v0, v6 }, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 119
    invoke-virtual { v0, v6 }, Landroid/app/Notification$Builder;->setChronometerCountDown(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 120
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 121
    invoke-virtual { v0, v6 }, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 122
    invoke-virtual { v0, v6 }, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 123
    invoke-virtual { v0, v6 }, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v2, "stopwatch"
  .line 124
    invoke-virtual { v0, v2 }, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v0
    const/4 v2, 3
    const-string v3, "focus"
  .line 125
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->open(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    move-result-object v2
  .line 126
    iget v0, p1, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L11
    const-string v0, "Skip to break"
  :L4
    const-string v3, "app.personal.habits.N_FOCUS_SKIP"
    const-string v4, "focus"
  .line 127
    invoke-static { p0, v3, v4 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
  .line 126
    invoke-static { p0, v0, v3 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
    const-string v2, "Stop"
    const-string v3, "app.personal.habits.N_FOCUS_STOP"
    const-string v4, "focus"
  .line 128
    invoke-static { p0, v3, v4 }, Lapp/personal/habits/Scheduler;->action(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v3
    invoke-static { p0, v2, v3 }, Lapp/personal/habits/Scheduler;->button(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;
    move-result-object v0
  .line 129
    invoke-virtual { v0 }, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v0
  .line 130
    invoke-virtual { v1, v8, v0 }, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    goto/16 :L0
  :L5
  .line 104
    const/4 v3, 0
  :L6
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
    invoke-virtual { v0, v3, v4, v5, v2 }, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
  :L7
    goto/16 :L2
  :L8
  .line 105
    move-exception v3
  .line 106
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->phaseEnd()J
    move-result-wide v4
    invoke-virtual { v0, v7, v4, v5, v2 }, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    goto/16 :L2
  :L9
  .line 111
    const-string v0, "Then a nudge to get up"
    goto/16 :L3
  :L10
  .line 112
    const-string v0, "Then back to it"
    goto/16 :L3
  :L11
  .line 126
    const-string v0, "Skip break"
    goto :L4
.end method

.method static restore(Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 84
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v0
  .line 85
    iget-boolean v1, v0, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v1, :L1
  :L0
  .line 89
    return-void
  :L1
  .line 86
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Lapp/personal/habits/FocusPlan;->advance(J)I
  .line 87
    invoke-static { p0, v0 }, Lapp/personal/habits/Focus;->save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 88
    invoke-static { p0, v0 }, Lapp/personal/habits/Focus;->refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
    goto :L0
.end method

.method private static save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .registers 5
  .prologue
  .line 43
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "focus"
    invoke-virtual { p1 }, Lapp/personal/habits/FocusPlan;->save()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
  .line 44
    const-string v1, "focusMins"
    iget v2, p1, Lapp/personal/habits/FocusPlan;->focus:I
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "focusBreak"
    iget v2, p1, Lapp/personal/habits/FocusPlan;->brk:I
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "focusRounds"
    iget v2, p1, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 45
    return-void
.end method

.method static show(Lapp/personal/habits/MainActivity;)V
  .registers 11
  .prologue
    const/high16 v6, 16720
    const/high16 v5, 16512
    const/4 v9, 1
    const/high16 v4, 16800
    const/4 v8, 0
  .line 243
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v1
  .line 244
    iget-boolean v0, v1, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v0, :L0
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lapp/personal/habits/FocusPlan;->advance(J)I
  :L0
  .line 245
    iget-boolean v0, v1, Lapp/personal/habits/FocusPlan;->running:Z
    if-eqz v0, :L6
  .line 246
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v2
  .line 247
    invoke-virtual { v2, v9 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 248
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    const/high16 v3, 16640
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v2, v0, v3, v4, v5 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 249
    const/high16 v0, 16944
    invoke-static { p0, v1, v0 }, Lapp/personal/habits/Focus;->countdown(Lapp/personal/habits/MainActivity;Lapp/personal/habits/FocusPlan;F)Landroid/widget/Chronometer;
    move-result-object v0
  .line 250
    const/16 v3, 17
    invoke-virtual { v0, v3 }, Landroid/widget/Chronometer;->setGravity(I)V
  .line 251
    const/4 v3, -1
    const/4 v4, -2
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 252
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget v3, v1, Lapp/personal/habits/FocusPlan;->focus:I
    iget v4, v1, Lapp/personal/habits/FocusPlan;->brk:I
    invoke-static { v3, v4 }, Lapp/personal/habits/FocusPlan;->describe(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 253
    iget v0, v1, Lapp/personal/habits/FocusPlan;->rounds:I
    if-lez v0, :L4
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, " \u00b7 "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v4, v1, Lapp/personal/habits/FocusPlan;->rounds:I
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " rounds"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const v3, -0x342c18
  .line 252
    invoke-static { p0, v0, v6, v3, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 254
    const/16 v3, 17
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 255
    const/high16 v3, 16576
    invoke-static { p0, v3 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual { v0, v8, v3, v8, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 256
    const/4 v3, -1
    const/4 v4, -2
    invoke-static { v3, v4 }, Lapp/personal/habits/U;->lp(II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 257
    new-array v3, v9, [Landroid/app/AlertDialog;
  .line 258
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v1 }, Lapp/personal/habits/FocusPlan;->title()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v2, "Close"
    const/4 v4, 0
  .line 259
    invoke-virtual { v0, v2, v4 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v2, "Stop"
    new-instance v4, Lapp/personal/habits/Focus$5;
    invoke-direct { v4, p0 }, Lapp/personal/habits/Focus$5;-><init>(Lapp/personal/habits/MainActivity;)V
  .line 260
    invoke-virtual { v0, v2, v4 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v2
  .line 266
    iget v0, v1, Lapp/personal/habits/FocusPlan;->phase:I
    if-nez v0, :L5
    const-string v0, "Skip to break"
  :L2
    new-instance v1, Lapp/personal/habits/Focus$4;
    invoke-direct { v1, p0 }, Lapp/personal/habits/Focus$4;-><init>(Lapp/personal/habits/MainActivity;)V
    invoke-virtual { v2, v0, v1 }, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 273
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    aput-object v0, v3, v8
  .line 274
    aget-object v0, v3, v8
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->glassDialog(Landroid/content/Context;Landroid/app/AlertDialog;)V
  .line 275
    aget-object v0, v3, v8
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
  :L3
  .line 350
    return-void
  :L4
  .line 253
    const-string v0, " \u00b7 until you stop"
    goto :L1
  :L5
  .line 266
    const-string v0, "Skip break"
    goto :L2
  :L6
  .line 279
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 280
    const/4 v1, 3
    new-array v3, v1, [I
    const-string v1, "focusMins"
    const/16 v2, 25
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    aput v1, v3, v8
    const-string v1, "focusBreak"
    const/4 v2, 5
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    aput v1, v3, v9
    const/4 v1, 2
    const-string v2, "focusRounds"
    invoke-interface { v0, v2, v8 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    aput v0, v3, v1
  .line 281
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v7
  .line 282
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-static { p0, v4 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-static { p0, v5 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v7, v0, v1, v2, v4 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 283
    const-string v0, "Keeps running with the app closed. You'll get a buzz when it's time for a break, with a quick task from your list to do."
    const v1, -0x342c18
    invoke-static { p0, v0, v6, v1, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 285
    const/4 v1, 0
    const v2, 1066359849
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setLineSpacing(FF)V
  .line 286
    invoke-virtual { v7, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 287
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v1
  .line 288
    const/high16 v0, 16672
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v1, v8, v0, v8, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 289
    invoke-virtual { v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 290
    invoke-static { p0 }, Lapp/personal/habits/U;->vbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v5
  .line 291
    invoke-virtual { v7, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 292
    const-string v0, ""
    const v2, -0x342c18
    invoke-static { p0, v0, v6, v2, v8 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 293
    const/high16 v0, 16672
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v6, v8, v0, v8, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 294
    invoke-virtual { v7, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 295
    new-array v4, v9, [Ljava/lang/Runnable;
  .line 296
    new-instance v0, Lapp/personal/habits/Focus$6;
    move-object v2, p0
    invoke-direct/range { v0 .. v6 }, Lapp/personal/habits/Focus$6;-><init>(Landroid/widget/LinearLayout;Lapp/personal/habits/MainActivity;[I[Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    aput-object v0, v4, v8
  .line 337
    aget-object v0, v4, v8
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 338
    invoke-static { p0 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Focus timer"
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Start"
    new-instance v2, Lapp/personal/habits/Focus$7;
    invoke-direct { v2, p0, v3 }, Lapp/personal/habits/Focus$7;-><init>(Lapp/personal/habits/MainActivity;[I)V
  .line 339
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "Cancel"
    const/4 v2, 0
  .line 346
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 347
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
  .line 348
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->glassDialog(Landroid/content/Context;Landroid/app/AlertDialog;)V
  .line 349
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
    goto/16 :L3
.end method

.method static skip(Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 64
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v1
  .line 65
    iget-boolean v0, v1, Lapp/personal/habits/FocusPlan;->running:Z
    if-nez v0, :L1
  :L0
  .line 70
    return-void
  :L1
  .line 66
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lapp/personal/habits/FocusPlan;->skip(J)I
  .line 67
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 68
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    const v2, 1179599666
    invoke-virtual { v0, v2 }, Landroid/app/NotificationManager;->cancel(I)V
  .line 69
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
    goto :L0
.end method

.method static start(Landroid/content/Context;III)V
  .registers 7
  .prologue
  .line 48
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { p1, p2, p3, v0, v1 }, Lapp/personal/habits/FocusPlan;->start(IIIJ)Lapp/personal/habits/FocusPlan;
    move-result-object v1
  .line 49
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 50
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    const v2, 1179599666
    invoke-virtual { v0, v2 }, Landroid/app/NotificationManager;->cancel(I)V
  .line 51
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 52
    return-void
.end method

.method private static stepRow(Lapp/personal/habits/MainActivity;Ljava/lang/String;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
  .registers 13
  .prologue
    const/4 v2, 0
  .line 353
    invoke-static { p0 }, Lapp/personal/habits/U;->hbox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v6
  .line 354
    const/16 v0, 16
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 355
    const/high16 v0, 16640
    invoke-static { p0, v0 }, Lapp/personal/habits/U;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v6, v2, v0, v2, v2 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 356
    const/high16 v0, 16736
    const v1, -0xb0906
    invoke-static { p0, p1, v0, v1, v2 }, Lapp/personal/habits/U;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    move-result-object v0
    const/high16 v1, 16256
    invoke-static { v1 }, Lapp/personal/habits/U;->weight(F)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { v6, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 357
    iget-object v1, p0, Lapp/personal/habits/MainActivity;->th:Lapp/personal/habits/U$Theme;
    move-object v0, p0
    move v2, p2
    move v3, p3
    move v4, p4
    move-object v5, p5
    invoke-static/range { v0 .. v5 }, Lapp/personal/habits/U;->stepper(Landroid/content/Context;Lapp/personal/habits/U$Theme;IIILapp/personal/habits/U$IntCb;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 358
    return-object v6
.end method

.method static stop(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 55
    invoke-static { p0 }, Lapp/personal/habits/Focus;->plan(Landroid/content/Context;)Lapp/personal/habits/FocusPlan;
    move-result-object v1
  .line 56
    const/4 v0, 0
    iput-boolean v0, v1, Lapp/personal/habits/FocusPlan;->running:Z
  .line 57
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->save(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 58
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 59
    const v2, 1179599666
    invoke-virtual { v0, v2 }, Landroid/app/NotificationManager;->cancel(I)V
  .line 60
    invoke-static { p0, v1 }, Lapp/personal/habits/Focus;->refresh(Landroid/content/Context;Lapp/personal/habits/FocusPlan;)V
  .line 61
    return-void
.end method
