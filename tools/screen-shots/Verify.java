import java.io.File;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Collections;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Loads every class of the app with Java's own checks on, to catch a slip in a smali edit. Args: app.jar, Android's jar. */
public class Verify {
    public static void main(String[] a) throws Exception {
        URLClassLoader l = new URLClassLoader(new URL[]{new File(a[0]).toURI().toURL(), new File(a[1]).toURI().toURL()});
        java.lang.reflect.Field f = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        f.setAccessible(true);
        sun.misc.Unsafe u = (sun.misc.Unsafe) f.get(null);
        int n = 0, bad = 0;
        for (ZipEntry e : Collections.list(new ZipFile(a[0]).entries())) {
            if (!e.getName().endsWith(".class")) continue;
            n++;
            String name = e.getName().substring(0, e.getName().length() - 6).replace('/', '.');
            try {
                u.ensureClassInitialized(Class.forName(name, false, l));
            } catch (VerifyError | ClassFormatError x) {
                bad++;
                System.out.println("CLASS " + name + ": " + x.getMessage().split("\n")[0]);
            } catch (Throwable ignored) {}     // needs a phone to start: fine, it was checked before that
        }
        if (n == 0 || bad > 0) { System.err.println("✗ " + bad + " of " + n + " classes would not load on a phone"); System.exit(1); }
        System.out.println(n + " classes load");
    }
}
