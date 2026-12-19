package f9;

import android.app.SemActivityTaskManager;
import android.os.SemSystemProperties;

/* JADX INFO: loaded from: classes.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final n f10651h = new n(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final n f10652i = new n(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final n f10653j = new n(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final n f10654k = new n(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final n f10655l = new n(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final n f10656m = new n(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10657e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(int i6) {
        super(0);
        this.f10657e = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f10657e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            default:
                SemActivityTaskManager semActivityTaskManager = SemActivityTaskManager.getInstance();
                gi.k.l(semActivityTaskManager, "getInstance()");
                return semActivityTaskManager;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() {
        switch (this.f10657e) {
            case 0:
                return Boolean.valueOf(dn.n.k0("China", SemSystemProperties.get("ro.csc.country_code"), true));
            case 1:
                return Boolean.valueOf(dn.n.k0("India", SemSystemProperties.get("ro.csc.country_code"), true));
            case 2:
                return Boolean.valueOf(dn.n.k0("Korea", SemSystemProperties.get("ro.csc.country_code"), true));
            case 3:
                String str = SemSystemProperties.get("ro.product.name");
                gi.k.l(str, "get(\"ro.product.name\")");
                return Boolean.valueOf(dn.n.h0(str, "gta7lite", true));
            default:
                return Boolean.valueOf(dn.n.k0("US", SemSystemProperties.get("ro.csc.countryiso_code"), true));
        }
    }
}
