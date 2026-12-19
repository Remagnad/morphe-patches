package mi;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.AbstractBaseReflection;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f17879e = "AppsEdge.IActivityManagerReflection";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f17880h;

    public c() {
        loadReflection(getClass("android.app.IActivityManager"));
        try {
            this.f17880h = ActivityManager.class.getMethod("getService", new Class[0]).invoke(null, new Object[0]);
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail get ActivityManager " + e3);
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "android.app.IActivityManager";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17879e;
    }
}
