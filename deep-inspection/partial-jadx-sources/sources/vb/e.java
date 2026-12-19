package vb;

import android.view.Choreographer;
import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24418e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f24419h;

    public /* synthetic */ e(h hVar, int i6) {
        this.f24418e = i6;
        this.f24419h = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f24418e;
        h hVar = this.f24419h;
        switch (i6) {
            case 0:
                k.m(hVar, "this$0");
                View view = hVar.f24432o;
                if (view != null) {
                    view.setX(0);
                    return;
                } else {
                    k.Z("contentView");
                    throw null;
                }
            case 1:
                k.m(hVar, "this$0");
                Choreographer.getInstance().postFrameCallback(hVar.f24439v);
                return;
            default:
                k.m(hVar, "this$0");
                View view2 = hVar.f24432o;
                if (view2 != null) {
                    view2.setX(0);
                    return;
                } else {
                    k.Z("contentView");
                    throw null;
                }
        }
    }
}
