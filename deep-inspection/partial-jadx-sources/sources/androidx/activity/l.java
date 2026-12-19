package androidx.activity;

import android.view.View;
import androidx.picker.widget.u;
import y0.e0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements x0.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f656a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f657b;

    public /* synthetic */ l(int i6, Object obj) {
        this.f656a = i6;
        this.f657b = obj;
    }

    @Override // x0.a
    public final void accept(Object obj) {
        int i6 = this.f656a;
        Object obj2 = this.f657b;
        switch (i6) {
            case 0:
                ((p) obj2).c();
                break;
            case 1:
                ((View) obj2).setTouchDelegate((e0) obj);
                break;
            default:
                ((u) obj2).smoothScrollToPosition(((Integer) obj).intValue());
                break;
        }
    }
}
