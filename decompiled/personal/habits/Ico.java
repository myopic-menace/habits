package app.personal.habits;

/* loaded from: classes.dex */
final class Ico {
    private static java.util.List<app.personal.habits.Ico.Entry> all;
    static final java.lang.String[] SUGGESTED = {"droplet", "glass-full", "bottle", "coffee", "cup", "pill", "pills", "vaccine", "heart", "heartbeat", "run", "walk", "bike", "swimming", "yoga", "barbell", "stretching", "treadmill", "trekking", "shoe", "book", "book-2", "notebook", "pencil", "brain", "school", "flask", "atom", "language", "code", "bed", "zzz", "moon", "sun", "alarm", "clock", "hourglass", "stopwatch", "calendar-check", "target", "apple", "carrot", "salad", "leaf", "egg", "milk", "fish", "meat-off", "cookie", "candy-off", "smoking-no", "beer", "device-mobile-off", "device-tv-off", "device-gamepad-2", "phone-off", "mood-smile", "pray", "sparkles", "flame", "dental", "brush", "bath", "wash", "scissors", "spray", "plant", "seedling", "flower", "tree", "cat", "paw", "dog", "home", "bucket", "vacuum-cleaner", "wash-machine", "ironing", "trash", "recycle", "shopping-cart", "basket", "cash", "coin", "pig-money", "wallet", "receipt", "briefcase", "car", "gas-station", "music", "headphones", "microphone", "piano", "palette", "camera", "puzzle", "chess", "device-gamepad", "device-desktop", "military-rank", "medal", "trophy", "star", "flag", "rocket", "shield", "first-aid-kit", "stethoscope", "thermometer", "messages", "phone", "mail", "users", "gift", "plane", "map", "mountain", "tent", "beach"};
    private static final java.util.HashMap<java.lang.String, java.lang.Integer> ids = new java.util.HashMap<>();

    static final class Entry {
        final java.lang.String category;
        final java.lang.String name;
        final java.lang.String tags;

        Entry(java.lang.String str, java.lang.String str2, java.lang.String str3) {
            this.name = str;
            this.category = str2;
            this.tags = str3;
        }
    }

    private Ico() {
    }

    static int id(android.content.Context context, java.lang.String str) {
        if (str == null || str.isEmpty()) {
            return 0;
        }
        java.lang.Integer num = ids.get(str);
        if (num == null) {
            num = java.lang.Integer.valueOf(context.getResources().getIdentifier("ti_" + str.replace('-', '_'), "drawable", context.getPackageName()));
            ids.put(str, num);
        }
        return num.intValue();
    }

    static android.graphics.drawable.Drawable get(android.content.Context context, java.lang.String str, int i) {
        android.graphics.drawable.Drawable drawable;
        int id = id(context, str);
        if (id == 0 || (drawable = context.getDrawable(id)) == null) {
            return null;
        }
        android.graphics.drawable.Drawable mutate = drawable.mutate();
        mutate.setTint(i);
        return mutate;
    }

    static android.widget.ImageView view(android.content.Context context, java.lang.String str, int i, int i2) {
        android.widget.ImageView imageView = new android.widget.ImageView(context);
        imageView.setImageDrawable(get(context, str, i));
        imageView.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
        int dp = app.personal.habits.U.dp(context, i2);
        imageView.setLayoutParams(new android.widget.LinearLayout.LayoutParams(dp, dp));
        return imageView;
    }

    static synchronized java.util.List<app.personal.habits.Ico.Entry> all(android.content.Context context) {
        java.util.List<app.personal.habits.Ico.Entry> arrayList;
        synchronized (app.personal.habits.Ico.class) {
            if (all != null) {
                arrayList = all;
            } else {
                arrayList = new java.util.ArrayList<>();
                try {
                    java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(context.getResources().openRawResource(app.personal.habits.R.raw.icons), "UTF-8"));
                    while (true) {
                        java.lang.String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        java.lang.String[] split = readLine.split("\t", -1);
                        if (split.length >= 1 && !split[0].isEmpty()) {
                            arrayList.add(new app.personal.habits.Ico.Entry(split[0], split.length > 1 ? split[1] : "", split.length > 2 ? split[2] : ""));
                        }
                    }
                    bufferedReader.close();
                } catch (java.lang.Exception e) {
                }
                all = arrayList;
            }
        }
        return arrayList;
    }

    static java.util.List<java.lang.String> search(android.content.Context context, java.lang.String str) {
        java.lang.String lowerCase = str == null ? "" : str.trim().toLowerCase(java.util.Locale.ROOT);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.HashSet hashSet = new java.util.HashSet();
        if (lowerCase.isEmpty()) {
            for (java.lang.String str2 : SUGGESTED) {
                if (id(context, str2) != 0 && hashSet.add(str2)) {
                    arrayList.add(str2);
                }
            }
            for (app.personal.habits.Ico.Entry entry : all(context)) {
                if (hashSet.add(entry.name)) {
                    arrayList.add(entry.name);
                }
            }
            return arrayList;
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        for (app.personal.habits.Ico.Entry entry2 : all(context)) {
            if (entry2.name.contains(lowerCase)) {
                if (hashSet.add(entry2.name)) {
                    arrayList.add(entry2.name);
                }
            } else if (entry2.tags.contains(lowerCase) || entry2.category.toLowerCase(java.util.Locale.ROOT).contains(lowerCase)) {
                if (hashSet.add(entry2.name)) {
                    arrayList2.add(entry2.name);
                }
            }
        }
        arrayList.addAll(arrayList2);
        return arrayList;
    }
}
