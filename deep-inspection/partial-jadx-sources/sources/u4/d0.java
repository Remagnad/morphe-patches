package u4;

import android.os.Bundle;
import com.honeyspace.common.di.HoneySpaceInfo;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23543s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f23544t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(n nVar, String str, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23543s = nVar;
        this.f23544t = str;
        this.f23638j = "get_home_mode";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        HoneySpaceInfo honeySpaceInfoG = ((n) this.f23543s).g();
        boolean zIsEasySpace = honeySpaceInfoG.isEasySpace();
        String str = this.f23544t;
        if (zIsEasySpace) {
            bundle.putString(str, "easy_mode");
        } else if (honeySpaceInfoG.isHomeOnlySpace()) {
            bundle.putString(str, "home_only_mode");
        } else {
            bundle.putString(str, "home_apps_mode");
        }
        return bundle;
    }
}
