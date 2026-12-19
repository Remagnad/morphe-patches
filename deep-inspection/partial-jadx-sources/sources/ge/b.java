package ge;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.os.SemSystemProperties;
import android.os.UserHandle;
import android.provider.Settings;
import android.widget.Toast;
import com.android.systemui.shared.launcher.ActivityManagerCompat;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.samsung.android.app.SemAppLockManager;
import com.samsung.android.feature.SemCscFeature;
import com.samsung.android.knox.SemPersonaManager;
import com.samsung.android.sdhms.SemAppRestrictionManager;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f12119a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final SemCscFeature f12120b;

    static {
        String str = SemSystemProperties.get("ro.build.flavor");
        k.l(str, "get(\"ro.build.flavor\")");
        f12119a = str;
        f12120b = SemCscFeature.getInstance();
    }

    public static final void a(String str) {
        LogTagBuildersKt.info(new a(0), str);
    }

    public static final boolean b(Task task) {
        try {
            return (task.key.baseIntent.getFlags() & AppTransitionParams.TransitionParams.FLAG_GESTURE) == 8388608;
        } catch (NullPointerException e3) {
            a("isExcludeFromRecents. task has null : " + e3);
            return false;
        }
    }

    public static final boolean c(Task task, Context context, boolean z2) {
        boolean z3;
        List restrictedList;
        k.m(task, "<this>");
        k.m(context, "context");
        Task.TaskKey taskKey = task.key;
        if (taskKey == null) {
            a("isLockAvailable = false : null task");
            return false;
        }
        int i6 = taskKey.f4893id;
        if (b(task)) {
            a("isLockAvailable = false : Exclude from recents, taskId = " + i6);
            return false;
        }
        if (!z2) {
            a("isLockAvailable = true : DrzLock is disabled, taskId = " + i6);
            return true;
        }
        ActivityInfo activityInfo = PackageManagerWrapper.getInstance().getActivityInfo(task.getTopComponent(), task.key.userId);
        if (!(activityInfo == null || (activityInfo.flags & AppTransitionParams.TransitionParams.FLAG_CROP) == 0) || ActivityManagerWrapper.getInstance().getAutoRemoveRecents(task.key.f4893id)) {
            a("isLockAvailable = false : AutoRemove from recents, taskId = " + i6);
            return false;
        }
        if (task.key.getPackageName() != null && (restrictedList = new SemAppRestrictionManager(context).getRestrictedList(0)) != null && !restrictedList.isEmpty()) {
            Iterator it = restrictedList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z3 = false;
                    break;
                }
                SemAppRestrictionManager.AppRestrictionInfo appRestrictionInfo = (SemAppRestrictionManager.AppRestrictionInfo) it.next();
                if (k.d(task.key.getPackageName(), appRestrictionInfo.getPackageName()) && task.key.userId == UserHandle.semGetUserId(appRestrictionInfo.getUid())) {
                    z3 = true;
                    break;
                }
            }
        } else {
            z3 = false;
            break;
        }
        if (z3) {
            a("isLockAvailable = false : Restricted Package, taskId = " + i6);
            return false;
        }
        a("isLockAvailable = true, taskId = " + i6);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x00f4  */
    public static final boolean d(Task task, Context context, um.a aVar) {
        boolean z2;
        k.m(task, "<this>");
        k.m(context, "context");
        String str = f12119a;
        if (n.F0(str, "a02") && !n.F0(str, "a02q")) {
            a("A022 device not support");
            return false;
        }
        if (!ActivityManagerCompat.deviceSupportsMultiWindow(context)) {
            a("device not support");
            return false;
        }
        if ((n.h0(str, "winner", false) || n.h0(str, "zodiac", false)) && (context.getResources().getConfiguration().semDisplayDeviceType == 5)) {
            a("isFrontDisplay");
            return false;
        }
        if (!ActivityManagerCompat.supportsMultiWindow(context) && !tm.a.W()) {
            a("multi window not supported at this time");
            return false;
        }
        Task.TaskKey taskKey = task.key;
        Object obj = taskKey;
        if (taskKey == null) {
            if (taskKey == null) {
                obj = "null";
            }
            a("invalid task : [" + obj + "] " + task.title);
            return false;
        }
        if (!taskKey.originallySupportedSplitScreen) {
            a("UnSupported multiple view, task: " + task.getTopComponent());
            if (aVar != null) {
                aVar.mo181invoke();
            }
            return false;
        }
        if ((taskKey.baseIntent.getFlags() & 1073741824) == 0) {
            if (task.topActivity == null) {
                a("no topActivity : " + task);
            } else {
                try {
                    ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(task.topActivity, 0);
                    k.l(activityInfo, "{\n        context.packag…nfo(topActivity, 0)\n    }");
                    if ((activityInfo.flags & 128) != 0) {
                        z2 = true;
                    }
                } catch (PackageManager.NameNotFoundException unused) {
                    a("invalid activity info : " + task);
                }
            }
            z2 = false;
        } else {
            z2 = true;
        }
        if (!z2) {
            return true;
        }
        a("noHistory");
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0060  */
    /* JADX WARN: Code duplicated, block: B:50:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:52:0x00cf  */
    public static final void e(Context context, Task task, TaskListViewModel taskListViewModel) {
        boolean z2;
        boolean z3;
        boolean z9;
        List packageList;
        k.m(task, "<this>");
        k.m(context, "context");
        k.m(taskListViewModel, "taskListVm");
        String packageName = null;
        if (task.key.windowingMode == 5) {
            if (!ActivityManagerWrapper.getInstance().startActivityFromRecents(task.key, ActivityOptionsCompat.makeCustomAnimation(context, 0, 0, null, null))) {
                return;
            } else {
                TaskListViewModel.r(taskListViewModel, 0, 3);
            }
        }
        SemCscFeature semCscFeature = f12120b;
        String string = semCscFeature.getString("CscFeature_SmartManager_ConfigSubFeatures", "");
        k.l(string, "semCscFeature.getString(…r_ConfigSubFeatures\", \"\")");
        if (n.h0(string, "applock", false)) {
            z2 = true;
        } else {
            String string2 = semCscFeature.getString("CscFeature_Common_ConfigYuva", "");
            k.l(string2, "semCscFeature.getString(…e_Common_ConfigYuva\", \"\")");
            if (n.h0(string2, "sprotect", false)) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            Task.TaskKey taskKey = task.key;
            if (taskKey != null) {
                ComponentName componentName = task.topActivity;
                if (componentName != null) {
                    packageName = componentName.getPackageName();
                } else {
                    Intent intent = taskKey.baseIntent;
                    if (intent != null && intent.getComponent() != null) {
                        ComponentName component = task.key.baseIntent.getComponent();
                        k.j(component);
                        packageName = component.getPackageName();
                    }
                }
                if (packageName != null) {
                    int i6 = task.key.userId;
                    if (Settings.Secure.getInt(context.getContentResolver(), "app_lock_enabled", 0) == 1) {
                        SemAppLockManager semAppLockManager = new SemAppLockManager(context);
                        if (!((semAppLockManager.isAppLockEnabled() && (packageList = semAppLockManager.getPackageList()) != null) ? packageList.contains(packageName) : false) || SemPersonaManager.isKnoxId(i6) || SemWrapper.INSTANCE.isDualAppId(i6)) {
                            z9 = false;
                        } else {
                            z9 = true;
                        }
                    } else {
                        z9 = false;
                    }
                    z3 = z9;
                }
            }
            if (z3) {
                Toast.makeText(context, context.getString(R.string.task_option_pin_window_disable_toast), 0).show();
                return;
            }
        }
        taskListViewModel.s(task.key.f4893id, b(task), task.titleDescription);
    }
}
