package app.personal.habits;

import android.app.Application;
import android.app.Dialog;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDialog;

import java.io.File;
import java.io.FileOutputStream;
import java.time.LocalDate;
import java.util.concurrent.TimeUnit;

/** Draws each main screen, a few sheets and dialogs over sample data. See shots.sh. */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 36, qualifiers = "w392dp-h850dp-xxhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class Shots {
    static final String OUT = System.getProperty("shots.out"), ONLY = System.getProperty("shots.only", "");

    static String seed(int done) {
        LocalDate t = Clock.today();
        String[][] h = {{"Read", "book", "0"}, {"Water", "droplet", "1"}, {"Walk", "walk", "0"}, {"Stretch", "yoga", "0"}, {"Vitamins", "pill", "0"}, {"Journal", "pencil", "0"}, {"No sugar", "candy-off", "0"}};
        StringBuilder sb = new StringBuilder("{\"v\":4,\"habits\":[");
        for (int i = 0; i < h.length; i++) {
            boolean water = h[i][2].equals("1");
            StringBuilder vals = new StringBuilder("{");
            for (int d = 1; d < 40; d++) if ((d * (i + 3)) % 7 != 0) vals.append("\"").append(t.minusDays(d)).append("\":").append(water ? 8 : 1).append(",");
            double today = water ? (done >= 7 ? 8 : done >= 4 ? 5 : 0) : (done >= 7 || (done >= 4 && i < 5) ? 1 : 0);
            if (i == 6) today = 0;   // an avoid habit: nothing logged means kept
            vals.append("\"").append(t).append("\":").append(today).append("}");
            sb.append(i > 0 ? "," : "").append("{\"id\":\"h").append(i).append("\",\"name\":\"").append(h[i][0]).append("\",\"icon\":\"").append(h[i][1])
              .append("\",\"color\":").append(0xFF86DCCB).append(",\"kind\":").append(water ? 1 : 0).append(",\"goal\":").append(water ? 8 : 1)
              .append(",\"unit\":\"").append(water ? "glasses" : "").append("\",\"avoid\":").append(i == 6).append(",\"tod\":").append(i < 3 ? 1 : i < 5 ? 2 : 3)
              .append(",\"created\":\"").append(t.minusDays(40)).append("\",\"values\":").append(vals).append("}");
        }
        sb.append("],\"lists\":[{\"id\":\"l1\",\"name\":\"Home\",\"color\":").append(0xFFA8E4F2).append("},{\"id\":\"l2\",\"name\":\"Errands\",\"color\":").append(0xFFB3A4E8).append("}],\"todos\":[")
          .append("{\"id\":\"t1\",\"listId\":\"l1\",\"title\":\"Call the vet\",\"due\":\"").append(t).append("\"},")
          .append("{\"id\":\"t2\",\"listId\":\"l2\",\"title\":\"Pick up parcel\",\"due\":\"").append(t).append("\",\"time\":1020},")
          .append("{\"id\":\"t3\",\"listId\":\"l1\",\"title\":\"Water the plants\",\"due\":\"").append(t).append("\",\"repeat\":\"DAILY\",\"every\":2,\"flagged\":true},")
          .append("{\"id\":\"t4\",\"listId\":\"l2\",\"title\":\"Renew passport\",\"due\":\"").append(t.plusDays(2)).append("\"},")
          .append("{\"id\":\"t5\",\"listId\":\"l1\",\"title\":\"Book the dentist\",\"due\":\"").append(t.plusDays(3)).append("\",\"notes\":\"Ask about Friday mornings\"},")
          .append("{\"id\":\"t6\",\"listId\":\"l1\",\"title\":\"Sort the bookshelf\",\"quest\":true}],\"moods\":{");
        for (int d = done > 0 ? 0 : 1; d < 20; d++) sb.append(d > (done > 0 ? 0 : 1) ? "," : "").append("\"").append(t.minusDays(d)).append("\":{\"score\":").append(2 + (d * 7) % 4).append(",\"tags\":[\"Outside\"]}");
        sb.append("},\"settings\":{\"weekStart\":\"MONDAY\"}}");
        return sb.toString();
    }

    static boolean want(String name) { return ONLY.isEmpty() || name.contains(ONLY); }

    static void idle() { Shadows.shadowOf(Looper.getMainLooper()).idleFor(1500, TimeUnit.MILLISECONDS); }

    static void shot(View root, String name) throws Exception {
        if (!want(name)) return;
        idle();
        int w = Math.round(392 * 3f), h = Math.round(850 * 3f);
        root.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, root.getLayoutParams() != null && root.getLayoutParams().height == ViewGroup.LayoutParams.WRAP_CONTENT ? View.MeasureSpec.AT_MOST : View.MeasureSpec.EXACTLY));
        root.layout(0, 0, root.getMeasuredWidth(), root.getMeasuredHeight());
        idle();
        root.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(root.getMeasuredHeight(), View.MeasureSpec.EXACTLY));
        root.layout(0, 0, root.getMeasuredWidth(), root.getMeasuredHeight());
        Bitmap b = Bitmap.createBitmap(root.getMeasuredWidth(), root.getMeasuredHeight(), Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        if (root.getBackground() == null) c.drawColor(0xFF04091A);
        root.draw(c);
        try (FileOutputStream o = new FileOutputStream(new File(OUT, name + ".png"))) { b.compress(Bitmap.CompressFormat.PNG, 100, o); }
        System.out.println("SHOT " + name + " " + b.getWidth() + "x" + b.getHeight());
    }

    static MainActivity start(int done) throws Exception {
        Application app = RuntimeEnvironment.getApplication();
        Store.save(app, Store.fromJson(seed(done)));
        Store.flush();
        ActivityController<MainActivity> c = Robolectric.buildActivity(MainActivity.class).setup();
        idle();
        return c.get();
    }

    static void dialog(String name) throws Exception {
        Dialog d = ShadowDialog.getLatestDialog();
        if (d == null) { System.out.println("SHOT " + name + " no dialog"); return; }
        idle();
        shot(d.getWindow().getDecorView(), name);
        d.dismiss();
        idle();
    }

    @Test public void screens() throws Exception {
        new File(OUT).mkdirs();
        for (int done : new int[]{4, 0, 7}) {
            MainActivity a = start(done);
            View root = a.getWindow().getDecorView();
            String s = done == 4 ? "midday" : done == 0 ? "morning" : "alldone";
            a.openTab(0); shot(root, "today-" + s);
            if (done != 4) continue;
            a.scroll.scrollTo(0, 400); shot(root, "today-scrolled");
            a.openTab(1); shot(root, "habits");
            a.openTab(2); shot(root, "todo");
            a.openTab(3); shot(root, "mind");
            a.scroll.scrollTo(0, 2400); shot(root, "mind-lower");
            a.openTab(1); a.detailId = "h1"; a.render(); shot(root, "habit-detail");
            a.detailId = null; a.settings = true; a.render(); shot(root, "settings");
            a.scroll.scrollTo(0, 2400); shot(root, "settings-lower");
            a.settings = false; a.openTab(1); a.reorder = true; a.render(); shot(root, "habits-reorder");
            a.reorder = false; a.openTab(0);
            Roll.show(a); dialog("dialog-roll");
            HabitEditor.show(a, "h1"); dialog("dialog-habit-editor");
            TodoEditor.show(a, "t5", null); dialog("dialog-todo-editor");
            Focus.show(a); dialog("dialog-focus");
            JournalSheets.history(a); dialog("sheet-history");
            MindDialogs.insights(a); dialog("dialog-insights");
            a.confirm("Delete this habit?", "Its history goes with it.", "Delete", new Runnable() { public void run() {} }); dialog("dialog-confirm");
        }
    }

    /** One widget at a size in dp, on a dark backdrop. Lists stay empty here: their rows come from a service. */
    static void widget(String name, android.widget.RemoteViews rv, int wdp, int hdp) throws Exception {
        if (!want(name)) return;
        Application app = RuntimeEnvironment.getApplication();
        android.widget.FrameLayout f = new android.widget.FrameLayout(app);
        f.setBackgroundColor(0xFF1B2440);
        f.setPadding(36, 36, 36, 36);
        View v = null;
        try {   // a size-mapped widget: pick the layout for this size, as a launcher that supports sizes does
            for (java.lang.reflect.Method m : android.widget.RemoteViews.class.getDeclaredMethods())
                if (m.getName().equals("apply") && m.getParameterCount() == 4 && m.getParameterTypes()[3] == android.util.SizeF.class) {
                    m.setAccessible(true); v = (View) m.invoke(rv, app, f, null, new android.util.SizeF(wdp, hdp)); break;
                }
        } catch (Exception e) { System.out.println("SHOT sized apply failed " + e); }
        if (v == null) v = rv.apply(app, f);
        f.addView(v, new android.widget.FrameLayout.LayoutParams(wdp * 3, hdp * 3));
        f.measure(View.MeasureSpec.makeMeasureSpec(wdp * 3 + 72, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(hdp * 3 + 72, View.MeasureSpec.EXACTLY));
        f.layout(0, 0, f.getMeasuredWidth(), f.getMeasuredHeight());
        idle();
        Bitmap b = Bitmap.createBitmap(f.getMeasuredWidth(), f.getMeasuredHeight(), Bitmap.Config.ARGB_8888);
        f.draw(new Canvas(b));
        try (FileOutputStream o = new FileOutputStream(new File(OUT, name + ".png"))) { b.compress(Bitmap.CompressFormat.PNG, 100, o); }
        System.out.println("SHOT " + name + " " + b.getWidth() + "x" + b.getHeight());
    }

    @Test public void widgets() throws Exception {
        new File(OUT).mkdirs();
        Application app = RuntimeEnvironment.getApplication();
        Store.save(app, Store.fromJson(seed(4)));
        Store.flush();
        Glass.init(app);
        for (String n : new String[]{"today", "habits", "grid", "todo"}) {
            int id = app.getResources().getIdentifier("preview_" + n, "layout", app.getPackageName());
            widget("widget-preview-" + n, new android.widget.RemoteViews(app.getPackageName(), id), 340, 220);
        }
        android.appwidget.AppWidgetManager m = android.appwidget.AppWidgetManager.getInstance(app);
        for (int pass = 0; pass < 2; pass++) {
            String tag = pass == 0 ? "" : "-glass";
            if (pass == 1) {
                android.os.Bundle o = new android.os.Bundle();
                o.putBoolean("duskfall_glass", true);
                int made = Shadows.shadowOf(m).createWidget(TodayWidgetProvider.class, app.getResources().getIdentifier("widget_today", "layout", app.getPackageName()));
                for (int id = 1; id <= 4; id++) m.updateAppWidgetOptions(id, o);
                m.updateAppWidgetOptions(made, o);
                System.out.println("SHOT flag on a placed widget: " + Dusk.glassFlag(app, made));
                widget("widget-today-placed-glass", Widgets.buildToday(app, made), 340, 220);
                System.out.println("SHOT flag read back: " + Dusk.glassFlag(app, 1));
            }
            widget("widget-today" + tag, Widgets.buildToday(app, 1), 340, 220);
            widget("widget-habits" + tag, Widgets.buildHabits(app, 2, false), 340, 220);
            widget("widget-grid" + tag, Widgets.buildHabits(app, 3, true), 340, 220);
            widget("widget-todo" + tag, Widgets.buildTodo(app, 4), 340, 220);
            widget("widget-journal" + tag, JournalWidgetProvider.build(app), 340, 150);
            if (pass == 0) {
                Store.Data d = Store.view(app);
                int n = 0;
                for (Todo t : d.todos) { if (n++ < 3) widget("widget-row-todo-" + n, TodoWidgetService.row(app, d, t, Clock.today(), true), 300, 44); }
            }
        }
    }
}
