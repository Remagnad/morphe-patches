package se;

import android.graphics.RectF;
import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskScene.SlimTaskSceneView;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import ie.r0;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends r implements te.d, te.c, te.a, te.b, LogTag {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final de.g f22510m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TaskViewModel f22511n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TaskListViewModel f22512o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ te.d f22513p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ te.c f22514q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ te.a f22515r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ te.b f22516s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f22517t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ee.b f22518u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final TaskView f22519v;
    public final TaskIconView w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final SlimTaskSceneView f22520x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final TextView f22521y;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(de.g gVar, LifecycleOwner lifecycleOwner, TaskViewModel taskViewModel, TaskListViewModel taskListViewModel, int i6, qh.a aVar, r0 r0Var, r0 r0Var2, qh.a aVar2) {
        super(gVar);
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(taskViewModel, "taskViewModel");
        gi.k.m(taskListViewModel, "taskListViewModel");
        gi.k.m(aVar, "taskLockDelegator");
        gi.k.m(r0Var, "taskIconDelegator");
        gi.k.m(r0Var2, "digitalWellBeingDelegator");
        gi.k.m(aVar2, "scrollProgressDelegator");
        this.f22510m = gVar;
        this.f22511n = taskViewModel;
        this.f22512o = taskListViewModel;
        this.f22513p = aVar;
        this.f22514q = r0Var;
        this.f22515r = r0Var2;
        this.f22516s = aVar2;
        this.f22517t = "SlimListTaskViewHolder";
        TaskView taskView = gVar.f8776l;
        gi.k.l(taskView, "binding.taskView");
        this.f22519v = taskView;
        View view = gVar.f8772h;
        gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView");
        TaskIconView taskIconView = (TaskIconView) view;
        this.w = taskIconView;
        SlimTaskSceneView slimTaskSceneView = gVar.f8775k;
        gi.k.k(slimTaskSceneView, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView");
        this.f22520x = slimTaskSceneView;
        TextView textView = gVar.f8773i;
        gi.k.l(textView, "binding.label");
        this.f22521y = textView;
        DigitalWellBeing digitalWellBeing = gVar.f8771e.f8758e;
        gi.k.l(digitalWellBeing, "binding.digitalWellBeing.banner");
        gVar.setLifecycleOwner(lifecycleOwner);
        gVar.d(taskListViewModel);
        gVar.e(taskViewModel);
        ViewStubProxy viewStubProxy = gVar.f8774j;
        gi.k.l(viewStubProxy, "binding.taskLockStub");
        g(viewStubProxy, lifecycleOwner, new k(this));
        c(digitalWellBeing, (int) (i6 / 2.5f));
        taskIconView.setScrollableWhenShowTaskMenu(false);
    }

    @Override // te.d
    public final void a(MutableLiveData mutableLiveData, String str, CharSequence charSequence) {
        gi.k.m(mutableLiveData, "descriptionData");
        gi.k.m(str, "format");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22513p.a(mutableLiveData, str, charSequence);
    }

    @Override // te.a
    public final void c(DigitalWellBeing digitalWellBeing, int i6) {
        this.f22515r.c(digitalWellBeing, i6);
    }

    @Override // te.c
    public final void d(TaskIconView taskIconView, int i6, int i10, int i11) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22514q.d(taskIconView, i6, i10, i11);
    }

    @Override // te.c
    public final void f(TaskIconView taskIconView) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22514q.f(taskIconView);
    }

    @Override // te.d
    public final void g(ViewStubProxy viewStubProxy, LifecycleOwner lifecycleOwner, um.c cVar) {
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(cVar, "inflatedSetter");
        this.f22513p.g(viewStubProxy, lifecycleOwner, cVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22517t;
    }

    @Override // te.d
    public final void h(int i6, View view) {
        gi.k.m(view, "taskLock");
        this.f22513p.h(i6, view);
    }

    @Override // te.a
    public final void k(ee.b bVar) {
        gi.k.m(bVar, "taskData");
        this.f22515r.k(bVar);
    }

    @Override // te.c
    public final void l(TaskIconView taskIconView, CharSequence charSequence, a2.c cVar) {
        gi.k.m(taskIconView, "taskIcon");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22514q.l(taskIconView, charSequence, cVar);
    }

    @Override // te.c
    public final void m(List list, SplitBounds splitBounds, um.f fVar) {
        gi.k.m(list, "taskList");
        gi.k.m(splitBounds, "splitBounds");
        this.f22514q.m(list, splitBounds, fVar);
    }

    @Override // te.b
    public final float n(View view) {
        return this.f22516s.n(view);
    }

    @Override // te.c
    public final void o(TaskIconView taskIconView, int i6) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22514q.o(taskIconView, i6);
    }

    @Override // se.r
    public final void q(float f10) {
        if (((TaskChangerRepository) this.f22527h.getValue()).getCircularListEnabled().getValue().booleanValue()) {
            this.f22519v.setScrollScale(1.0f - (je.b.f15507j.getInterpolation(f10) * 0.125f));
        }
        this.f22520x.setColorFilter(f10 * 0.5f);
    }

    @Override // se.r
    public final void r(ee.b bVar, int i6) {
        gi.k.m(bVar, "itemData");
        this.f22518u = bVar;
        this.f22510m.c(bVar);
        this.f22519v.b(bVar.f9705a, bVar.f9706b, this.f22531l, this.f22511n, bVar.f9708d, bVar.f9709e);
        u().getRecent().getValue();
        List<Task> list = bVar.f9705a;
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        for (Task task : list) {
            arrayList.add(new TaskSceneData(new ThumbnailData()));
        }
        this.f22520x.setSceneData(arrayList, new m(this, 0), new m(this, 1));
        SplitBounds splitBounds = bVar.f9706b;
        gi.k.m(splitBounds, "splitBounds");
        gi.k.m(bVar.f9707c, "lockData");
        gi.k.m(bVar.f9709e, "isCoverLauncherTask");
        new MutableLiveData(Duration.ZERO);
        m(list, splitBounds, new l(this, bVar));
        k(bVar);
    }

    @Override // se.r
    public final float t() {
        View view = this.itemView;
        gi.k.l(view, "itemView");
        return n(view);
    }

    @Override // se.r
    public final void y(int i6, int i10, int i11, int i12, int i13, RectF rectF) {
        gi.k.m(rectF, "taskViewCoordinate");
        o(this.w, i6);
        this.f22519v.setSizeLayoutParams(rectF);
    }

    @Override // se.r
    public final void z() {
        f(this.w);
        TaskView taskView = this.f22519v;
        taskView.setAlpha(1.0f);
        taskView.setTranslationY(0.0f);
        taskView.setTranslationX(0.0f);
        taskView.setScrollScale(1.0f);
        this.f22520x.setColorFilter(0.0f);
    }
}
