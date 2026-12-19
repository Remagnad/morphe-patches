package am;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import gi.k;
import h0.e;
import java.util.concurrent.TimeUnit;
import xn.s;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f529a = TimeUnit.HOURS.toMillis(6);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f530b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f531c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Bundle f532d;

    public a(e eVar, Bundle bundle) {
        this.f530b = (Context) eVar.f12592c;
        this.f531c = eVar;
        this.f532d = bundle;
    }

    @Override // yl.b
    public final int onFinish() {
        return 0;
    }

    @Override // yl.b
    public final void run() {
        Context context = this.f530b;
        int iA = bm.a.a(context);
        if (iA == 0) {
            s.j0("Not installed DMA");
            s.j0("SetConfiguration is aborted");
            return;
        }
        boolean z2 = true;
        e eVar = this.f531c;
        if (iA == 1) {
            if (!k.D(eVar)) {
                s.j0("Invalid DiagMonConfiguration");
                s.j0("SetConfiguration is aborted");
                return;
            }
            try {
                String str = "com.sec.android.log." + ((String) eVar.f12593d);
                Bundle bundle = new Bundle();
                bundle.putString(Preferences.PREFS_KEY_DID, (String) eVar.f12596g);
                bundle.putBoolean("serviceAgreeType", eVar.f());
                bundle.putString("serviceId", str);
                context.getContentResolver().call(Uri.parse(PeopleProviderUtils.PEOPLE_PROVIDER_SCHEME + str), "service_registration", (String) null, bundle);
            } catch (Exception e3) {
                s.j0("fail to send SR obj: " + e3.getMessage());
            }
            s.M("Valid DiagMonConfiguration");
            return;
        }
        if (iA != 2) {
            s.j0("Exceptional case");
            s.j0("SetConfiguration is aborted");
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j10 = context.getSharedPreferences("diagmon_pref", 0).getLong("diagmon_timestamp", 0L);
        if ((("com.samsung.diagmonagenttest".equals(context.getPackageName()) || "com.samsung.context.sdk.sampleapp".equals(context.getPackageName())) && Build.TYPE.equals("eng")) || jCurrentTimeMillis > j10 + this.f529a) {
            String str2 = (String) eVar.f12593d;
            if (iA == 2) {
                try {
                    Bundle bundle2 = new Bundle();
                    bundle2.putString("serviceId", str2);
                    context.getContentResolver().call(bm.a.f3906b, "request_deviceid", "request_deviceid", bundle2);
                } catch (Exception unused) {
                    z2 = false;
                }
            }
            if (!z2) {
                s.j0("Authority check got failed");
                return;
            }
            SharedPreferences.Editor editorEdit = context.getSharedPreferences("diagmon_pref", 0).edit();
            editorEdit.putLong("diagmon_timestamp", jCurrentTimeMillis);
            editorEdit.apply();
            Bundle bundle3 = this.f532d;
            if (!k.E(bundle3)) {
                Log.w(bm.a.f3905a, "Invalid SR object");
                return;
            }
            try {
                s.M("Request Service Registration");
                bm.a.c(context.getContentResolver().call(bm.a.f3906b, "register_service", "registration", bundle3));
            } catch (Exception unused2) {
                s.j0("fail to send SR obj");
            }
        }
    }
}
