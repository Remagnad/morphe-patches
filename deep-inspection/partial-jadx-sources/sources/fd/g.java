package fd;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11053e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f11054h;

    public /* synthetic */ g(h hVar, int i6) {
        this.f11053e = i6;
        this.f11054h = hVar;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        int i17 = this.f11053e;
        h hVar = this.f11054h;
        switch (i17) {
            case 0:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                h.a(hVar, view);
                break;
            default:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                h.a(hVar, view);
                break;
        }
    }
}
