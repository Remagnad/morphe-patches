package f6;

import android.view.View;
import java.util.WeakHashMap;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f10369a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10370b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10371c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f10372d;

    public n(View view) {
        this.f10369a = view;
    }

    public final void a() {
        int i6 = this.f10372d;
        View view = this.f10369a;
        int top = i6 - (view.getTop() - this.f10370b);
        WeakHashMap weakHashMap = y0.f25901a;
        view.offsetTopAndBottom(top);
        view.offsetLeftAndRight(0 - (view.getLeft() - this.f10371c));
    }

    public final boolean b(int i6) {
        if (this.f10372d == i6) {
            return false;
        }
        this.f10372d = i6;
        a();
        return true;
    }
}
