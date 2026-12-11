.class Lapp/personal/habits/QuickAddBar$3;
.super Ljava/lang/Object;
.implements Landroid/widget/TextView$OnEditorActionListener;
.source "QuickAddBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lapp/personal/habits/QuickAddBar;->make(Lapp/personal/habits/MainActivity;Ljava/lang/String;Z)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$submit:Ljava/lang/Runnable;

.method constructor <init>(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 81
    iput-object p1, p0, Lapp/personal/habits/QuickAddBar$3;->val$submit:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
  .registers 5
  .prologue
  .line 83
    iget-object v0, p0, Lapp/personal/habits/QuickAddBar$3;->val$submit:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 84
    const/4 v0, 1
    return v0
.end method
