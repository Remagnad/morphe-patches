package u4;

import android.os.Bundle;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneySpaceInfo;

/* JADX INFO: loaded from: classes.dex */
public final class h1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23590s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23591t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f23592u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23590s = nVar;
        this.f23591t = bundle;
        this.f23638j = "switch_home_mode";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        boolean z2;
        Bundle bundle = this.f23591t;
        if (bundle == null) {
            return -4;
        }
        HoneySpaceInfo honeySpaceInfoG = ((n) this.f23590s).g();
        if (honeySpaceInfoG.isEasySpace() || honeySpaceInfoG.isDexSpace()) {
            return -2;
        }
        String string = bundle.getString("home_mode");
        if (string == null) {
            string = "";
        }
        if (gi.k.d("home_only_mode", string) && !honeySpaceInfoG.isHomeOnlySpace()) {
            z2 = true;
        } else {
            if (!gi.k.d("home_apps_mode", string) || !honeySpaceInfoG.isHomeOnlySpace()) {
                return -4;
            }
            z2 = false;
        }
        this.f23592u = z2;
        return 0;
    }

    @Override // u4.p
    public final void l() {
        ((n) this.f23590s).f23623e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, this.f23592u ? HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME : HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME).apply();
    }
}
