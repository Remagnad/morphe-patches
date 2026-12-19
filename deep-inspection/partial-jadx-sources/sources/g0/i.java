package g0;

import h0.m;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends e implements h {

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public e[] f11419p0 = new e[4];

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f11420q0 = 0;

    public final void N(int i6, m mVar, ArrayList arrayList) {
        for (int i10 = 0; i10 < this.f11420q0; i10++) {
            e eVar = this.f11419p0[i10];
            ArrayList arrayList2 = mVar.f12618a;
            if (!arrayList2.contains(eVar)) {
                arrayList2.add(eVar);
            }
        }
        for (int i11 = 0; i11 < this.f11420q0; i11++) {
            k9.c.t(this.f11419p0[i11], i6, arrayList, mVar);
        }
    }
}
