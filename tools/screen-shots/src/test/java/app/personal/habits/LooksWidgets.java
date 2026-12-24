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
public class LooksWidgets {
    @Test public void looks() throws Exception { Checks.found.clear(); Checks.widgets(1f); Checks.widgets(1.3f); Checks.widgets(1.6f); Checks.report(); }
}
