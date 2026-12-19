package d2;

import i2.d;
import k2.f;
import kotlin.jvm.internal.k;
import l2.e;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8270e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f8271h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(b bVar, int i6) {
        super(0);
        this.f8270e = i6;
        this.f8271h = bVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f8270e;
        b bVar = this.f8271h;
        switch (i6) {
            case 0:
                return new q2.a(bVar.f8273b);
            case 1:
                d dVar = bVar.f8273b;
                gi.k.m(dVar, "factory");
                f fVar = bVar.f8272a;
                gi.k.m(fVar, "packageManagerHelper");
                return new e(dVar, fVar);
            default:
                return new q2.b((l2.d) bVar.f8274c.getValue(), (m2.e) bVar.f8275d.getValue());
        }
    }
}
