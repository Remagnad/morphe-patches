package g0;

import java.util.ArrayList;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public abstract class j extends e {

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public ArrayList f11421p0 = new ArrayList();

    @Override // g0.e
    public void A() {
        this.f11421p0.clear();
        super.A();
    }

    @Override // g0.e
    public final void C(h0 h0Var) {
        super.C(h0Var);
        int size = this.f11421p0.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((e) this.f11421p0.get(i6)).C(h0Var);
        }
    }

    public abstract void N();
}
