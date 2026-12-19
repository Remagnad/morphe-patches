package xj;

import android.os.SemSystemProperties;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f25739a = hi.a.L();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f25740b;

    static {
        boolean z2;
        String[] strArr = {"SKC", "KTC", "LUC", "KOO", "SKT", "SKO", "KTT", "KTO", "LGT", "LUO"};
        for (int i6 = 0; i6 < 10; i6++) {
            if (TextUtils.equals(strArr[i6], f25739a)) {
                z2 = true;
                f25740b = z2;
                TextUtils.equals(new String[]{"VZW"}[0], f25739a);
            }
        }
        z2 = false;
        f25740b = z2;
        TextUtils.equals(new String[]{"VZW"}[0], f25739a);
    }

    public static String a() {
        String strN = hi.a.n("persist.omc.country_code");
        if (strN != null && !"".equals(strN)) {
            return strN;
        }
        String strN2 = hi.a.n("ro.csc.country_code");
        return TextUtils.isEmpty(strN2) ? hi.a.n("ril.sales_code") : strN2;
    }

    public static String b() {
        return SemSystemProperties.get("ro.csc.countryiso_code", "");
    }
}
