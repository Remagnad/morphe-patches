package k2;

import android.content.Context;
import android.content.pm.PackageManager;
import gi.k;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f implements x1.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16039e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f16040h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f16041i;

    public f(Context context) {
        k.m(context, "context");
        this.f16039e = context;
        this.f16040h = "PackageManagerHelperImpl";
        this.f16041i = new HashMap();
    }

    public final PackageManager a(int i6, String str) {
        PackageManager packageManager;
        Context context = this.f16039e;
        HashMap map = this.f16041i;
        Integer numValueOf = Integer.valueOf(i6);
        Object obj = map.get(numValueOf);
        if (obj == null) {
            try {
                packageManager = k9.a.u(context, str, k.I(i6)).getPackageManager();
            } catch (IllegalAccessError unused) {
                packageManager = context.getPackageManager();
            } catch (InstantiationError unused2) {
                packageManager = context.getPackageManager();
            } catch (NoSuchMethodError unused3) {
                packageManager = context.getPackageManager();
            } catch (RuntimeException unused4) {
                packageManager = context.getPackageManager();
            }
            obj = packageManager;
            k.l(obj, "try {\n                va…kageManager\n            }");
            map.put(numValueOf, obj);
        }
        return (PackageManager) obj;
    }

    @Override // x1.a
    public final String getLogTag() {
        return this.f16040h;
    }
}
