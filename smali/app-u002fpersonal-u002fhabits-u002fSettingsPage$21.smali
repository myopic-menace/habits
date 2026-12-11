.class Lapp/personal/habits/SettingsPage$21;
.super Ljava/lang/Object;
.implements Landroid/app/DatePickerDialog$OnDateSetListener;
.source "SettingsPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/SettingsPage;->pickDrill(Ljava/util/List;Ljava/time/LocalDate;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/SettingsPage;

.field final synthetic val$list:Ljava/util/List;

.method constructor <init>(Lapp/personal/habits/SettingsPage;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 287
    iput-object p1, p0, Lapp/personal/habits/SettingsPage$21;->this$0:Lapp/personal/habits/SettingsPage;
    iput-object p2, p0, Lapp/personal/habits/SettingsPage$21;->val$list:Ljava/util/List;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDateSet(Landroid/widget/DatePicker;III)V
  .registers 11
  .prologue
  .line 289
    add-int/lit8 v0, p3, 1
    invoke-static { p2, v0, p4 }, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;
    move-result-object v1
  .line 290
    invoke-virtual { v1 }, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;
    move-result-object v0
    sget-object v2, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    if-ne v0, v2, :L1
    move-object v0, v1
  :L0
  .line 292
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Just "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
    invoke-static { v1, v5 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    aput-object v4, v2, v3
    const/4 v3, 1
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
  .line 293
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
    invoke-static { v1, v5 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " \u2013 "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static { }, Lapp/personal/habits/Clock;->today()Ljava/time/LocalDate;
    move-result-object v5
    invoke-static { v0, v5 }, Lapp/personal/habits/U;->date(Ljava/time/LocalDate;Ljava/time/LocalDate;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    aput-object v4, v2, v3
  .line 294
    iget-object v3, p0, Lapp/personal/habits/SettingsPage$21;->this$0:Lapp/personal/habits/SettingsPage;
    invoke-static { v3 }, Lapp/personal/habits/SettingsPage;->access$000(Lapp/personal/habits/SettingsPage;)Lapp/personal/habits/MainActivity;
    move-result-object v3
    invoke-static { v3 }, Lapp/personal/habits/U;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    move-result-object v3
    const-string v4, "How long?"
    invoke-virtual { v3, v4 }, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v3
    new-instance v4, Lapp/personal/habits/SettingsPage$21$1;
    invoke-direct { v4, p0, v1, v0 }, Lapp/personal/habits/SettingsPage$21$1;-><init>(Lapp/personal/habits/SettingsPage$21;Ljava/time/LocalDate;Ljava/time/LocalDate;)V
    invoke-virtual { v3, v2, v4 }, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
  .line 300
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
  .line 301
    return-void
  :L1
  .line 291
    sget-object v0, Ljava/time/DayOfWeek;->SUNDAY:Ljava/time/DayOfWeek;
    invoke-static { v0 }, Ljava/time/temporal/TemporalAdjusters;->next(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/time/LocalDate;->with(Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDate;
    move-result-object v0
    goto :L0
.end method
