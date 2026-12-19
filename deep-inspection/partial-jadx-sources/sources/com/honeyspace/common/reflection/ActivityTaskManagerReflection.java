package com.honeyspace.common.reflection;

import android.app.ActivityManager;
import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import nm.m;
import zn.b;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class ActivityTaskManagerReflection extends AbstractBaseReflection implements LogTag {
    private final Context context;
    public Object instance;
    private final String tag;

    @Inject
    public ActivityTaskManagerReflection(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "ActivityTaskManagerReflection";
        loadReflection(getClass(getBaseClassName()));
        try {
            Object systemService = context.getSystemService(Class.forName(getBaseClassName()));
            k.l(systemService, "context.getSystemService(c)");
            setInstance(systemService);
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail get ActivityTaskManager " + e3);
        }
    }

    private final Object getMultiTaskingBinder() {
        Object objInvokeNormalMethod = invokeNormalMethod(getService(), "getMultiTaskingBinder");
        k.l(objInvokeNormalMethod, "invokeNormalMethod(getSe… \"getMultiTaskingBinder\")");
        return objInvokeNormalMethod;
    }

    private final Object getMultiWindowManager() {
        Object objInvokeNormalMethod = invokeNormalMethod(getMultiTaskingBinder(), "get");
        k.l(objInvokeNormalMethod, "invokeNormalMethod(getMultiTaskingBinder(), \"get\")");
        return objInvokeNormalMethod;
    }

    private final Object getService() {
        Object objInvokeStaticMethod = invokeStaticMethod("getService");
        k.l(objInvokeStaticMethod, "invokeStaticMethod(\"getService\")");
        return objInvokeStaticMethod;
    }

    public final List<ActivityManager.RunningTaskInfo> getAllRunningTasks(int i6, boolean z2) {
        Object obj = b.d(getInstance()).b("getTasks", Integer.valueOf(i6), Boolean.valueOf(z2)).f26472b;
        k.l(obj, "on(instance)\n           …cents)\n            .get()");
        return m.W0((List) obj);
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public String getBaseClassName() {
        return "android.app.ActivityTaskManager";
    }

    public final Object getInstance() {
        Object obj = this.instance;
        if (obj != null) {
            return obj;
        }
        k.Z("instance");
        throw null;
    }

    public final List<ActivityManager.RunningTaskInfo> getRunningTasks(int i6, boolean z2, int i10) {
        Object obj = b.d(getInstance()).b("getTasks", Integer.valueOf(i6), Boolean.valueOf(z2)).f26472b;
        k.l(obj, "on(instance)\n           …cents)\n            .get()");
        ArrayList arrayList = new ArrayList();
        for (ActivityManager.RunningTaskInfo runningTaskInfo : (List) obj) {
            if ((RunningTaskInfoExtensionKt.getActivityType(runningTaskInfo) == 1 && RunningTaskInfoExtensionKt.getDisplayId(runningTaskInfo) == i10) || runningTaskInfo.numActivities > 0) {
                arrayList.add(runningTaskInfo);
            }
        }
        return arrayList;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void minimizeTaskById(int i6) {
        b.d(getMultiWindowManager()).b("minimizeTaskById", Integer.valueOf(i6));
    }

    public final void setInstance(Object obj) {
        k.m(obj, "<set-?>");
        this.instance = obj;
    }
}
