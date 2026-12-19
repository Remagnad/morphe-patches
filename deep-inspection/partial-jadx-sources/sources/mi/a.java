package mi;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.AbstractBaseReflection;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17874e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f17875h = "AppsEdge.ActivityManagerReflection";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f17876i;

    public a(Context context) {
        this.f17874e = context;
        loadReflection(getClass("android.app.ActivityTaskManager"));
        try {
            Object systemService = context.getSystemService(Class.forName("android.app.ActivityTaskManager"));
            k.l(systemService, "context.getSystemService(c)");
            this.f17876i = systemService;
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail get ActivityTaskManager " + e3);
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "android.app.ActivityTaskManager";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17875h;
    }
}
