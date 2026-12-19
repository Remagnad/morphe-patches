package hc;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.lifecycle.LifecycleOwner;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import com.honeyspace.ui.common.taskScene.AppLockRepositoryEntryPoint;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13219e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f13220h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(int i6, Object obj) {
        super(0);
        this.f13219e = i6;
        this.f13220h = obj;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 7:
                androidx.recyclerview.widget.t tVar = (androidx.recyclerview.widget.t) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext((Context) tVar.f3449d), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound((Context) tVar.f3449d);
            case 8:
                oc.g gVar = (oc.g) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar.f18882a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(gVar.f18882a);
            case 9:
            default:
                vd.e eVar = (vd.e) obj;
                HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(eVar.f24526a), SingletonEntryPoint.class)).getHoneySpaceUtility();
                Context context = eVar.f24526a;
                WindowBounds windowBound = honeySpaceUtility.getWindowBound(context);
                windowBound.update(context);
                return windowBound;
            case 10:
                oc.u uVar = (oc.u) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(uVar.f18922a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(uVar.f18922a);
            case 11:
                cd.c cVar = (cd.c) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(cVar.f4519a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(cVar.f4519a);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 0:
                return HoneySharedDataKt.getState(((e) obj).f13247e, "LauncherShowing");
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                x1 x1Var = (x1) obj;
                return new u1((RunningTaskViewModel) x1Var.f13555j.getValue(), x1Var.f13552e, x1Var, x1Var.f13553h, x1Var.getHoneyScreenManager());
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                k3 k3Var = (k3) obj;
                return new v2(k3Var.d(), k3Var.f13370l, k3Var, k3Var.f13373o, k3Var.getHoneyScreenManager());
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                invoke();
                return nVar;
            case 10:
                return mo181invoke();
            case 11:
                return mo181invoke();
            case 12:
                kd.d dVar = (kd.d) obj;
                return new md.a0(dVar.f16457e, dVar.f16459i, dVar.f16458h);
            case 13:
                return mo181invoke();
            case 14:
                return mo181invoke();
            case 15:
                return mo181invoke();
            case 16:
                invoke();
                return nVar;
            case 17:
                return mo181invoke();
            case 18:
                return mo181invoke();
            case 19:
                invoke();
                return nVar;
            case 20:
                invoke();
                return nVar;
            case 21:
                return mo181invoke();
            case 22:
                return mo181invoke();
            case 23:
                Context context = ((TaskIconView) obj).getContext();
                gi.k.l(context, "context");
                return new pe.f(context);
            case 24:
                return mo181invoke();
            case 25:
                invoke();
                return nVar;
            case 26:
                invoke();
                return nVar;
            case 27:
                return ((AppLockRepositoryEntryPoint) EntryPoints.get(((TaskViewModel) obj).f7356e, AppLockRepositoryEntryPoint.class)).getAppLockRepository();
            case 28:
                return new af.g((TaskSwitcherViewModel) ((af.j) obj).f434h.getValue());
            default:
                return mo181invoke();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 4:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((i2) obj).f13332e.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((v2) obj).f13526i.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 13:
                return ((SuggestedAppsViewModel) obj).f7154e.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0);
            default:
                return ((TaskbarViewModel) obj).f7246e.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 18:
                Context context = ((DigitalWellBeing) obj).getContext();
                gi.k.l(context, "context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
            case 19:
            case 20:
            default:
                Context context2 = ((le.c) obj).f16879j.getContext();
                gi.k.l(context2, "rv.context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context2), RecentStylerEntryPoint.class)).getRecentStyler();
            case 21:
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((ie.u) obj).f14478i), RecentStylerEntryPoint.class)).getRecentStyler();
            case 22:
                LifecycleOwner lifecycleOwner = ((ie.u0) obj).f14489j;
                gi.k.k(lifecycleOwner, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((HoneyPot) lifecycleOwner).getContext()), RecentStylerEntryPoint.class)).getRecentStyler();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        StateFlow stateFlow;
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 15:
                ud.a aVar = ((NavigationBarGesturesLayout) obj).f7208v;
                if (aVar != null) {
                    TaskbarViewModel taskbarViewModel = aVar.f23799v;
                    return Integer.valueOf((taskbarViewModel == null || (stateFlow = taskbarViewModel.M) == null) ? 1 : ((Number) stateFlow.getValue()).intValue());
                }
                gi.k.Z("dataBinding");
                throw null;
            default:
                ff.b bVar = (ff.b) obj;
                return Integer.valueOf(bVar.a(R.fraction.hotseat_bar_height_ratio, bVar.f11211c));
        }
    }

    public final void invoke() {
        int i6 = this.f13219e;
        Object obj = this.f13220h;
        switch (i6) {
            case 1:
                ((HotseatCellLayout) obj).f6967q = true;
                break;
            case 2:
                super/*com.honeyspace.ui.common.entity.HoneyPot*/.onDestroy();
                break;
            case 9:
                ((oc.s) obj).c();
                break;
            case 16:
                ((xd.r0) obj).w.setConfigChanging(false);
                break;
            case 19:
                ((ie.n) obj).c();
                break;
            case 20:
                ((se.r) obj).x();
                break;
            case 25:
                TaskListViewModel taskListViewModel = (TaskListViewModel) obj;
                taskListViewModel.U.b(taskListViewModel.F);
                break;
            default:
                TaskStackChangeListeners.getInstance().unregisterTaskStackListener((ue.r0) obj);
                break;
        }
    }
}
