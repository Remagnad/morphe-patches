package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends r0 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f15854l;

    public y(String str, z zVar) {
        super(str, zVar, 1);
        this.f15854l = true;
    }

    @Override // jn.r0
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof y) {
            hn.g gVar = (hn.g) obj;
            if (!(!gi.k.d(this.f15836i, gVar.a()))) {
                y yVar = (y) obj;
                if (yVar.f15854l && Arrays.equals(j(), yVar.j())) {
                    int iF = gVar.f();
                    int i6 = this.f15838k;
                    if (i6 == iF) {
                        for (int i10 = 0; i10 < i6; i10++) {
                            if (!(!gi.k.d(h(i10).a(), gVar.h(i10).a())) && !(!gi.k.d(h(i10).e(), gVar.h(i10).e()))) {
                            }
                        }
                        return true;
                    }
                }
            }
        }
        return false;
    }

    @Override // jn.r0
    public final int hashCode() {
        return super.hashCode() * 31;
    }
}
