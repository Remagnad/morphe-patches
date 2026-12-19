package hk;

import android.content.Context;
import android.telephony.TelephonyManager;
import com.samsung.android.lib.episode.EternalContract;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f13847e = hi.a.U().contains("SupportSimPermanentDisable");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static a0 f13848f = null;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String[] f13849a = {"NOT_READY", "NOT_READY"};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f13850b = {0, 0};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f13851c = {0, 0};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TelephonyManager f13852d;

    public a0(Context context) {
        this.f13852d = (TelephonyManager) context.getSystemService(EternalContract.DEVICE_TYPE_PHONE);
    }

    public static a0 a(Context context) {
        if (f13848f == null) {
            f13848f = new a0(context);
        }
        return f13848f;
    }

    public static boolean c() {
        if (k9.c.f16215p == null) {
            k9.c.f16215p = new bk.b(3);
        }
        return "PERM_DISABLED".equals(hi.a.n((String) k9.c.f16215p.f3877h));
    }

    public static boolean e() {
        return f13847e;
    }

    public final void b() {
        for (int i6 = 0; i6 < 2; i6++) {
            int[] iArr = this.f13850b;
            this.f13851c[i6] = iArr[i6];
            iArr[i6] = this.f13852d.getSimState(i6);
        }
    }

    public final boolean d() {
        for (int i6 = 0; i6 < 2; i6++) {
            int i10 = this.f13850b[i6];
            if (i10 == 2 || i10 == 3 || i10 == 7) {
                return true;
            }
        }
        return false;
    }
}
