package gi;

import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.os.Message;
import android.os.UserHandle;
import android.widget.Toast;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.common.utils.TaskStateChecker;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f12227e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final li.b f12228h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mi.e f12229i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final GlobalSettingsDataSource f12230j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final li.c f12231k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final l f12232l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final pi.k f12233m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final b f12234n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f12235o;

    @Inject
    public a(@ApplicationContext Context context, li.b bVar, mi.e eVar, GlobalSettingsDataSource globalSettingsDataSource, li.c cVar, l lVar, pi.k kVar, b bVar2) {
        k.m(context, "context");
        k.m(bVar, "multiWindowLauncher");
        k.m(eVar, "reflectionContainer");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(cVar, "runningTaskStateChecker");
        k.m(lVar, "logger");
        k.m(kVar, "settingUtils");
        k.m(bVar2, "broadCaster");
        this.f12227e = context;
        this.f12228h = bVar;
        this.f12229i = eVar;
        this.f12230j = globalSettingsDataSource;
        this.f12231k = cVar;
        this.f12232l = lVar;
        this.f12233m = kVar;
        this.f12234n = bVar2;
        this.f12235o = "AppsEdge.Launcher";
    }

    public static Intent a(ComponentName componentName, boolean z2) {
        Intent intent = new Intent();
        String packageName = componentName.getPackageName();
        k.l(packageName, "cn.packageName");
        if (!k.d("com.samsung.android.visionintelligence", packageName)) {
            intent.setAction("android.intent.action.MAIN");
        }
        String packageName2 = componentName.getPackageName();
        k.l(packageName2, "cn.packageName");
        if (!k.d("com.samsung.android.visionintelligence", packageName2)) {
            intent.addCategory("android.intent.category.LAUNCHER");
        }
        intent.addFlags(268435456);
        intent.addFlags(2097152);
        intent.setComponent(componentName);
        if (z2 && k.d("com.google.android.youtube", componentName.getPackageName())) {
            intent.putExtra("android.intent.extra.REFERRER_NAME", "samsung.edgepanel");
        }
        return intent;
    }

    public final Intent b(AppItem appItem) {
        Intent intent = new Intent();
        LogTagBuildersKt.info(this, "getSingleItemLauncherIntent " + appItem.getComponent());
        intent.setAction("com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_COMPONENT_ITEM");
        intent.setClassName(this.f12227e, "com.samsung.app.honeyspace.edge.appsedge.app.AppLauncherService");
        intent.setFlags(268435456);
        intent.putExtra("activity_launch_component", appItem.getComponent().getComponentName().flattenToShortString());
        intent.putExtra("activity_user_id", appItem.getComponent().getUserId());
        intent.putExtra("isActivity", true);
        return intent;
    }

    public final Intent c() {
        Intent intent = new Intent();
        intent.setClassName(this.f12227e, "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings");
        intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        intent.addFlags(268435456);
        intent.putExtra("FromPanel", true);
        return intent;
    }

    public final void d(Intent intent, boolean z2, boolean z3, int i6) {
        LogTagBuildersKt.info(this, "startActivityAsUser()");
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchDisplayId(0);
        new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
        if (z3) {
            new ActivityOptionsReflection().setResumedAffordanceAnimation(activityOptionsMakeBasic);
        }
        if (z2) {
            new ActivityOptionsReflection().setForceLaunchWindowingMode(activityOptionsMakeBasic, 1);
            new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
        }
        new ContextReflection().startActivityAsUser(this.f12227e, intent, activityOptionsMakeBasic.toBundle(), UserHandle.semOf(i6));
    }

    public final void e(Context context, ComponentName componentName, int i6, int i10) {
        k.m(componentName, "cn");
        LogTagBuildersKt.info(this, "startActivityFromRecent() cn=" + componentName + ", userId=" + i6 + ", taskId=" + i10);
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        k.l(activityOptionsMakeBasic, "makeBasic()");
        new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
        if (MultiWindowUtils.INSTANCE.isMultiInstanceComponent(context, componentName)) {
            new ActivityOptionsReflection().setStartedFromWindowTypeLauncher(activityOptionsMakeBasic, true);
        }
        ContextReflection contextReflection = new ContextReflection();
        Intent intentA = a(componentName, false);
        intentA.semSetLaunchOverTargetTask(i10, false);
        contextReflection.startActivityAsUser(context, intentA, activityOptionsMakeBasic.toBundle(), UserHandle.semOf(i6));
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0208 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:108:0x01f0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:59:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:60:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:63:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:66:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:70:0x0212  */
    /* JADX WARN: Code duplicated, block: B:73:0x021e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:80:0x022c  */
    /* JADX WARN: Code duplicated, block: B:83:0x026e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:95:0x02f5  */
    public final void f(Intent intent) throws IllegalAccessException, InvocationTargetException {
        ComponentName componentNameUnflattenFromString;
        int i6;
        boolean z2;
        boolean z3;
        ComponentName componentName;
        ArrayList arrayList;
        boolean zD0;
        boolean z9;
        int i10;
        a aVar;
        Context context;
        Integer num;
        k.m(intent, "intent");
        String stringExtra = intent.getStringExtra("activity_launch_component");
        int intExtra = intent.getIntExtra("activity_user_id", hi.a.I0());
        int intExtra2 = intent.getIntExtra("activity_stage_position", -1);
        if (stringExtra == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(stringExtra)) == null) {
            return;
        }
        li.b bVar = this.f12228h;
        if (intExtra2 != -1) {
            LogTagBuildersKt.info(this, "startActivity cn=" + componentNameUnflattenFromString + ", userId=" + intExtra + " ,stagePosition=" + intExtra2);
            Intent intentA = a(componentNameUnflattenFromString, true);
            bVar.getClass();
            Message messageObtain = Message.obtain();
            messageObtain.what = 7;
            UserHandle userHandleSemOf = SemWrapper.INSTANCE.semOf(intExtra);
            li.d dVar = new li.d();
            dVar.f17123k = intentA;
            dVar.f17124l = userHandleSemOf;
            dVar.f17125m = intExtra2;
            messageObtain.setData(dVar.a());
            bVar.c(messageObtain);
            aVar = this;
            i10 = intExtra;
        } else {
            SettingsKey<Integer> system_settings_new_dex = GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX();
            GlobalSettingsDataSource globalSettingsDataSource = this.f12230j;
            Integer num2 = (Integer) globalSettingsDataSource.get(system_settings_new_dex).getValue();
            boolean z10 = num2 != null && num2.intValue() == 1;
            boolean z11 = (z10 || (num = (Integer) globalSettingsDataSource.get(ki.a.f16546g).getValue()) == null || num.intValue() != 1) ? false : true;
            TaskStateChecker taskStateChecker = TaskStateChecker.INSTANCE;
            String packageName = componentNameUnflattenFromString.getPackageName();
            k.l(packageName, "cn.packageName");
            boolean zIsShowingPackage = taskStateChecker.isShowingPackage(packageName, intExtra);
            li.c cVar = this.f12231k;
            boolean zB = cVar.b();
            MultiWindowUtils multiWindowUtils = MultiWindowUtils.INSTANCE;
            String packageName2 = componentNameUnflattenFromString.getPackageName();
            k.l(packageName2, "cn.packageName");
            Context context2 = this.f12227e;
            boolean zIsSupportMultiWindow = multiWindowUtils.isSupportMultiWindow(context2, packageName2, intExtra);
            boolean zIsMultiInstanceComponent = multiWindowUtils.isMultiInstanceComponent(context2, componentNameUnflattenFromString);
            Intent intentA2 = a(componentNameUnflattenFromString, true);
            boolean zIsKeyguardState = KeyguardManagerHelper.INSTANCE.isKeyguardState(context2);
            mi.e eVar = cVar.f17111h;
            List<ActivityManager.RunningTaskInfo> visibleTasks = eVar.b().getVisibleTasks();
            if (visibleTasks == null) {
                i6 = intExtra;
                intentA2 = intentA2;
                bVar = bVar;
                z2 = zIsMultiInstanceComponent;
                z3 = zIsKeyguardState;
                componentName = null;
                if (componentName == null) {
                    arrayList = new ArrayList();
                    Intent intentAddCategory = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME");
                    k.l(intentAddCategory, "Intent(Intent.ACTION_MAI…ory(Intent.CATEGORY_HOME)");
                    List<ResolveInfo> listQueryIntentActivities = cVar.f17110e.getPackageManager().queryIntentActivities(intentAddCategory, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    k.l(listQueryIntentActivities, "context.packageManager.q…CH_DEFAULT_ONLY\n        )");
                    for (ResolveInfo resolveInfo : listQueryIntentActivities) {
                        if (!k.d(resolveInfo.activityInfo.packageName, "com.android.settings")) {
                            arrayList.add(resolveInfo.activityInfo.packageName);
                        }
                    }
                    zD0 = nm.m.D0(arrayList, componentName != null ? componentName.getPackageName() : null);
                } else if (k.d(componentName.getClassName(), "com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity")) {
                    zD0 = false;
                } else if (k.d("com.sec.android.desktopmode.uiservice.activity.touchpad.TouchpadActivity", componentName.getClassName())) {
                    arrayList = new ArrayList();
                    Intent intentAddCategory2 = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME");
                    k.l(intentAddCategory2, "Intent(Intent.ACTION_MAI…ory(Intent.CATEGORY_HOME)");
                    List<ResolveInfo> listQueryIntentActivities2 = cVar.f17110e.getPackageManager().queryIntentActivities(intentAddCategory2, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    k.l(listQueryIntentActivities2, "context.packageManager.q…CH_DEFAULT_ONLY\n        )");
                    while (r4.hasNext()) {
                        if (!k.d(resolveInfo.activityInfo.packageName, "com.android.settings")) {
                            arrayList.add(resolveInfo.activityInfo.packageName);
                        }
                    }
                    zD0 = nm.m.D0(arrayList, componentName != null ? componentName.getPackageName() : null);
                }
                if (!zIsShowingPackage || ((z11 || !zB || z10) && !(z11 && zB && !zIsSupportMultiWindow))) {
                    z9 = false;
                } else {
                    z9 = true;
                }
                StringBuilder sb2 = new StringBuilder("startActivity cn=");
                sb2.append(componentNameUnflattenFromString);
                sb2.append(", userId=");
                i10 = i6;
                sb2.append(i10);
                sb2.append(" [isSplitMode=");
                i4.e.v(sb2, z11, ", isShowing=", zIsShowingPackage, ", isSplitShowing=");
                boolean z12 = z3;
                i4.e.v(sb2, zB, ", isKeyguard=", z12, ", isLauncherShowing=");
                i4.e.v(sb2, zD0, ", isFullWindow=", z9, ", isMultiInstance=");
                boolean z13 = z2;
                sb2.append(z13);
                sb2.append("]");
                aVar = this;
                LogTagBuildersKt.info(aVar, sb2.toString());
                if (z11 || zD0 || z12 || (zIsShowingPackage && !z13)) {
                    aVar.d(intentA2, z9, zIsShowingPackage, i10);
                } else {
                    if (!zIsSupportMultiWindow) {
                        context = context2;
                        aVar.d(intentA2, z9, zIsShowingPackage, i10);
                    } else if (cVar.a()) {
                        bVar.getClass();
                        bVar.c(li.b.b(intentA2, i10));
                    } else {
                        LogTagBuildersKt.info(aVar, "startPopupWindowAsUser");
                        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                        new ActivityOptionsReflection().setForceLaunchWindowingMode(activityOptionsMakeBasic, 5);
                        new ActivityOptionsReflection().setLaunchActivityType(activityOptionsMakeBasic, 1);
                        new ActivityOptionsReflection().setStartedFromWindowTypeLauncher(activityOptionsMakeBasic, true);
                        k.l(activityOptionsMakeBasic, "opt");
                        new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
                        activityOptionsMakeBasic.setLaunchDisplayId(0);
                        context = context2;
                        new ContextReflection().startActivityAsUser(context, a(componentNameUnflattenFromString, true), activityOptionsMakeBasic.toBundle(), UserHandle.semOf(i10));
                    }
                    Toast.makeText(context, context.getResources().getString(R.string.apps_edge_cant_use_this_app_in_multiwindow), 0).show();
                }
            } else if (visibleTasks.isEmpty()) {
                i6 = intExtra;
                intentA2 = intentA2;
                bVar = bVar;
                z2 = zIsMultiInstanceComponent;
                z3 = zIsKeyguardState;
            } else {
                Iterator it = nm.m.G0(visibleTasks).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        i6 = intExtra;
                        intentA2 = intentA2;
                        bVar = bVar;
                        z2 = zIsMultiInstanceComponent;
                        z3 = zIsKeyguardState;
                        componentName = null;
                        break;
                    }
                    intentA2 = intentA2;
                    ActivityManager.RunningTaskInfo runningTaskInfo = (ActivityManager.RunningTaskInfo) it.next();
                    bVar = bVar;
                    if (eVar.f17892j.b(runningTaskInfo) == 0) {
                        Configuration configurationA = ge.a.a(runningTaskInfo);
                        eVar.f17893k.getClass();
                        int iE = ge.a.e(configurationA);
                        mi.e eVar2 = eVar;
                        z2 = zIsMultiInstanceComponent;
                        z3 = zIsKeyguardState;
                        i6 = intExtra;
                        Object objInvoke = Class.forName("android.app.WindowConfiguration").getMethod("isAlwaysOnTop", new Class[0]).invoke(Configuration.class.getField("windowConfiguration").get(configurationA), new Object[0]);
                        if ((iE == 2 || iE == 5 || (iE == 6 && (objInvoke != null ? ((Boolean) objInvoke).booleanValue() : false))) ? false : true) {
                            componentName = runningTaskInfo.baseActivity;
                            break;
                        }
                        eVar = eVar2;
                        zIsMultiInstanceComponent = z2;
                        zIsKeyguardState = z3;
                        intExtra = i6;
                    }
                }
                if (componentName == null) {
                    arrayList = new ArrayList();
                    Intent intentAddCategory3 = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME");
                    k.l(intentAddCategory3, "Intent(Intent.ACTION_MAI…ory(Intent.CATEGORY_HOME)");
                    List<ResolveInfo> listQueryIntentActivities3 = cVar.f17110e.getPackageManager().queryIntentActivities(intentAddCategory3, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    k.l(listQueryIntentActivities3, "context.packageManager.q…CH_DEFAULT_ONLY\n        )");
                    while (r4.hasNext()) {
                        if (!k.d(resolveInfo.activityInfo.packageName, "com.android.settings")) {
                            arrayList.add(resolveInfo.activityInfo.packageName);
                        }
                    }
                    zD0 = nm.m.D0(arrayList, componentName != null ? componentName.getPackageName() : null);
                } else if (k.d(componentName.getClassName(), "com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity")) {
                    zD0 = false;
                } else if (k.d("com.sec.android.desktopmode.uiservice.activity.touchpad.TouchpadActivity", componentName.getClassName())) {
                    arrayList = new ArrayList();
                    Intent intentAddCategory4 = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME");
                    k.l(intentAddCategory4, "Intent(Intent.ACTION_MAI…ory(Intent.CATEGORY_HOME)");
                    List<ResolveInfo> listQueryIntentActivities4 = cVar.f17110e.getPackageManager().queryIntentActivities(intentAddCategory4, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    k.l(listQueryIntentActivities4, "context.packageManager.q…CH_DEFAULT_ONLY\n        )");
                    while (r4.hasNext()) {
                        if (!k.d(resolveInfo.activityInfo.packageName, "com.android.settings")) {
                            arrayList.add(resolveInfo.activityInfo.packageName);
                        }
                    }
                    zD0 = nm.m.D0(arrayList, componentName != null ? componentName.getPackageName() : null);
                }
                if (zIsShowingPackage) {
                    z9 = false;
                } else {
                    z9 = false;
                }
                StringBuilder sb3 = new StringBuilder("startActivity cn=");
                sb3.append(componentNameUnflattenFromString);
                sb3.append(", userId=");
                i10 = i6;
                sb3.append(i10);
                sb3.append(" [isSplitMode=");
                i4.e.v(sb3, z11, ", isShowing=", zIsShowingPackage, ", isSplitShowing=");
                boolean z14 = z3;
                i4.e.v(sb3, zB, ", isKeyguard=", z14, ", isLauncherShowing=");
                i4.e.v(sb3, zD0, ", isFullWindow=", z9, ", isMultiInstance=");
                boolean z15 = z2;
                sb3.append(z15);
                sb3.append("]");
                aVar = this;
                LogTagBuildersKt.info(aVar, sb3.toString());
                if (z11) {
                    aVar.d(intentA2, z9, zIsShowingPackage, i10);
                } else {
                    aVar.d(intentA2, z9, zIsShowingPackage, i10);
                }
            }
            zD0 = true;
            if (zIsShowingPackage) {
                z9 = false;
            } else {
                z9 = false;
            }
            StringBuilder sb4 = new StringBuilder("startActivity cn=");
            sb4.append(componentNameUnflattenFromString);
            sb4.append(", userId=");
            i10 = i6;
            sb4.append(i10);
            sb4.append(" [isSplitMode=");
            i4.e.v(sb4, z11, ", isShowing=", zIsShowingPackage, ", isSplitShowing=");
            boolean z16 = z3;
            i4.e.v(sb4, zB, ", isKeyguard=", z16, ", isLauncherShowing=");
            i4.e.v(sb4, zD0, ", isFullWindow=", z9, ", isMultiInstance=");
            boolean z17 = z2;
            sb4.append(z17);
            sb4.append("]");
            aVar = this;
            LogTagBuildersKt.info(aVar, sb4.toString());
            if (z11) {
                aVar.d(intentA2, z9, zIsShowingPackage, i10);
            } else {
                aVar.d(intentA2, z9, zIsShowingPackage, i10);
            }
        }
        aVar.f12232l.a(aVar.f12235o, "startComponentItem cn=" + componentNameUnflattenFromString + " ,userId=" + i10);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12235o;
    }
}
