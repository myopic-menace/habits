.class final Lapp/personal/habits/Buzz;
.super Ljava/lang/Object;
.source "Buzz.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static kindOf(Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 58
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  .line 59
    const-string v1, "hold"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
    const/4 v0, 1
  :L0
  .line 61
    return v0
  :L1
  .line 60
    const-string v1, "out"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 2
    goto :L0
  :L2
  .line 61
    const/4 v0, 0
    goto :L0
.end method

.method static phase(Landroid/content/Context;I)V
  .registers 3
  .prologue
  .line 29
    const/high16 v0, 16512
    invoke-static { p0, p1, v0 }, Lapp/personal/habits/Buzz;->phase(Landroid/content/Context;IF)V
  .line 30
    return-void
.end method

.method static phase(Landroid/content/Context;IF)V
  .registers 5
  .prologue
  .line 33
    invoke-static { p0 }, Lapp/personal/habits/Buzz;->style(Landroid/content/Context;)I
    move-result v0
    invoke-static { p0 }, Lapp/personal/habits/Buzz;->strength(Landroid/content/Context;)I
    move-result v1
    invoke-static { p0, v0, p1, v1, p2 }, Lapp/personal/habits/Buzz;->play(Landroid/content/Context;IIIF)V
  .line 34
    return-void
.end method

.method static play(Landroid/content/Context;IIIF)V
  .catch Ljava/lang/RuntimeException; { :L2 .. :L3 } :L4
  .catch Ljava/lang/RuntimeException; { :L6 .. :L7 } :L4
  .registers 9
  .prologue
    const/4 v3, -1
  .line 38
    if-nez p3, :L1
  :L0
  .line 55
    return-void
  :L1
  .line 39
    const-class v0, Landroid/os/Vibrator;
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
  .line 40
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/os/Vibrator;->hasVibrator()Z
    move-result v1
    if-eqz v1, :L0
  .line 41
    invoke-virtual { v0 }, Landroid/os/Vibrator;->hasAmplitudeControl()Z
    move-result v1
    invoke-static { p1, p2, p3, v1, p4 }, Lapp/personal/habits/BuzzPattern;->of(IIIZF)Lapp/personal/habits/BuzzPattern;
    move-result-object v1
  .line 42
    iget-object v2, v1, Lapp/personal/habits/BuzzPattern;->amps:[I
    if-eqz v2, :L5
    iget-object v2, v1, Lapp/personal/habits/BuzzPattern;->times:[J
    iget-object v1, v1, Lapp/personal/habits/BuzzPattern;->amps:[I
    invoke-static { v2, v1, v3 }, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;
    move-result-object v1
  :L2
  .line 45
    invoke-virtual { v0 }, Landroid/os/Vibrator;->cancel()V
  .line 46
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 33
    if-lt v2, v3, :L6
  .line 48
    const/16 v2, 17
    invoke-static { v2 }, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
  :L3
    goto :L0
  :L4
  .line 52
    move-exception v0
    goto :L0
  :L5
  .line 43
    iget-object v1, v1, Lapp/personal/habits/BuzzPattern;->times:[J
    invoke-static { v1, v3 }, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;
    move-result-object v1
    goto :L2
  :L6
  .line 50
    invoke-virtual { v0, v1 }, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
  :L7
    goto :L0
.end method

.method static setStrength(Landroid/content/Context;I)V
  .registers 4
  .prologue
  .line 16
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "breathBuzz"
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 17
    return-void
.end method

.method static setStyle(Landroid/content/Context;I)V
  .registers 4
  .prologue
  .line 24
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "breathBuzzStyle"
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 25
    return-void
.end method

.method static strength(Landroid/content/Context;)I
  .registers 4
  .prologue
  .line 12
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "breathBuzz"
    const/4 v2, 2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method static style(Landroid/content/Context;)I
  .registers 5
  .prologue
    const/4 v3, 0
  .line 20
    sget-object v0, Lapp/personal/habits/BuzzPattern;->NAMES:[Ljava/lang/String;
    array-length v0, v0
    add-int/lit8 v0, v0, -1
    invoke-static { p0 }, Lapp/personal/habits/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "breathBuzzStyle"
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method
