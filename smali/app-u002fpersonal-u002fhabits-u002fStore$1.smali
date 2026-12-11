.class Lapp/personal/habits/Store$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Store.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/Store;->save(Landroid/content/Context;Lapp/personal/habits/Store$Data;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$gen:I

.field final synthetic val$p:Landroid/content/SharedPreferences;

.method constructor <init>(Landroid/content/SharedPreferences;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 272
    iput-object p1, p0, Lapp/personal/habits/Store$1;->val$p:Landroid/content/SharedPreferences;
    iput p2, p0, Lapp/personal/habits/Store$1;->val$gen:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 273
    iget-object v0, p0, Lapp/personal/habits/Store$1;->val$p:Landroid/content/SharedPreferences;
    iget v1, p0, Lapp/personal/habits/Store$1;->val$gen:I
    invoke-static { v0, v1 }, Lapp/personal/habits/Store;->access$000(Landroid/content/SharedPreferences;I)V
    return-void
.end method
