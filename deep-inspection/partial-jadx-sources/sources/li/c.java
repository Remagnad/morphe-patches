package li;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.res.Configuration;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.TaskInfoReflection;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.samsung.android.app.SemMultiWindowManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import mi.e;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17110e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f17111h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f17112i;

    @Inject
    public c(@ApplicationContext Context context, e eVar) {
        k.m(context, "context");
        k.m(eVar, "reflectionContainer");
        this.f17110e = context;
        this.f17111h = eVar;
        this.f17112i = "AppsEdge.RunningTask";
    }

    public final boolean a() throws IllegalAccessException {
        b();
        e eVar = this.f17111h;
        List<ActivityManager.RunningTaskInfo> visibleTasks = eVar.b().getVisibleTasks();
        if (visibleTasks == null) {
            return true;
        }
        int iSemGetMyUserId = UserHandle.semGetMyUserId();
        Iterator<ActivityManager.RunningTaskInfo> it = visibleTasks.iterator();
        boolean zC = true;
        ComponentName componentName = null;
        while (it.hasNext()) {
            ActivityManager.RunningTaskInfo next = it.next();
            if ((next != null ? next.baseActivity : null) != null && eVar.d().b(next) == 0) {
                eVar.c().getClass();
                Configuration configurationA = ge.a.a(next);
                eVar.e().getClass();
                if (ge.a.e(configurationA) == 1) {
                    ComponentName componentName2 = next.baseActivity;
                    if (componentName2 == null) {
                        componentName2 = next.topActivity;
                    }
                    componentName = componentName2;
                    eVar.d().getClass();
                    zC = ge.a.c(next);
                    iSemGetMyUserId = new TaskInfoReflection().userId(next);
                    boolean z2 = ki.d.f16552a;
                    if (zl.b.F()) {
                        break;
                    }
                    if (componentName == null || !k.d("com.samsung.android.app.dressroom", componentName.getPackageName()) || !k.d("com.samsung.android.app.dressroom.presentation.preview.EditMainActivity", componentName.getClassName())) {
                    }
                }
                continue;
            }
        }
        if (componentName == null) {
            return true;
        }
        MultiWindowUtils multiWindowUtils = MultiWindowUtils.INSTANCE;
        String packageName = componentName.getPackageName();
        k.l(packageName, "cn.packageName");
        boolean zIsSupportMultiWindow = multiWindowUtils.isSupportMultiWindow(this.f17110e, packageName, iSemGetMyUserId);
        LogTagBuildersKt.info(this, "isSplitEnable() component=" + componentName + ", isSupportResizeTask=" + zC + ", isSupportMultiWindow=" + zIsSupportMultiWindow);
        return zC && zIsSupportMultiWindow;
    }

    public final boolean b() {
        return (new SemMultiWindowManager().getMode() & 2) != 0;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17112i;
    }
}
