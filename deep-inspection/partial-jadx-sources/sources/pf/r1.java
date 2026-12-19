package pf;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageInstaller;
import android.os.UserHandle;
import android.widget.Toast;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import java.util.Arrays;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20250e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20251h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20252i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20252i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r1 r1Var = new r1(this.f20252i, continuation);
        r1Var.f20251h = obj;
        return r1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r1) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ce  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        WorkspaceViewModel workspaceViewModel;
        boolean z2;
        boolean z3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20250e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            Intent intent = (Intent) this.f20251h;
            Rune.Companion companion = Rune.Companion;
            boolean model_support_galaxy_store_add_shortcut_to_home = companion.getMODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME();
            WorkspaceViewModel workspaceViewModel2 = this.f20252i;
            if (!model_support_galaxy_store_add_shortcut_to_home) {
                if (!(!workspaceViewModel2.U1 && workspaceViewModel2.f7612r.getAddNewAppAutomatic().getValue().booleanValue())) {
                    return nVar;
                }
            }
            PackageInstaller.SessionInfo sessionInfo = (PackageInstaller.SessionInfo) intent.getParcelableExtra("android.content.pm.extra.SESSION", PackageInstaller.SessionInfo.class);
            Object obj2 = null;
            if (companion.getMODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME()) {
                String installerPackageName = sessionInfo != null ? sessionInfo.getInstallerPackageName() : null;
                if ((!workspaceViewModel2.U1 && workspaceViewModel2.f7612r.getAddNewAppAutomatic().getValue().booleanValue()) && ComponentConstants.INSTANCE.isEquals(ComponentConstants.PLAY_STORE, String.valueOf(installerPackageName))) {
                    z3 = false;
                } else {
                    if (workspaceViewModel2.U1) {
                        z2 = false;
                    } else {
                        GlobalSettingsDataSource globalSettingsDataSource = workspaceViewModel2.globalSettingsDataSource;
                        if (globalSettingsDataSource == null) {
                            gi.k.Z("globalSettingsDataSource");
                            throw null;
                        }
                        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_GALAXY_STORE_ADD_ICON_TO_HOME()).getValue();
                        if (num == null || num.intValue() != 0) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    }
                    if (z2 && ComponentConstants.INSTANCE.isEquals(ComponentConstants.SAMSUNG_APPS, String.valueOf(installerPackageName))) {
                        z3 = false;
                    } else {
                        z3 = true;
                    }
                }
                if (z3) {
                    return nVar;
                }
            }
            UserHandle userHandle = (UserHandle) intent.getParcelableExtra("android.intent.extra.USER", UserHandle.class);
            if (sessionInfo == null || userHandle == null) {
                LogTagBuildersKt.info(workspaceViewModel2, "onReceive() invalid intent or info : " + sessionInfo + ", user : " + userHandle);
                return nVar;
            }
            if (sessionInfo.getInstallReason() != 4) {
                LogTagBuildersKt.info(workspaceViewModel2, "onReceive() is not enabled, reason : " + sessionInfo.getInstallReason());
                return nVar;
            }
            String appPackageName = sessionInfo.getAppPackageName();
            if (appPackageName != null) {
                UserHandle user = sessionInfo.getUser();
                gi.k.l(user, "sessionInfo.user");
                if (workspaceViewModel2.n0(appPackageName, user)) {
                    LogTagBuildersKt.info(workspaceViewModel2, appPackageName.concat(" already exists on Home screen so no need to add another app"));
                    return nVar;
                }
            }
            boolean zBooleanValue = workspaceViewModel2.f7612r.getWorkspaceLock().getValue().booleanValue();
            Context context = workspaceViewModel2.f7577e;
            if (zBooleanValue) {
                String string = context.getResources().getString(R.string.home_screen_layout_is_locked);
                gi.k.l(string, "context.resources.getStr…_screen_layout_is_locked)");
                Toast.makeText(context, string, 0).show();
                return nVar;
            }
            LogTagBuildersKt.info(workspaceViewModel2, "onReceive() Session Commit: " + sessionInfo.getAppPackageName());
            Object systemService = context.getSystemService((Class<Object>) LauncherApps.class);
            gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
            List<LauncherActivityInfo> activityList = ((LauncherApps) systemService).getActivityList(null, userHandle);
            gi.k.l(activityList, "launcherApps.getActivityList(null, user)");
            for (Object obj3 : activityList) {
                if (gi.k.d(((LauncherActivityInfo) obj3).getComponentName().getPackageName(), sessionInfo.getAppPackageName())) {
                    obj2 = obj3;
                    break;
                }
            }
            LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) obj2;
            if (launcherActivityInfo != null) {
                ComponentName componentName = launcherActivityInfo.getComponentName();
                gi.k.l(componentName, "item.componentName");
                UserHandle user2 = launcherActivityInfo.getUser();
                gi.k.l(user2, "item.user");
                ComponentKey componentKey = new ComponentKey(componentName, user2);
                this.f20251h = workspaceViewModel2;
                this.f20250e = 1;
                obj = ((jf.q) workspaceViewModel2.f7588j).u(componentKey, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                workspaceViewModel = workspaceViewModel2;
            }
            return nVar;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        workspaceViewModel = (WorkspaceViewModel) this.f20251h;
        uh.a.l0(obj);
        lf.b0 b0Var = (lf.b0) obj;
        workspaceViewModel.u(b0Var);
        Context context2 = workspaceViewModel.f7577e;
        String string2 = context2.getResources().getString(R.string.shortcut_to_added_on_home_screen);
        gi.k.l(string2, "context.resources.getStr…_to_added_on_home_screen)");
        String strConcat = String.format(string2, Arrays.copyOf(new Object[]{b0Var.f16896m.getLabel().getValue()}, 1));
        gi.k.l(strConcat, "format(format, *args)");
        if (workspaceViewModel.r0()) {
            strConcat = "\u200f".concat(strConcat);
        }
        Toast.makeText(context2, strConcat, 0).show();
        workspaceViewModel.N0(b0Var.f16897n);
        return nVar;
    }
}
