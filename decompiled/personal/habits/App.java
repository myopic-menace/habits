package app.personal.habits;

/* loaded from: classes.dex */
public class App extends android.app.Application {
    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        try {
            app.personal.habits.Glass.init(this);
        } catch (java.lang.RuntimeException e) {
        }
    }
}
