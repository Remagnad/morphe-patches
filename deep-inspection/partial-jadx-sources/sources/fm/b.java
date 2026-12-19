package fm;

import android.content.Context;
import android.os.Bundle;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.samsung.android.lib.episode.EternalContract;
import hk.z;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f11254g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f11248a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f11249b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f11250c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f11251d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f11252e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f11253f = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f11255h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final oc.a f11256i = q.f11307a;

    public final void a(Context context) {
        String string;
        String str = this.f11251d;
        if (!(str != null && str.startsWith("key_live"))) {
            try {
                Bundle bundle = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData;
                string = bundle != null ? bundle.getString("io.branch.sdk.BranchKey") : null;
            } catch (Exception unused) {
            }
            this.f11251d = string;
        }
        if (!(!TextUtils.isEmpty(this.f11254g))) {
            if (TextUtils.isEmpty(tm.a.f23331p)) {
                try {
                    TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService(EternalContract.DEVICE_TYPE_PHONE);
                    if (telephonyManager != null) {
                        String simCountryIso = telephonyManager.getSimCountryIso();
                        tm.a.f23331p = simCountryIso;
                        if (TextUtils.isEmpty(simCountryIso) && telephonyManager.getPhoneType() != 2) {
                            tm.a.f23331p = telephonyManager.getNetworkCountryIso();
                        }
                    }
                } catch (Exception unused2) {
                }
                if (context != null && TextUtils.isEmpty(tm.a.f23331p)) {
                    tm.a.f23331p = context.getResources().getConfiguration().getLocales().get(0).getCountry();
                }
            }
            if (TextUtils.isEmpty(tm.a.f23331p)) {
                tm.a.f23331p = "us";
            }
            String upperCase = tm.a.f23331p.toUpperCase();
            tm.a.f23331p = upperCase;
            this.f11254g = upperCase;
        }
        if (!(!TextUtils.isEmpty(this.f11250c))) {
            this.f11250c = "https://vulcan.branch.io/v1/search/";
        }
        new z(3, this).execute(new Void[0]);
        this.f11248a = System.currentTimeMillis();
    }
}
