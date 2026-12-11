.class Lapp/personal/habits/MindPage$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MindPage.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/MindPage;->onThisDay(Lapp/personal/habits/Store$Data;Ljava/time/LocalDate;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lapp/personal/habits/MindPage;

.field final synthetic val$b:Landroid/widget/LinearLayout;

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$today:Ljava/time/LocalDate;

.method constructor <init>(Lapp/personal/habits/MindPage;Landroid/content/SharedPreferences;Ljava/time/LocalDate;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 210
    iput-object p1, p0, Lapp/personal/habits/MindPage$8;->this$0:Lapp/personal/habits/MindPage;
    iput-object p2, p0, Lapp/personal/habits/MindPage$8;->val$p:Landroid/content/SharedPreferences;
    iput-object p3, p0, Lapp/personal/habits/MindPage$8;->val$today:Ljava/time/LocalDate;
    iput-object p4, p0, Lapp/personal/habits/MindPage$8;->val$b:Landroid/widget/LinearLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 212
    iget-object v0, p0, Lapp/personal/habits/MindPage$8;->val$p:Landroid/content/SharedPreferences;
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "otdHidden"
    iget-object v2, p0, Lapp/personal/habits/MindPage$8;->val$today:Ljava/time/LocalDate;
    invoke-virtual { v2 }, Ljava/time/LocalDate;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 213
    iget-object v0, p0, Lapp/personal/habits/MindPage$8;->val$b:Landroid/widget/LinearLayout;
    new-instance v1, Lapp/personal/habits/MindPage$8$1;
    invoke-direct { v1, p0 }, Lapp/personal/habits/MindPage$8$1;-><init>(Lapp/personal/habits/MindPage$8;)V
    invoke-static { v0, v1 }, Lapp/personal/habits/U;->collapse(Landroid/view/View;Ljava/lang/Runnable;)V
  .line 216
    return-void
.end method
