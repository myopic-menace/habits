package app.personal.habits;

/* loaded from: classes.dex */
public final class TodoList {
    public static final int CHECKLIST = 1;
    public static final int TASKS = 0;
    public int color;
    public java.lang.String id;
    public java.lang.String name;
    public int type = 0;
    public int sort = 0;

    public TodoList(java.lang.String str, java.lang.String str2, int i) {
        this.id = str;
        this.name = str2;
        this.color = i;
    }

    public app.personal.habits.TodoList copy() {
        app.personal.habits.TodoList todoList = new app.personal.habits.TodoList(this.id, this.name, this.color);
        todoList.type = this.type;
        todoList.sort = this.sort;
        return todoList;
    }

    public boolean checklist() {
        return this.type == 1;
    }

    public boolean manual() {
        return this.type == 1 || this.sort == 1;
    }
}
