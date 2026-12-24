package app.personal.habits;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

/** See Checks. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 36, qualifiers = "w392dp-h850dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class LooksNarrowPhone {
    @Test public void looks() throws Exception { Checks.looks("w340dp-h700dp-xhdpi", 1f); }
}
