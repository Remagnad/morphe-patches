package androidx.lifecycle;

import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ViewTreeViewModelKt {
    public static final ViewModelStoreOwner findViewTreeViewModelStoreOwner(View view) {
        k.m(view, "<this>");
        return ViewTreeViewModelStoreOwner.get(view);
    }
}
