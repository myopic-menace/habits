package app.personal.habits;

/* loaded from: classes.dex */
final class Shortcuts {
    private Shortcuts() {
    }

    private static android.graphics.drawable.Icon icon(android.content.Context context, java.lang.String str, int i, java.lang.String str2) {
        int dp = app.personal.habits.U.dp(context, 108.0f);
        android.graphics.Bitmap createBitmap = android.graphics.Bitmap.createBitmap(dp, dp, android.graphics.Bitmap.Config.ARGB_8888);
        android.graphics.Canvas canvas = new android.graphics.Canvas(createBitmap);
        android.graphics.Paint paint = new android.graphics.Paint(1);
        paint.setColor(app.personal.habits.Pal.BASE);
        canvas.drawRect(0.0f, 0.0f, dp, dp, paint);
        paint.setColor(app.personal.habits.Ring.alpha(i, 48));
        canvas.drawCircle(dp / 2.0f, dp / 2.0f, dp * 0.3f, paint);
        if (str2 != null && !str2.isEmpty()) {
            android.graphics.Paint paint2 = new android.graphics.Paint(1);
            paint2.setTextAlign(android.graphics.Paint.Align.CENTER);
            paint2.setTextSize(dp * 0.3f);
            android.graphics.Paint.FontMetrics fontMetrics = paint2.getFontMetrics();
            canvas.drawText(str2, dp / 2.0f, (dp / 2.0f) - ((fontMetrics.descent + fontMetrics.ascent) / 2.0f), paint2);
        } else {
            android.graphics.drawable.Drawable drawable = app.personal.habits.Ico.get(context, str, app.personal.habits.U.lighten(i));
            if (drawable != null) {
                int i2 = (int) (dp * 0.3f);
                int i3 = (dp - i2) / 2;
                drawable.setBounds(i3, i3, i3 + i2, i2 + i3);
                drawable.draw(canvas);
            }
        }
        return android.graphics.drawable.Icon.createWithAdaptiveBitmap(createBitmap);
    }

    private static android.content.Intent intent(android.content.Context context) {
        return new android.content.Intent("android.intent.action.VIEW").setClass(context, app.personal.habits.MainActivity.class).addFlags(67108864);
    }

    static void update(android.content.Context context) {
        java.lang.String str;
        try {
            android.content.pm.ShortcutManager shortcutManager = (android.content.pm.ShortcutManager) context.getSystemService(android.content.pm.ShortcutManager.class);
            if (shortcutManager != null) {
                int min = java.lang.Math.min(4, shortcutManager.getMaxShortcutCountPerActivity());
                java.util.ArrayList arrayList = new java.util.ArrayList();
                arrayList.add(new android.content.pm.ShortcutInfo.Builder(context, "quick_add").setShortLabel("Add task").setLongLabel("Add a task").setIcon(icon(context, "checklist", app.personal.habits.Glass.ACCENT, null)).setIntent(intent(context).putExtra("quick", true)).setRank(0).build());
                arrayList.add(new android.content.pm.ShortcutInfo.Builder(context, "new_habit").setShortLabel("New habit").setLongLabel("Add a habit").setIcon(icon(context, "flame", app.personal.habits.Pal.VIOLET, null)).setIntent(intent(context).putExtra("add", "habit")).setRank(1).build());
                app.personal.habits.Store.Data view = app.personal.habits.Store.view(context);
                java.time.LocalDate localDate = app.personal.habits.Clock.today();
                java.util.Iterator<app.personal.habits.Habit> it = view.habits.iterator();
                int i = 2;
                while (it.hasNext()) {
                    app.personal.habits.Habit next = it.next();
                    if (arrayList.size() >= min) {
                        break;
                    }
                    if (!next.avoid && next.scheduled(localDate)) {
                        if (next.kind == 2) {
                            str = "Time ";
                        } else {
                            str = next.kind == 1 ? "Log " : "Check in ";
                        }
                        arrayList.add(new android.content.pm.ShortcutInfo.Builder(context, "habit_" + next.id).setShortLabel(next.name).setLongLabel(str + next.name).setIcon(icon(context, next.icon.isEmpty() ? "circle-check" : next.icon, next.color, next.icon.isEmpty() ? next.emoji : null)).setIntent(intent(context).putExtra("checkin", next.id)).setRank(i).build());
                        i++;
                    }
                }
                shortcutManager.setDynamicShortcuts(arrayList);
            }
        } catch (java.lang.Exception e) {
        }
    }
}
