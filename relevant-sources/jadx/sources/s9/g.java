package s9;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.UserHandle;
import android.util.Log;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HoneySystemSource f22164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f9.f f22165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w9.i f22166d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GlobalSettingsDataSource f22167e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f22168f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22169g;

    @Inject
    public g(@ApplicationContext Context context, HoneySystemSource honeySystemSource, f9.f fVar, w9.i iVar, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(fVar, "appGridManager");
        gi.k.m(iVar, "packageIconMaker");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f22163a = context;
        this.f22164b = honeySystemSource;
        this.f22165c = fVar;
        this.f22166d = iVar;
        this.f22167e = globalSettingsDataSource;
        this.f22168f = "CardBuildContext";
        this.f22169g = 2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object a(ComponentName componentName, int i6, boolean z2, Continuation continuation) {
        f fVar;
        boolean z3;
        Context context = this.f22163a;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i10 = fVar.f22159k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                fVar.f22159k = i10 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        Object appIconAndLabel = fVar.f22157i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = fVar.f22159k;
        try {
            if (i11 == 0) {
                uh.a.l0(appIconAndLabel);
                Object systemService = context.getSystemService("launcherapps");
                gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                List<LauncherActivityInfo> activityList = ((LauncherApps) systemService).getActivityList(componentName.getPackageName(), UserHandleWrapper.INSTANCE.getUserHandle(i6));
                if (activityList != null && !activityList.isEmpty()) {
                    Iterator<T> it = activityList.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (gi.k.d(((LauncherActivityInfo) it.next()).getComponentName().getClassName(), componentName.getClassName())) {
                            z3 = true;
                            break;
                        }
                    }
                } else {
                    z3 = false;
                    break;
                }
                Context contextSemCreatePackageContextAsUser = i6 == 0 ? context : context.semCreatePackageContextAsUser(componentName.getPackageName(), 0, UserHandle.semOf(i6));
                Integer num = (Integer) this.f22167e.get(GlobalSettingKeys.INSTANCE.getCOLOR_THEME_APP_ICON()).getValue();
                boolean z9 = num != null && num.intValue() == 1;
                w9.i iVar = this.f22166d;
                if (z2 && !z9) {
                    PackageManager packageManager = contextSemCreatePackageContextAsUser.getPackageManager();
                    gi.k.l(packageManager, "contextAsUser.packageManager");
                    return iVar.e(packageManager, componentName, context.getResources().getConfiguration().densityDpi);
                }
                if (!z3) {
                    PackageManager packageManager2 = contextSemCreatePackageContextAsUser.getPackageManager();
                    gi.k.l(packageManager2, "contextAsUser.packageManager");
                    return iVar.a(componentName, packageManager2);
                }
                String packageName = componentName.getPackageName();
                gi.k.l(packageName, "componentName.packageName");
                if (hi.a.i0(packageName)) {
                    Log.i(this.f22168f, "isLiveIconApp " + componentName.getPackageName());
                    PackageManager packageManager3 = context.getPackageManager();
                    gi.k.l(packageManager3, "context.packageManager");
                    String packageName2 = componentName.getPackageName();
                    gi.k.l(packageName2, "componentName.packageName");
                    return iVar.b(packageManager3, packageName2);
                }
                ComponentKey componentKey = new ComponentKey(componentName, UserHandleWrapper.INSTANCE.getUserHandle(i6));
                IconSource iconSource = this.f22164b.getIconSource();
                fVar.f22155e = this;
                fVar.f22156h = componentName;
                fVar.f22159k = 1;
                appIconAndLabel = iconSource.getAppIconAndLabel(componentKey, false, fVar);
                if (appIconAndLabel == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ComponentName componentName2 = fVar.f22156h;
                g gVar = fVar.f22155e;
                uh.a.l0(appIconAndLabel);
            }
            return (IconAndLabel) appIconAndLabel;
        } catch (PackageManager.NameNotFoundException unused) {
            Log.i(this.f22168f, "getAppIconAndLabel: use package icon " + componentName);
            return null;
        } catch (Exception e3) {
            Log.e(this.f22168f, "getAppIconAndLabel exception : " + e3);
            return null;
        }
    }

    public final int b() {
        if (this.f22169g == 3) {
            return 1;
        }
        return this.f22163a.getResources().getInteger(R.integer.column_count_for_list_card);
    }

    public final Object c(Context context, c9.w0 w0Var, boolean z2, Continuation continuation) {
        w9.i iVar = this.f22166d;
        if (!z2) {
            return iVar.f(context, w0Var, this, continuation);
        }
        ComponentName componentName = w0Var.f4277j;
        if (componentName == null) {
            componentName = new ComponentName(w0Var.f4273f, w0Var.f4274g);
        }
        PackageManager packageManager = context.getPackageManager();
        gi.k.l(packageManager, "context.packageManager");
        return iVar.e(packageManager, componentName, context.getResources().getConfiguration().densityDpi);
    }
}
