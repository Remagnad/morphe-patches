package y0;

import android.graphics.Rect;
import android.view.TouchDelegate;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends TouchDelegate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f25823a;

    public b0(Rect rect, View view) {
        super(rect, view);
        this.f25823a = view;
    }
}
