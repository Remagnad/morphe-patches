package u4;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class s extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23658s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23658s = nVar;
        this.f23638j = "get_apps_button_state";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        if (((n) this.f23658s).g().isHomeOnlySpace()) {
            return -2;
        }
        return this.f23640l;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        bundle.putBoolean("state", ((n) this.f23658s).h().getAppsButton().getValue().booleanValue());
        return bundle;
    }
}
