package androidx.appcompat.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class g0 {
    public static int a(View view) {
        return view.getTextAlignment();
    }

    public static int b(View view) {
        return view.getTextDirection();
    }

    public static void c(View view, int i6) {
        view.setTextAlignment(i6);
    }

    public static void d(View view, int i6) {
        view.setTextDirection(i6);
    }
}
