package cc;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Bundle;
import android.os.RemoteException;
import cn.n;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.android.qualifiers.ApplicationContext;
import fc.o;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f4509e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RecentTaskDataSource f4510h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f4511i;

    @Inject
    public f(@ApplicationContext Context context, RecentTaskDataSource recentTaskDataSource) {
        k.m(context, "context");
        k.m(recentTaskDataSource, "recentTaskDataSource");
        this.f4509e = context;
        this.f4510h = recentTaskDataSource;
        this.f4511i = k.G(new r9.b(28, this));
    }

    public static boolean e(int i6) {
        ActivityManager.RunningTaskInfo runningTask = ActivityManagerWrapper.getInstance().getRunningTask();
        return runningTask != null && runningTask.taskId == i6;
    }

    public final ComponentName a(int i6, ComponentName componentName) {
        ComponentName componentName2 = null;
        if (componentName == null) {
            return null;
        }
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setPackage(componentName.getPackageName());
        List listSemQueryIntentActivitiesAsUser = this.f4509e.getPackageManager().semQueryIntentActivitiesAsUser(intent, 0, i6);
        k.l(listSemQueryIntentActivitiesAsUser, "context.packageManager.s… userId\n                )");
        if (!(!listSemQueryIntentActivitiesAsUser.isEmpty())) {
            return null;
        }
        if (listSemQueryIntentActivitiesAsUser.size() <= 1) {
            ActivityInfo activityInfo = ((ResolveInfo) listSemQueryIntentActivitiesAsUser.get(0)).activityInfo;
            k.l(activityInfo, "activities[0].activityInfo");
            return t5.f.l(activityInfo);
        }
        Iterator it = listSemQueryIntentActivitiesAsUser.iterator();
        while (it.hasNext()) {
            ActivityInfo activityInfo2 = ((ResolveInfo) it.next()).activityInfo;
            k.l(activityInfo2, "activity.activityInfo");
            ComponentName componentNameL = t5.f.l(activityInfo2);
            if (k.d(componentNameL, componentName)) {
                componentName2 = componentNameL;
                break;
            }
        }
        if (componentName2 != null) {
            return componentName2;
        }
        String className = componentName.getClassName();
        k.l(className, "target.className");
        int length = className.length();
        Iterator it2 = listSemQueryIntentActivitiesAsUser.iterator();
        int i10 = 0;
        while (it2.hasNext()) {
            ActivityInfo activityInfo3 = ((ResolveInfo) it2.next()).activityInfo;
            k.l(activityInfo3, "activity.activityInfo");
            ComponentName componentNameL2 = t5.f.l(activityInfo3);
            String className2 = componentNameL2.getClassName();
            k.l(className2, "cn.className");
            int length2 = className2.length() < length ? className2.length() : length;
            for (int i11 = 0; i11 < length2; i11++) {
                if (className.charAt(i11) != className2.charAt(i11) && i11 > i10) {
                    componentName2 = componentNameL2;
                    i10 = i11;
                }
            }
        }
        return componentName2;
    }

    public final ActivityManager.RunningTaskInfo b(int i6) {
        ActivityManager.RunningTaskInfo[] runningTasks;
        try {
            runningTasks = ActivityManagerWrapper.getInstance().getRunningTasks(Integer.MAX_VALUE, false, -1);
        } catch (RemoteException e3) {
            LogTagBuildersKt.errorInfo(this, "getTaskInfo Failed: " + e3);
            runningTasks = null;
        }
        if (runningTasks == null) {
            return null;
        }
        for (ActivityManager.RunningTaskInfo runningTaskInfo : runningTasks) {
            if (runningTaskInfo.taskId == i6) {
                return runningTaskInfo;
            }
        }
        return null;
    }

    public final boolean c(ComponentName componentName) {
        ApplicationInfo applicationInfo;
        Bundle bundle;
        PackageManager packageManager = this.f4509e.getPackageManager();
        if (componentName != null) {
            try {
                applicationInfo = packageManager.getActivityInfo(componentName, 128).applicationInfo;
            } catch (PackageManager.NameNotFoundException e3) {
                e3.printStackTrace();
                return false;
            } catch (NullPointerException unused) {
                LogTagBuildersKt.errorInfo(this, "isMultiInstanceSupported occur NullPointerException!! cName=" + componentName);
                return false;
            }
        } else {
            applicationInfo = null;
        }
        if (applicationInfo == null || (bundle = applicationInfo.metaData) == null) {
            return false;
        }
        return bundle.getBoolean("com.samsung.android.dex.multiinstance.enable", false);
    }

    public final boolean d(int i6) {
        ActivityManager.RunningTaskInfo runningTaskInfoB = b(i6);
        Boolean bool = runningTaskInfoB != null ? (Boolean) zn.b.d(runningTaskInfoB).b("isSplitScreen", new Object[0]).f26472b : null;
        if (bool == null) {
            return false;
        }
        return bool.booleanValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(Continuation continuation) {
        e eVar;
        ArrayList arrayList;
        Object recentTaskData$default;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f4508k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f4508k = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object obj = eVar.f4506i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f4508k;
        if (i10 == 0) {
            uh.a.l0(obj);
            arrayList = new ArrayList();
            eVar.f4504e = this;
            eVar.f4505h = arrayList;
            eVar.f4508k = 1;
            recentTaskData$default = RecentTaskDataSource.DefaultImpls.getRecentTaskData$default(this.f4510h, false, eVar, 1, null);
            if (recentTaskData$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ArrayList arrayList2 = eVar.f4505h;
            f fVar = eVar.f4504e;
            uh.a.l0(obj);
            arrayList = arrayList2;
            this = fVar;
            recentTaskData$default = obj;
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : (Iterable) recentTaskData$default) {
            if (((GroupedRecentTaskInfo) obj2).getType() == 2) {
                arrayList3.add(obj2);
            }
        }
        List<GroupTask> listConvertTaskList = GroupTask.Companion.convertTaskList(arrayList3, this.f4509e);
        ArrayList arrayList4 = new ArrayList(n.u0(listConvertTaskList, 10));
        for (GroupTask groupTask : listConvertTaskList) {
            ArrayList arrayList5 = new ArrayList();
            arrayList5.addAll(groupTask.getTasks());
            arrayList4.add(new o(arrayList5, groupTask.getSplitBounds()));
        }
        arrayList.addAll(arrayList4);
        return arrayList;
    }

    public final void g(int i6) {
        boolean zSemRemoveTask;
        Object systemService = this.f4509e.getSystemService("activity");
        k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
        ActivityManager activityManager = (ActivityManager) systemService;
        if (i6 > 0) {
            zSemRemoveTask = activityManager.semRemoveTask(i6, 20);
            LogTagBuildersKt.info(this, "removeTask, call semRemoveTask taskId =" + i6 + " result =" + zSemRemoveTask);
        } else {
            zSemRemoveTask = false;
        }
        if (zSemRemoveTask) {
            return;
        }
        LogTagBuildersKt.info(this, "removeTask, cannot find this taskId =" + i6);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "TaskUtilities";
    }
}
