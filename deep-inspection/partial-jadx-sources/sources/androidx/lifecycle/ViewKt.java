package androidx.lifecycle;

import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ViewKt {
    public static final LifecycleOwner findViewTreeLifecycleOwner(View view) {
        k.m(view, "<this>");
        return ViewTreeLifecycleOwner.get(view);
    }
}
