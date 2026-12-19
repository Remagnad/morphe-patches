package r9;

import com.honeyspace.ui.common.entity.HoneyPot;

/* JADX INFO: loaded from: classes.dex */
public final class h implements o9.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f21402e;

    public /* synthetic */ h(n nVar) {
        this.f21402e = nVar;
    }

    @Override // o9.g
    public HoneyPot a() {
        return this.f21402e;
    }

    public void b(int i6) {
        android.support.v4.media.e.x("onSwiped: ", i6, "SearchUI");
        n nVar = this.f21402e;
        if (nVar.k()) {
            return;
        }
        nVar.G.run();
    }
}
