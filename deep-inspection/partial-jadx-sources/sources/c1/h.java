package c1;

import android.widget.ListView;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {
    public static boolean a(ListView listView, int i6) {
        return listView.canScrollList(i6);
    }

    public static void b(ListView listView, int i6) {
        listView.scrollListBy(i6);
    }
}
