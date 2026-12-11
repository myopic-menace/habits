package app.personal.habits;

/* loaded from: classes.dex */
final class IconPicker {
    static final java.lang.String[] EMOJI = {"💧", "🧘", "📚", "🏃", "💪", "🥗", "😴", "🦷", "💊", "🧹", "🐈", "✍️", "🎸", "🚶", "☀️", "🙏", "💰", "🧴", "🚭", "🍺", "📵", "🍬", "☕", "🎮"};

    interface Picked {
        void on(java.lang.String str, java.lang.String str2);
    }

    private IconPicker() {
    }

    static void show(final app.personal.habits.MainActivity mainActivity, final int i, final app.personal.habits.IconPicker.Picked picked) {
        android.widget.LinearLayout vbox = app.personal.habits.U.vbox(mainActivity);
        vbox.setPadding(app.personal.habits.U.dp(mainActivity, 18.0f), app.personal.habits.U.dp(mainActivity, 4.0f), app.personal.habits.U.dp(mainActivity, 18.0f), 0);
        android.widget.EditText editText = new android.widget.EditText(mainActivity);
        editText.setHint("Search 5,000+ icons (water, cat, gym…)");
        editText.setSingleLine(true);
        editText.setTextColor(app.personal.habits.Pal.TEXT);
        editText.setHintTextColor(-4273445);
        vbox.addView(editText);
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(mainActivity);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout hbox = app.personal.habits.U.hbox(mainActivity);
        final android.app.AlertDialog[] alertDialogArr = new android.app.AlertDialog[1];
        for (final java.lang.String str : EMOJI) {
            android.widget.TextView text = app.personal.habits.U.text(mainActivity, str, 22.0f, app.personal.habits.Pal.TEXT, false);
            text.setGravity(17);
            text.setLayoutParams(app.personal.habits.U.lp(app.personal.habits.U.dp(mainActivity, 42.0f), app.personal.habits.U.dp(mainActivity, 44.0f)));
            app.personal.habits.U.tap(text, new java.lang.Runnable() { // from class: app.personal.habits.IconPicker.1
                @Override // java.lang.Runnable
                public void run() {
                    app.personal.habits.IconPicker.Picked.this.on("", str);
                    if (alertDialogArr[0] != null) {
                        alertDialogArr[0].dismiss();
                    }
                }
            });
            hbox.addView(text);
        }
        horizontalScrollView.addView(hbox);
        vbox.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "Emoji"));
        vbox.addView(horizontalScrollView);
        vbox.addView(app.personal.habits.U.label(mainActivity, mainActivity.th, "Icons"));
        final java.util.ArrayList arrayList = new java.util.ArrayList(app.personal.habits.Ico.search(mainActivity, ""));
        final android.widget.GridView gridView = new android.widget.GridView(mainActivity);
        gridView.setNumColumns(6);
        gridView.setVerticalSpacing(app.personal.habits.U.dp(mainActivity, 4.0f));
        gridView.setStretchMode(2);
        gridView.setSelector(new android.graphics.drawable.ColorDrawable(0));
        final android.widget.BaseAdapter baseAdapter = new android.widget.BaseAdapter() { // from class: app.personal.habits.IconPicker.2
            @Override // android.widget.Adapter
            public int getCount() {
                return arrayList.size();
            }

            @Override // android.widget.Adapter
            public java.lang.Object getItem(int i2) {
                return arrayList.get(i2);
            }

            @Override // android.widget.Adapter
            public long getItemId(int i2) {
                return i2;
            }

            @Override // android.widget.Adapter
            public android.view.View getView(int i2, android.view.View view, android.view.ViewGroup viewGroup) {
                android.widget.ImageView imageView = view instanceof android.widget.ImageView ? (android.widget.ImageView) view : new android.widget.ImageView(mainActivity);
                int dp = app.personal.habits.U.dp(mainActivity, 10.0f);
                imageView.setPadding(dp, dp, dp, dp);
                imageView.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, app.personal.habits.U.dp(mainActivity, 48.0f)));
                imageView.setBackground(app.personal.habits.Glass.pill(mainActivity, -787540439, 701755383, 14.0f));
                imageView.setImageDrawable(app.personal.habits.Ico.get(mainActivity, (java.lang.String) arrayList.get(i2), app.personal.habits.U.lighten(i)));
                return imageView;
            }
        };
        gridView.setAdapter((android.widget.ListAdapter) baseAdapter);
        gridView.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() { // from class: app.personal.habits.IconPicker.3
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i2, long j) {
                app.personal.habits.IconPicker.Picked.this.on((java.lang.String) arrayList.get(i2), "");
                if (alertDialogArr[0] != null) {
                    alertDialogArr[0].dismiss();
                }
            }
        });
        vbox.addView(gridView, app.personal.habits.U.lp(-1, app.personal.habits.U.dp(mainActivity, 330.0f)));
        editText.addTextChangedListener(new android.text.TextWatcher() { // from class: app.personal.habits.IconPicker.4
            @Override // android.text.TextWatcher
            public void beforeTextChanged(java.lang.CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(java.lang.CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(android.text.Editable editable) {
                arrayList.clear();
                arrayList.addAll(app.personal.habits.Ico.search(mainActivity, editable.toString()));
                baseAdapter.notifyDataSetChanged();
                gridView.setSelection(0);
            }
        });
        alertDialogArr[0] = app.personal.habits.U.dialog(mainActivity).setTitle("Choose an icon").setView(vbox).setNegativeButton("Cancel", (android.content.DialogInterface.OnClickListener) null).setNeutralButton("None", new android.content.DialogInterface.OnClickListener() { // from class: app.personal.habits.IconPicker.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(android.content.DialogInterface dialogInterface, int i2) {
                app.personal.habits.IconPicker.Picked.this.on("", "");
            }
        }).create();
        alertDialogArr[0].show();
    }
}
