package u4;

import android.os.Bundle;
import com.honeyspace.sdk.source.CommonSettingsDataSource;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23632s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23632s = nVar;
        this.f23638j = "get_supplement_service_page_visibility";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        CommonSettingsDataSource commonSettingsDataSource = ((n) this.f23632s).commonSettingsSource;
        if (commonSettingsDataSource != null) {
            bundle.putBoolean("visibility", commonSettingsDataSource.getMediaPage().getValue().booleanValue());
            return bundle;
        }
        gi.k.Z("commonSettingsSource");
        throw null;
    }
}
