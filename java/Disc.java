package app.personal.habits;

import android.graphics.Typeface;

/** The face page titles are set in: Jost regular (Duskfall 2.1). Dusk.page sets the size and the wide capitals. */
final class Disc {
    private Disc() {}

    static Typeface display() { return Dusk.jost(400); }
}
