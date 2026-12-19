package ie;

import android.content.Context;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.ViewUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements o, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineDispatcher f14476e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final sf.b f14477h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f14478i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyScreenManager f14479j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f14480k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f14481l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public f f14482m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TaskListViewModel f14483n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f14484o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableSharedFlow f14485p;

    @Inject
    public u(CoroutineDispatcher coroutineDispatcher, sf.b bVar, Context context, HoneyScreenManager honeyScreenManager) {
        gi.k.m(coroutineDispatcher, "immediateDispatcher");
        gi.k.m(bVar, "subViewsFullscreenProgress");
        gi.k.m(context, "context");
        gi.k.m(honeyScreenManager, "screenManager");
        this.f14476e = coroutineDispatcher;
        this.f14477h = bVar;
        this.f14478i = context;
        this.f14479j = honeyScreenManager;
        this.f14480k = "GestureRecentViewControllerImpl";
        this.f14481l = gi.k.G(new hc.c(21, this));
        this.f14484o = -1;
        this.f14485p = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public final void a(float f10) {
        f fVar = this.f14482m;
        if (fVar != null) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(fVar), null, null, new p(this, f10, null), 3, null);
        } else {
            gi.k.Z("rv");
            throw null;
        }
    }

    public final int b() {
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel != null) {
            return taskListViewModel.f7312a0;
        }
        gi.k.Z("viewModel");
        throw null;
    }

    public final MutableStateFlow c() {
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel != null) {
            return taskListViewModel.f0;
        }
        gi.k.Z("viewModel");
        throw null;
    }

    public final int d() {
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel != null) {
            return taskListViewModel.f7313b0;
        }
        gi.k.Z("viewModel");
        throw null;
    }

    public final void e() {
        f fVar = this.f14482m;
        if (fVar == null) {
            gi.k.Z("rv");
            throw null;
        }
        fVar.setAlpha(0.0f);
        f fVar2 = this.f14482m;
        if (fVar2 != null) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(fVar2), this.f14476e, null, new r(this, null), 2, null);
        } else {
            gi.k.Z("rv");
            throw null;
        }
    }

    public final void f() {
        f fVar = this.f14482m;
        if (fVar == null) {
            gi.k.Z("rv");
            throw null;
        }
        androidx.recyclerview.widget.k1 adapter = fVar.getAdapter();
        boolean z2 = false;
        int itemCount = adapter != null ? adapter.getItemCount() : 0;
        f fVar2 = this.f14482m;
        if (fVar2 == null) {
            gi.k.Z("rv");
            throw null;
        }
        androidx.recyclerview.widget.k1 adapter2 = fVar2.getAdapter();
        int itemCount2 = adapter2 != null ? adapter2.getItemCount() : 0;
        f fVar3 = this.f14482m;
        if (fVar3 == null) {
            gi.k.Z("rv");
            throw null;
        }
        if (fVar3.getChildCount() > 1 && d() < itemCount2) {
            z2 = true;
        }
        e();
        LogTagBuildersKt.info(this, "initScroll() => canScrollToNext: " + z2 + ", itemCount: " + itemCount + ", targetPosition: " + d());
        if (z2) {
            int iD = d();
            f fVar4 = this.f14482m;
            if (fVar4 == null) {
                gi.k.Z("rv");
                throw null;
            }
            fVar4.scrollToPosition(iD);
        }
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        if (taskListViewModel.f7317e0) {
            f fVar5 = this.f14482m;
            if (fVar5 == null) {
                gi.k.Z("rv");
                throw null;
            }
            if (fVar5.isInTouchMode()) {
                fVar5.requestFocusFromTouch();
            }
            fVar5.post(new com.honeyspace.ui.common.widget.a(9, fVar5));
        }
        f fVar6 = this.f14482m;
        if (fVar6 != null) {
            fVar6.post(new com.honeyspace.ui.common.widget.a(10, this));
        } else {
            gi.k.Z("rv");
            throw null;
        }
    }

    public final void g() {
        LogTagBuildersKt.info(this, "onEnterAnimationCompleted.");
        a(0.0f);
        f fVar = this.f14482m;
        if (fVar == null) {
            gi.k.Z("rv");
            throw null;
        }
        fVar.setAlpha(1.0f);
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        taskListViewModel.p(false);
        h(0);
        c().setValue(Boolean.FALSE);
        JankWrapper.INSTANCE.end(JankWrapper.CUJ.APP_SWIPE_TO_RECENTS);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14480k;
    }

    public final void h(int i6) {
        TaskListViewModel taskListViewModel = this.f14483n;
        if (taskListViewModel != null) {
            taskListViewModel.f7312a0 = i6;
        } else {
            gi.k.Z("viewModel");
            throw null;
        }
    }

    public final void i(List list, List list2, um.a aVar) {
        gi.k.m(list, "thumbnailDataList");
        gi.k.m(list2, "taskIdList");
        if (list2.isEmpty()) {
            return;
        }
        f fVar = this.f14482m;
        if (fVar == null) {
            gi.k.Z("rv");
            throw null;
        }
        int i6 = 0;
        TaskView taskViewM = fVar.m(((Number) list2.get(0)).intValue());
        LogTagBuildersKt.info(this, "taskIdList = " + list2 + ", taskView = " + taskViewM);
        int i10 = 1;
        if (taskViewM != null) {
            ((RecentStyler) this.f14481l.getValue()).getRecent().getValue();
            TaskSceneView taskSceneView = taskViewM.getTaskSceneView();
            ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new TaskSceneData((ThumbnailData) it.next()));
            }
            taskSceneView.setSceneData(arrayList, new t(taskViewM, i6), new t(taskViewM, i10));
            taskViewM.setVisibility(0);
        }
        ViewUtils viewUtils = ViewUtils.INSTANCE;
        f fVar2 = this.f14482m;
        if (fVar2 != null) {
            ViewUtils.postFrameDrawn$default(viewUtils, fVar2, new com.honeyspace.transition.delegate.d(i10, aVar), null, 4, null);
        } else {
            gi.k.Z("rv");
            throw null;
        }
    }
}
