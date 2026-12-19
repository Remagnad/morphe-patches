package g9;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.telephony.TelephonyManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.lib.episode.EternalContract;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class u extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11991e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v f11992h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u(v vVar, int i6) {
        super(0);
        this.f11991e = i6;
        this.f11992h = vVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f11991e;
        v vVar = this.f11992h;
        switch (i6) {
            case 0:
                Object systemService = vVar.f12006a.getSystemService(EternalContract.DEVICE_TYPE_PHONE);
                gi.k.k(systemService, "null cannot be cast to non-null type android.telephony.TelephonyManager");
                String networkCountryIso = ((TelephonyManager) systemService).getNetworkCountryIso();
                gi.k.l(networkCountryIso, "countryCode");
                if (networkCountryIso.length() > 0) {
                    String upperCase = networkCountryIso.toUpperCase(Locale.ROOT);
                    gi.k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
                    return upperCase;
                }
                String country = Locale.getDefault().getCountry();
                gi.k.l(country, "getDefault().country");
                Locale locale = Locale.getDefault();
                gi.k.l(locale, "getDefault()");
                String upperCase2 = country.toUpperCase(locale);
                gi.k.l(upperCase2, "this as java.lang.String).toUpperCase(locale)");
                return upperCase2;
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return vVar.f12006a.getResources().getConfiguration().getLocales().get(0);
            case 5:
                return vVar.f12006a.getResources();
            default:
                f9.c cVar = f9.c.f10450e;
                Context context = vVar.f12006a;
                gi.k.m(context, "context");
                try {
                    LogTagBuildersKt.debug(cVar, "unbind - app discovery service");
                    context.unbindService(f9.c.f10455l);
                    f9.c.f10452i = null;
                    f9.c.f10453j = 0L;
                    f9.c.f10454k = "";
                    break;
                } catch (Exception e3) {
                    LogTagBuildersKt.debug(cVar, "fail to unbindServices: " + e3);
                }
                return mm.n.f17980a;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() {
        int i6 = this.f11991e;
        v vVar = this.f11992h;
        switch (i6) {
            case 1:
                Object systemService = vVar.f12006a.getSystemService("connectivity");
                gi.k.k(systemService, "null cannot be cast to non-null type android.net.ConnectivityManager");
                ConnectivityManager connectivityManager = (ConnectivityManager) systemService;
                NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
                return Boolean.valueOf(networkCapabilities != null ? networkCapabilities.hasCapability(16) : false);
            case 2:
                mm.j jVar = f9.o.f10662a;
                return Boolean.valueOf(f9.o.d(vVar.f12006a));
            default:
                return Boolean.valueOf(v.a(vVar));
        }
    }
}
