.class public final Lapp/personal/habits/TodoList;
.super Ljava/lang/Object;
.source "TodoList.java"

.field public final static CHECKLIST:I = 1

.field public final static TASKS:I

.field public color:I

.field public id:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public sort:I

.field public type:I

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    iput v0, p0, Lapp/personal/habits/TodoList;->type:I
  .line 14
    iput v0, p0, Lapp/personal/habits/TodoList;->sort:I
  .line 17
    iput-object p1, p0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
  .line 18
    iput-object p2, p0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
  .line 19
    iput p3, p0, Lapp/personal/habits/TodoList;->color:I
  .line 20
    return-void
.end method

.method public checklist()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 30
    iget v1, p0, Lapp/personal/habits/TodoList;->type:I
    if-ne v1, v0, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public copy()Lapp/personal/habits/TodoList;
  .registers 5
  .prologue
  .line 23
    new-instance v0, Lapp/personal/habits/TodoList;
    iget-object v1, p0, Lapp/personal/habits/TodoList;->id:Ljava/lang/String;
    iget-object v2, p0, Lapp/personal/habits/TodoList;->name:Ljava/lang/String;
    iget v3, p0, Lapp/personal/habits/TodoList;->color:I
    invoke-direct { v0, v1, v2, v3 }, Lapp/personal/habits/TodoList;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
  .line 24
    iget v1, p0, Lapp/personal/habits/TodoList;->type:I
    iput v1, v0, Lapp/personal/habits/TodoList;->type:I
  .line 25
    iget v1, p0, Lapp/personal/habits/TodoList;->sort:I
    iput v1, v0, Lapp/personal/habits/TodoList;->sort:I
  .line 26
    return-object v0
.end method

.method public manual()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 34
    iget v1, p0, Lapp/personal/habits/TodoList;->type:I
    if-eq v1, v0, :L0
    iget v1, p0, Lapp/personal/habits/TodoList;->sort:I
    if-ne v1, v0, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method
