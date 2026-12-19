package u4;

import android.os.Bundle;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23612s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23612s = nVar;
        this.f23638j = "get_rotation_state";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        GlobalSettingsDataSource globalSettingsDataSource = ((n) this.f23612s).globalSettingsDataSource;
        if (globalSettingsDataSource == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num = (Integer) globalSettingsDataSource.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE()).getValue();
        bundle.putBoolean("state", !(num != null && num.intValue() == 0));
        return bundle;
    }
}
