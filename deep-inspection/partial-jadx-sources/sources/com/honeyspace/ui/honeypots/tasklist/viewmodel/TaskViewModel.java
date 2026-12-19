package com.honeyspace.ui.honeypots.tasklist.viewmodel;

import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.text.TextUtils;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import ce.i;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import fe.a;
import fe.c;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.regex.Pattern;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.j;
import q4.e;
import sf.b;
import ue.a1;
import ue.b1;
import ue.d1;
import ue.f1;
import ue.w0;
import ue.x0;
import ue.y0;
import ue.z0;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7356e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f7357h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f7358i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySystemController f7359j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineDispatcher f7360k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineDispatcher f7361l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CoroutineDispatcher f7362m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final b f7363n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final OverviewEventHandler f7364o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HoneySharedData f7365p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HoneyScreenManager f7366q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final RecentStyler f7367r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f7368s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final j f7369t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f7370u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f7371v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final CopyOnWriteArrayList f7372x;

    @Inject
    public TaskViewModel(@ApplicationContext Context context, c cVar, a aVar, HoneySystemController honeySystemController, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineDispatcher coroutineDispatcher3, b bVar, OverviewEventHandler overviewEventHandler, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, RecentStyler recentStyler) {
        k.m(context, "context");
        k.m(cVar, "taskDataRepository");
        k.m(aVar, "digitalWellBeingRepository");
        k.m(honeySystemController, "systemController");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(coroutineDispatcher2, "defaultDispatcher");
        k.m(coroutineDispatcher3, "transitionDispatcher");
        k.m(bVar, "subViewsFullscreenProgress");
        k.m(overviewEventHandler, "overviewEventHandler");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(recentStyler, "styler");
        this.f7356e = context;
        this.f7357h = cVar;
        this.f7358i = aVar;
        this.f7359j = honeySystemController;
        this.f7360k = coroutineDispatcher;
        this.f7361l = coroutineDispatcher2;
        this.f7362m = coroutineDispatcher3;
        this.f7363n = bVar;
        this.f7364o = overviewEventHandler;
        this.f7365p = honeySharedData;
        this.f7366q = honeyScreenManager;
        this.f7367r = recentStyler;
        this.f7368s = "TaskViewModel";
        this.f7369t = k.G(new hc.c(27, this));
        this.f7370u = context.getResources().getDimensionPixelSize(R.dimen.recents_fast_fling_velocity);
        this.f7372x = new CopyOnWriteArrayList();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(TaskViewModel taskViewModel, List list, Continuation continuation) {
        w0 w0Var;
        Flow flow;
        taskViewModel.getClass();
        if (continuation instanceof w0) {
            w0Var = (w0) continuation;
            int i6 = w0Var.f23974j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                w0Var.f23974j = i6 - Integer.MIN_VALUE;
            } else {
                w0Var = new w0(taskViewModel, continuation);
            }
        } else {
            w0Var = new w0(taskViewModel, continuation);
        }
        Object obj = w0Var.f23972h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = w0Var.f23974j;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ArrayList arrayList = w0Var.f23971e;
            uh.a.l0(obj);
            return arrayList;
        }
        uh.a.l0(obj);
        Flow flow2 = FlowKt.flow(new y0(list, Rune.Companion.getSUPPORT_APP_LOCK() && ((AppLockRepository) taskViewModel.f7369t.getValue()).getAppLockEnabled(), taskViewModel, null));
        if (taskViewModel.w) {
            LogTagBuildersKt.info(taskViewModel, "updateThumbnail with gesture screenshotTask");
            flow = FlowKt.flow(new z0(taskViewModel, list, null));
        } else {
            boolean z2 = taskViewModel.f7371v > ((float) taskViewModel.f7370u);
            ce.j jVar = (ce.j) taskViewModel.f7357h;
            jVar.getClass();
            k.m(list, "taskList");
            flow = FlowKt.flow(new i(list, jVar, z2, null));
        }
        ArrayList arrayList2 = new ArrayList();
        Flow flowZip = FlowKt.zip(flow, flow2, new x0(taskViewModel, null));
        e eVar = new e(24, arrayList2);
        w0Var.f23971e = arrayList2;
        w0Var.f23974j = 1;
        return flowZip.collect(eVar, w0Var) == coroutine_suspended ? coroutine_suspended : arrayList2;
    }

    public static final String b(TaskViewModel taskViewModel, Task task, ActivityInfo activityInfo) {
        Pattern pattern = re.e.f21658a;
        ActivityManager.TaskDescription taskDescription = task.taskDescription;
        String label = taskDescription != null ? taskDescription.getLabel() : null;
        if (label == null) {
            label = "";
        }
        String strA = re.e.a(label);
        boolean zIsEmpty = TextUtils.isEmpty(strA);
        Context context = taskViewModel.f7356e;
        if (zIsEmpty) {
            strA = re.e.a(activityInfo.loadLabel(context.getPackageManager()));
        }
        String strA2 = re.e.a(activityInfo.applicationInfo.loadLabel(context.getPackageManager()));
        int i6 = task.key.userId;
        UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
        String string = i6 != userHandleWrapper.getMyUserId() ? context.getPackageManager().getUserBadgedLabel(strA2, userHandleWrapper.getUserHandle(task.key.userId)).toString() : strA2;
        return (k.d(strA2, strA) || n.h0(strA2, strA, false)) ? string : com.honeyspace.ui.common.parser.a.k(string, " ", strA);
    }

    public final void c(float f10) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new a1(this, f10, null), 3, null);
    }

    public final void d(ShellTransition.TaskInfo taskInfo, Runnable runnable) {
        k.m(taskInfo, "info");
        LogTagBuildersKt.info(this, "launchTask, tasks = " + taskInfo.getTasks());
        if (taskInfo.getTasks().size() == 1) {
            Task task = taskInfo.getTasks().get(0);
            ActivityOptions activityOptionsMakeShellTransitionOptions = this.f7359j.makeShellTransitionOptions(taskInfo);
            if (taskInfo.getFreezeTaskList()) {
                ActivityOptionsCompat.setFreezeRecentTasksList(activityOptionsMakeShellTransitionOptions);
            }
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7362m, null, new d1(this, task, activityOptionsMakeShellTransitionOptions, runnable, taskInfo, null), 2, null);
        } else {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7362m, null, new f1(this, taskInfo, null), 2, null);
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7361l, null, new b1(this, null), 2, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7368s;
    }
}
