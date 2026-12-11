package app.personal.habits;

import android.graphics.Typeface;

/** Discovery look helpers. Headings use the phone's own font at medium weight; change display() to try another face. */
final class Disc {
    private Disc() {}

    static Typeface display() {
        return Typeface.create("sans-serif-medium", Typeface.NORMAL);
    }
}
