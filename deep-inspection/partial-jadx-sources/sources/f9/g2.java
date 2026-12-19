package f9;

import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Environment;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.util.Log;
import com.samsung.android.lib.episode.EternalContract;
import java.io.File;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class g2 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10539b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f10540c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10541d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public jg.c f10542e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ServiceConnection f10543f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public CountDownLatch f10544g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10538a = com.honeyspace.ui.common.parser.a.k(Environment.getExternalStorageDirectory().getPath(), File.separator, "go_to_andromeda.test");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f10545h = 3;

    public static String a() {
        String[] strArr = Build.SUPPORTED_64_BIT_ABIS;
        gi.k.l(strArr, "SUPPORTED_64_BIT_ABIS");
        if (!(strArr.length == 0)) {
            return "64";
        }
        String[] strArr2 = Build.SUPPORTED_32_BIT_ABIS;
        gi.k.l(strArr2, "SUPPORTED_32_BIT_ABIS");
        return (strArr2.length == 0) ^ true ? "32" : "ex";
    }

    public static String b() {
        String salesCode = SemSystemProperties.getSalesCode();
        gi.k.l(salesCode, "csc");
        return salesCode.length() == 0 ? "NONE" : salesCode;
    }

    public static String d(Context context, String str) {
        gi.k.m(context, "context");
        gi.k.m(str, "defaultMCC");
        Object systemService = context.getSystemService(EternalContract.DEVICE_TYPE_PHONE);
        gi.k.k(systemService, "null cannot be cast to non-null type android.telephony.TelephonyManager");
        String simOperator = ((TelephonyManager) systemService).getSimOperator();
        if ((simOperator == null || simOperator.length() == 0) || simOperator.length() < 3) {
            return str;
        }
        String strSubstring = simOperator.substring(0, 3);
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static String e(Context context, String str) {
        gi.k.m(context, "context");
        Object systemService = context.getSystemService(EternalContract.DEVICE_TYPE_PHONE);
        gi.k.k(systemService, "null cannot be cast to non-null type android.telephony.TelephonyManager");
        String simOperator = ((TelephonyManager) systemService).getSimOperator();
        if ((simOperator == null || simOperator.length() == 0) || simOperator.length() <= 3) {
            return str;
        }
        String strSubstring = simOperator.substring(3);
        gi.k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
        return strSubstring;
    }

    public final String c(Context context) {
        boolean z2;
        String str;
        gi.k.m(context, "context");
        String strD = d(context, "");
        if (gi.k.d("460", strD) || gi.k.d("461", strD)) {
            try {
                context.getPackageManager().getPackageInfo("com.samsung.android.deviceidservice", 0);
                z2 = true;
            } catch (PackageManager.NameNotFoundException unused) {
                z2 = false;
            }
            if (z2) {
                String str2 = this.f10540c;
                if (!(str2 == null || str2.length() == 0) || this.f10541d) {
                    str = this.f10540c;
                } else {
                    this.f10544g = new CountDownLatch(1);
                    Intent intent = new Intent();
                    intent.setClassName("com.samsung.android.deviceidservice", "com.samsung.android.deviceidservice.DeviceIdService");
                    if (this.f10543f == null) {
                        this.f10543f = new f2(this, context);
                    }
                    ServiceConnection serviceConnection = this.f10543f;
                    if (serviceConnection != null) {
                        try {
                            context.bindService(intent, serviceConnection, 1);
                            CountDownLatch countDownLatch = this.f10544g;
                            if (countDownLatch != null) {
                                countDownLatch.await(this.f10545h, TimeUnit.SECONDS);
                            }
                        } catch (Exception e3) {
                            Log.d("TargetInfo", "Failed to bind to device id service. Exception: " + e3);
                            Thread.currentThread().interrupt();
                        }
                    }
                    Log.d("TargetInfo", "getDeviceIdServiceOAID return  sOaid: " + this.f10540c);
                    str = this.f10540c;
                }
                this.f10540c = str;
                if (!(str == null || str.length() == 0)) {
                    return this.f10540c;
                }
            }
        }
        String str3 = this.f10539b;
        if (str3 == null || str3.length() == 0) {
            this.f10539b = Settings.Secure.getString(context.getContentResolver(), "android_id");
        }
        return this.f10539b;
    }

    public final boolean f() {
        return new File(this.f10538a).exists();
    }
}
