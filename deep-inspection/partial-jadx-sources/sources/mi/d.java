package mi;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.AbstractBaseReflection;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f17881e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f17882h;

    public d(Context context) {
        k.m(context, "context");
        this.f17881e = "AppsEdge.KeyguardManagerReflection";
        loadReflection(getClass("android.app.KeyguardManager"));
        try {
            Object systemService = context.getSystemService(Class.forName("android.app.KeyguardManager"));
            k.l(systemService, "context.getSystemService(c)");
            this.f17882h = systemService;
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail get KeyguardManager " + e3);
        }
    }

    public final boolean a(int i6) {
        Class<?>[] clsArr = {Integer.TYPE};
        Object obj = this.f17882h;
        if (obj == null) {
            k.Z("instance");
            throw null;
        }
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "isDeviceLocked", clsArr, Integer.valueOf(i6));
        if (objInvokeNormalMethod == null) {
            return true;
        }
        return ((Boolean) objInvokeNormalMethod).booleanValue();
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "android.app.KeyguardManager";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17881e;
    }
}
