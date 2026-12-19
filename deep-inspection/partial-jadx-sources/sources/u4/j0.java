package u4;

import android.os.Bundle;
import com.sec.android.app.launcher.plugins.PluginVersions;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f23607s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(n nVar, String str, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23607s = str;
        this.f23638j = "get_plugin_version";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        String str = this.f23607s;
        if (gi.k.d(str, "HOME_HOMESTAR")) {
            bundle.putInt(str, PluginVersions.VERSION_HOMESTAR);
        } else if (gi.k.d(str, "HOME_MONETIZE")) {
            bundle.putInt(str, 0);
        }
        return bundle;
    }
}
