package u4;

import android.os.Bundle;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23582s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23583t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f23584u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23582s = nVar;
        this.f23583t = bundle;
        this.f23638j = "set_supplement_service_page_visibility";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23583t;
        if (bundle == null || !bundle.containsKey("visibility")) {
            return -4;
        }
        this.f23584u = bundle.getBoolean("visibility");
        return 0;
    }

    @Override // u4.p
    public final void l() {
        q qVar = this.f23582s;
        BuildersKt__Builders_commonKt.launch$default(((n) qVar).f23624h, null, null, new f1(qVar, this, null), 3, null);
    }
}
