package se;

import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import ie.r0;
import java.util.List;
import jc.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends r implements te.d, te.c, te.e, te.a, te.b, LogTag {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final de.s f22539m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TaskViewModel f22540n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TaskListViewModel f22541o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ te.d f22542p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ te.c f22543q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ te.e f22544r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ te.a f22545s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ te.b f22546t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f22547u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ee.b f22548v;
    public final TaskView w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final TaskIconView f22549x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final TextView f22550y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final TaskSceneView f22551z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(de.s sVar, LifecycleOwner lifecycleOwner, TaskViewModel taskViewModel, TaskListViewModel taskListViewModel, int i6, qh.a aVar, r0 r0Var, r0 r0Var2, r0 r0Var3, qh.a aVar2) {
        super(sVar);
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(taskViewModel, "taskViewModel");
        gi.k.m(taskListViewModel, "taskListViewModel");
        gi.k.m(aVar, "taskLockDelegator");
        gi.k.m(r0Var, "taskIconDelegator");
        gi.k.m(r0Var2, "taskSceneDelegator");
        gi.k.m(r0Var3, "digitalWellBeingDelegator");
        gi.k.m(aVar2, "scrollProgressDelegator");
        this.f22539m = sVar;
        this.f22540n = taskViewModel;
        this.f22541o = taskListViewModel;
        this.f22542p = aVar;
        this.f22543q = r0Var;
        this.f22544r = r0Var2;
        this.f22545s = r0Var3;
        this.f22546t = aVar2;
        this.f22547u = "VerticalListTaskViewHolder";
        TaskView taskView = sVar.f8821l;
        gi.k.l(taskView, "binding.taskView");
        this.w = taskView;
        View view = sVar.f8817h;
        gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView");
        TaskIconView taskIconView = (TaskIconView) view;
        this.f22549x = taskIconView;
        TextView textView = sVar.f8818i;
        gi.k.l(textView, "binding.label");
        this.f22550y = textView;
        View view2 = sVar.f8820k;
        gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView");
        this.f22551z = (TaskSceneView) view2;
        DigitalWellBeing digitalWellBeing = sVar.f8816e.f8758e;
        gi.k.l(digitalWellBeing, "binding.digitalWellBeing.banner");
        sVar.setLifecycleOwner(lifecycleOwner);
        sVar.d(taskListViewModel);
        sVar.e(taskViewModel);
        ViewStubProxy viewStubProxy = sVar.f8819j;
        gi.k.l(viewStubProxy, "binding.taskLockStub");
        g(viewStubProxy, lifecycleOwner, c0.f15218z);
        c(digitalWellBeing, i6);
        int iWidth = (int) u().getRecent().getValue().getSceneCoordinate().width();
        ViewGroup.LayoutParams layoutParams = digitalWellBeing.getLayoutParams();
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.width = iWidth;
            layoutParams2.gravity = 85;
            digitalWellBeing.setLayoutParams(layoutParams2);
        }
        taskIconView.setScrollableWhenShowTaskMenu(false);
    }

    @Override // te.d
    public final void a(MutableLiveData mutableLiveData, String str, CharSequence charSequence) {
        gi.k.m(mutableLiveData, "descriptionData");
        gi.k.m(str, "format");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22542p.a(mutableLiveData, str, charSequence);
    }

    @Override // te.e
    public final void b(TaskSceneView taskSceneView, int i6) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22544r.b(taskSceneView, i6);
    }

    @Override // te.a
    public final void c(DigitalWellBeing digitalWellBeing, int i6) {
        this.f22545s.c(digitalWellBeing, i6);
    }

    @Override // te.c
    public final void d(TaskIconView taskIconView, int i6, int i10, int i11) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22543q.d(taskIconView, i6, i10, i11);
    }

    @Override // te.e
    public final void e(TaskSceneView taskSceneView, int i6) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22544r.e(taskSceneView, i6);
    }

    @Override // te.c
    public final void f(TaskIconView taskIconView) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22543q.f(taskIconView);
    }

    @Override // te.d
    public final void g(ViewStubProxy viewStubProxy, LifecycleOwner lifecycleOwner, um.c cVar) {
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(cVar, "inflatedSetter");
        this.f22542p.g(viewStubProxy, lifecycleOwner, cVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22547u;
    }

    @Override // te.d
    public final void h(int i6, View view) {
        gi.k.m(view, "taskLock");
        this.f22542p.h(i6, view);
    }

    @Override // te.e
    public final void j(List list, um.e eVar) {
        this.f22544r.j(list, eVar);
    }

    @Override // te.a
    public final void k(ee.b bVar) {
        gi.k.m(bVar, "taskData");
        this.f22545s.k(bVar);
    }

    @Override // te.c
    public final void l(TaskIconView taskIconView, CharSequence charSequence, a2.c cVar) {
        gi.k.m(taskIconView, "taskIcon");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22543q.l(taskIconView, charSequence, cVar);
    }

    @Override // te.c
    public final void m(List list, SplitBounds splitBounds, um.f fVar) {
        gi.k.m(list, "taskList");
        gi.k.m(splitBounds, "splitBounds");
        this.f22543q.m(list, splitBounds, fVar);
    }

    @Override // te.b
    public final float n(View view) {
        return this.f22546t.n(view);
    }

    @Override // te.c
    public final void o(TaskIconView taskIconView, int i6) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22543q.o(taskIconView, i6);
    }

    @Override // te.e
    public final void p(TaskSceneView taskSceneView) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22544r.p(taskSceneView);
    }

    @Override // se.r
    public final void q(float f10) {
        if (((TaskChangerRepository) this.f22527h.getValue()).getCircularListEnabled().getValue().booleanValue()) {
            TaskView taskView = this.w;
            ViewGroup.LayoutParams layoutParams = taskView.getLayoutParams();
            ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            if (marginLayoutParams != null) {
                int interpolation = (int) (je.b.f15507j.getInterpolation(f10) * u().getRecent().getValue().getCircularListGap());
                if (marginLayoutParams.getMarginStart() != interpolation) {
                    marginLayoutParams.setMarginStart(interpolation);
                    taskView.setLayoutParams(marginLayoutParams);
                }
            }
        }
        this.f22551z.setColorFilter(f10 * 0.5f);
    }

    @Override // se.r
    public final void r(ee.b bVar, int i6) {
        gi.k.m(bVar, "itemData");
        this.f22548v = bVar;
        this.f22539m.c(bVar);
        this.w.b(bVar.f9705a, bVar.f9706b, this.f22531l, this.f22540n, bVar.f9708d, bVar.f9709e);
        List listW0 = nm.m.W0(bVar.f9705a);
        SplitBounds splitBounds = new SplitBounds(bVar.f9706b);
        this.f22544r.j(listW0, new t(this, bVar));
        m(listW0, splitBounds, new u(this, bVar));
        k(bVar);
    }

    @Override // se.r
    public final float t() {
        View view = this.itemView;
        gi.k.l(view, "itemView");
        return n(view);
    }

    @Override // se.r
    public final boolean w() {
        return this.f22551z.isThumbnailLoaded();
    }

    @Override // se.r
    public final void x() {
        ee.b bVar = this.f22548v;
        if (bVar == null) {
            gi.k.Z("taskData");
            throw null;
        }
        this.f22544r.j(nm.m.W0(bVar.f9705a), new v(this));
    }

    @Override // se.r
    public final void y(int i6, int i10, int i11, int i12, int i13, RectF rectF) {
        gi.k.m(rectF, "taskViewCoordinate");
        o(this.f22549x, i6);
        b(this.f22551z, i13);
        this.w.setSizeLayoutParams(rectF);
    }

    @Override // se.r
    public final void z() {
        f(this.f22549x);
        p(this.f22551z);
        TaskView taskView = this.w;
        taskView.setAlpha(1.0f);
        taskView.setTranslationY(0.0f);
        taskView.setTranslationX(0.0f);
        ViewGroup.LayoutParams layoutParams = taskView.getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.setMarginStart(0);
            taskView.setLayoutParams(marginLayoutParams);
        }
    }
}
