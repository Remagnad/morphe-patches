package androidx.appcompat.widget;

import android.view.View;
import android.widget.PopupWindow;

/* JADX INFO: loaded from: classes.dex */
public abstract class t1 {
    public static int a(PopupWindow popupWindow, View view, int i6, boolean z2) {
        return popupWindow.getMaxAvailableHeight(view, i6, z2);
    }
}
