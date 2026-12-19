package bk;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Binder;
import android.os.IBinder;
import android.os.UserHandle;
import android.support.v4.media.e;
import com.honeyspace.common.reflection.AbstractBaseReflection;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends AbstractBaseReflection {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3876e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f3877h;

    public /* synthetic */ b(int i6) {
        this.f3876e = i6;
    }

    public final Context a(int i6, Object obj, String str) {
        Class<?> cls = Integer.TYPE;
        Class<?>[] clsArr = {cls};
        if (((a) this.f3877h) == null) {
            this.f3877h = new a((Object) null);
        }
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "createPackageContextAsUser", new Class[]{String.class, cls, UserHandle.class}, str, 3, ((a) this.f3877h).createInstance(clsArr, Integer.valueOf(i6)));
        if (objInvokeNormalMethod != null) {
            return (Context) objInvokeNormalMethod;
        }
        return null;
    }

    public final ApplicationInfo b(String str, int i6) {
        Object objInvokeNormalMethod;
        if (((a) this.f3877h) == null) {
            this.f3877h = new a((e) null);
        }
        Object objInvokeStaticMethod = ((a) this.f3877h).invokeStaticMethod("getPackageManager");
        if (objInvokeStaticMethod == null || (objInvokeNormalMethod = invokeNormalMethod(objInvokeStaticMethod, "getApplicationInfo", new Class[]{String.class, Long.TYPE, Integer.TYPE}, str, 0L, Integer.valueOf(i6))) == null) {
            return null;
        }
        return (ApplicationInfo) objInvokeNormalMethod;
    }

    public final Object c(Context context, String str) {
        Object objInvokeNormalMethod = invokeNormalMethod(context, "getSystemService", new Class[]{String.class}, str);
        if (objInvokeNormalMethod != null) {
            return objInvokeNormalMethod;
        }
        return null;
    }

    public final int d(Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "getUserId");
        if (objInvokeNormalMethod != null) {
            return ((Integer) objInvokeNormalMethod).intValue();
        }
        return 0;
    }

    public final void e(Binder binder, int i6, boolean z2) {
        Object objInvokeStaticMethod = invokeStaticMethod("getDefault");
        if (objInvokeStaticMethod != null) {
            if (((a) this.f3877h) == null) {
                this.f3877h = new a();
            }
            a aVar = (a) this.f3877h;
            aVar.getClass();
            aVar.invokeNormalMethod(objInvokeStaticMethod, "setProcessImportant", new Class[]{IBinder.class, Integer.TYPE, Boolean.TYPE, String.class}, binder, Integer.valueOf(i6), Boolean.valueOf(z2), "CocktailBarService");
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        switch (this.f3876e) {
            case 0:
                return "android.app.ActivityManagerNative";
            case 1:
                return "android.content.Context";
            case 2:
                return "android.content.pm.IPackageManager";
            case 3:
                return "com.android.internal.telephony.TelephonyProperties";
            default:
                return "android.view.IWindowManager";
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final void loadStaticFields() {
        switch (this.f3876e) {
            case 3:
                this.f3877h = getStringStaticValue("PROPERTY_SIM_STATE", "gsm.sim.state");
                break;
            default:
                super.loadStaticFields();
                break;
        }
    }

    public b() {
        this.f3876e = 2;
        this.f3877h = null;
    }

    public b(Object obj) {
        this.f3876e = 4;
        this.f3877h = obj;
    }
}
