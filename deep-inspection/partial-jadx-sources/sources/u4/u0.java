package u4;

import android.os.Bundle;
import com.honeyspace.common.di.HoneySpaceInfo;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23664s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23665t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f23666u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23664s = nVar;
        this.f23665t = bundle;
        this.f23638j = "home_layout_lock";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23665t;
        if (bundle == null) {
            return -4;
        }
        HoneySpaceInfo honeySpaceInfoG = ((n) this.f23664s).g();
        if (honeySpaceInfoG.isEasySpace() || honeySpaceInfoG.isDexSpace() || !bundle.containsKey("state")) {
            return -2;
        }
        this.f23666u = bundle.getBoolean("state");
        return 0;
    }

    @Override // u4.p
    public final void l() {
        BuildersKt__Builders_commonKt.launch$default(((n) this.f23664s).f23624h, null, null, new t0(this, null), 3, null);
    }
}
