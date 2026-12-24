package app.personal.habits;

import android.content.Context;
import android.content.Intent;

import java.time.LocalDate;

/** Small guards around the things that must not go wrong quietly. The smali classes call in here. */
final class Care {
    private Care() {}

    /** Which occurrence of a repeating task is on show. A tap that carries an older one came too late to count. */
    static String seen(Todo t) { return t.due + "/" + t.doneCount; }

    /**
     * Done, from a widget or a notification. Both can lag behind the app: a second tap on a row that hasn't gone yet,
     * or a reminder left over from yesterday, would finish the next occurrence too.
     */
    static LocalDate done(Context c, String id, LocalDate day, Intent from) {
        String seen = from == null ? null : from.getStringExtra("seen");
        synchronized (Store.class) {
            Todo t = Store.view(c).todo(id);
            if (t == null || (seen != null && !seen.equals(seen(t)))) return null;
            return Actions.completeTodo(c, id, day);
        }
    }
}
