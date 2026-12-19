package u4;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class u extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23663s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23663s = nVar;
        this.f23638j = "get_apps_sort_type";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        bundle.putString("mode", ((n) this.f23663s).h().getApplistSortType().getValue());
        LogTagBuildersKt.info(this, "get_apps_sort_type - " + bundle.getInt("mode"));
        return bundle;
    }
}
