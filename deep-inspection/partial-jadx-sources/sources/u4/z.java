package u4;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class z extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23683s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23683s = nVar;
        this.f23638j = "get_full_sync_state";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        bundle.putBoolean("state", ((n) this.f23683s).c().isCoverMainSyncEnabled());
        return bundle;
    }
}
