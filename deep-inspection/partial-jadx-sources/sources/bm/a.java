package bm;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.util.Log;
import com.android.systemui.shared.system.QuickStepContract;
import com.samsung.context.sdk.samsunganalytics.BuildConfig;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f3905a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f3906b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static int f3907c;

    static {
        String strValueOf;
        StringBuilder sb2 = new StringBuilder("DIAGMON_SDK[");
        try {
            strValueOf = String.valueOf(BuildConfig.VERSION_CODE);
        } catch (Exception unused) {
            strValueOf = "";
        }
        f3905a = com.honeyspace.ui.common.parser.a.m(sb2, strValueOf, "]");
        f3906b = Uri.parse("content://com.sec.android.log.diagmonagent/");
        f3907c = -1;
    }

    public static int a(Context context) {
        int i6;
        if (f3907c == -1) {
            int iG = k9.a.G(context);
            if (iG < 600000000) {
                i6 = iG == 0 ? 0 : 1;
            } else {
                i6 = 2;
            }
            f3907c = i6;
            Log.i(f3905a, "DiagMonAgent type: " + f3907c);
        }
        return f3907c;
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0015 A[PHI: r2
      0x0015: PHI (r2v9 long) = (r2v2 long), (r2v3 long) binds: [B:3:0x0013, B:6:0x001c] A[DONT_GENERATE, DONT_INLINE]] */
    public static boolean b() {
        long totalSpace = (Environment.getDataDirectory().getTotalSpace() * 5) / 100;
        long j10 = QuickStepContract.SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE;
        if (totalSpace > QuickStepContract.SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE) {
            totalSpace = j10;
        } else {
            j10 = 314572800;
            if (totalSpace < 314572800) {
                totalSpace = j10;
            }
        }
        s.m("Storage size threshold : " + totalSpace + " bytes");
        long usableSpace = Environment.getDataDirectory().getUsableSpace();
        if (usableSpace >= totalSpace) {
            return false;
        }
        s.j0("insufficient storage");
        s.j0("usableSpace: " + usableSpace + ", threshold: " + totalSpace);
        return true;
    }

    public static void c(Bundle bundle) {
        try {
            String string = bundle.getString("result");
            String string2 = bundle.getString("cause");
            if (string2 == null) {
                s.M("Results : " + string);
            } else {
                s.M("Results : " + string + ", Cause : " + string2);
            }
        } catch (Exception e3) {
            Log.e(f3905a, e3.getMessage());
        }
    }
}
