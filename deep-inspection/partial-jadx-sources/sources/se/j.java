package se;

import android.graphics.RectF;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.Observer;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import ie.r0;
import ie.s0;
import java.time.Duration;
import java.util.List;
import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public class j extends r implements te.d, te.c, te.e, te.a, LogTag {
    public final DigitalWellBeing A;
    public TextView B;
    public View C;
    public final c D;
    public final c E;
    public final oj.i F;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final de.i f22492m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final LifecycleOwner f22493n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TaskViewModel f22494o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TaskListViewModel f22495p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final um.e f22496q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ te.d f22497r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ te.c f22498s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ te.e f22499t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ te.a f22500u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f22501v;
    public ee.b w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final TaskView f22502x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final TaskIconView f22503y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final TaskSceneView f22504z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r8v5, types: [se.c] */
    /* JADX WARN: Type inference failed for: r8v6, types: [se.c] */
    public j(de.i iVar, LifecycleOwner lifecycleOwner, TaskViewModel taskViewModel, TaskListViewModel taskListViewModel, int i6, qh.a aVar, r0 r0Var, r0 r0Var2, r0 r0Var3, s0 s0Var) {
        super(iVar);
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(taskViewModel, "taskViewModel");
        gi.k.m(taskListViewModel, "taskListViewModel");
        gi.k.m(aVar, "taskLockDelegator");
        gi.k.m(r0Var, "taskIconDelegator");
        gi.k.m(r0Var2, "taskSceneDelegator");
        gi.k.m(r0Var3, "digitalWellBeingDelegator");
        this.f22492m = iVar;
        this.f22493n = lifecycleOwner;
        this.f22494o = taskViewModel;
        this.f22495p = taskListViewModel;
        this.f22496q = s0Var;
        this.f22497r = aVar;
        this.f22498s = r0Var;
        this.f22499t = r0Var2;
        this.f22500u = r0Var3;
        this.f22501v = "ListTaskViewHolder";
        TaskView taskView = iVar.f8788k;
        gi.k.l(taskView, "binding.taskView");
        this.f22502x = taskView;
        View view = iVar.f8785h;
        gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView");
        this.f22503y = (TaskIconView) view;
        View view2 = iVar.f8787j;
        gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView");
        this.f22504z = (TaskSceneView) view2;
        DigitalWellBeing digitalWellBeing = iVar.f8784e.f8758e;
        gi.k.l(digitalWellBeing, "binding.digitalWellBeing.banner");
        this.A = digitalWellBeing;
        final int i10 = 0;
        this.D = new Observer(this) { // from class: se.c

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f22477b;

            {
                this.f22477b = this;
            }

            @Override // androidx.lifecycle.Observer
            public final void onChanged(Object obj) {
                int i11 = i10;
                j jVar = this.f22477b;
                switch (i11) {
                    case 0:
                        Float f10 = (Float) obj;
                        gi.k.m(jVar, "this$0");
                        TextView textView = jVar.B;
                        if (textView != null) {
                            gi.k.l(f10, "alphaOnTask");
                            textView.setAlpha(f10.floatValue());
                        }
                        TextView textView2 = jVar.B;
                        if (textView2 != null) {
                            gi.k.l(f10, "alphaOnTask");
                            ViewExtensionKt.setScale(textView2, f10.floatValue());
                            break;
                        }
                        break;
                    default:
                        Float f11 = (Float) obj;
                        gi.k.m(jVar, "this$0");
                        gi.k.l(f11, "alphaOnTask");
                        jVar.f22503y.setAlpha(f11.floatValue());
                        break;
                }
            }
        };
        final int i11 = 1;
        this.E = new Observer(this) { // from class: se.c

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f22477b;

            {
                this.f22477b = this;
            }

            @Override // androidx.lifecycle.Observer
            public final void onChanged(Object obj) {
                int i12 = i11;
                j jVar = this.f22477b;
                switch (i12) {
                    case 0:
                        Float f10 = (Float) obj;
                        gi.k.m(jVar, "this$0");
                        TextView textView = jVar.B;
                        if (textView != null) {
                            gi.k.l(f10, "alphaOnTask");
                            textView.setAlpha(f10.floatValue());
                        }
                        TextView textView2 = jVar.B;
                        if (textView2 != null) {
                            gi.k.l(f10, "alphaOnTask");
                            ViewExtensionKt.setScale(textView2, f10.floatValue());
                            break;
                        }
                        break;
                    default:
                        Float f11 = (Float) obj;
                        gi.k.m(jVar, "this$0");
                        gi.k.l(f11, "alphaOnTask");
                        jVar.f22503y.setAlpha(f11.floatValue());
                        break;
                }
            }
        };
        this.F = new oj.i(this, i11);
        iVar.setLifecycleOwner(lifecycleOwner);
        iVar.d(taskListViewModel);
        iVar.e(taskViewModel);
        c(digitalWellBeing, i6);
        ViewStubProxy viewStubProxy = iVar.f8786i;
        gi.k.l(viewStubProxy, "binding.taskLockStub");
        g(viewStubProxy, lifecycleOwner, new q1(5, this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void A(float f10) {
        float fJ = k9.c.j(1.0f - f10, 0.0f, 1.0f);
        DigitalWellBeing digitalWellBeing = this.A;
        digitalWellBeing.setAlpha(fJ);
        Duration duration = (Duration) D().f9710f.getValue();
        if (duration != null) {
            hi.a.f1(digitalWellBeing, duration);
        }
    }

    public void B(float f10) {
        if (ModelFeature.Companion.isBarModel()) {
            TaskSceneView taskSceneView = this.f22504z;
            if (taskSceneView.getResources().getConfiguration().orientation == 2) {
                taskSceneView.setColorFilter(f10 * 0.5f);
            }
        }
    }

    public void C(float f10) {
        re.a aVarS = s();
        aVarS.getClass();
        this.f22502x.setScrollScale(k9.c.j(1.0f - (((RecentStyler) aVarS.f21651a.getValue()).getRecent().getValue().getCurveEffectScale() * new LinearInterpolator().getInterpolation(f10)), 0.865f, 1.0f));
    }

    public final ee.b D() {
        ee.b bVar = this.w;
        if (bVar != null) {
            return bVar;
        }
        gi.k.Z("taskData");
        throw null;
    }

    public Observer E() {
        return this.E;
    }

    public Observer F() {
        return this.D;
    }

    public oe.c G() {
        return this.F;
    }

    public void H() {
        TaskView taskView = this.f22502x;
        Float fValueOf = Float.valueOf(1.0f);
        taskView.setAlpha(1.0f);
        taskView.setTranslationX(0.0f);
        taskView.setTranslationY(0.0f);
        taskView.setTranslationZ(0.0f);
        ViewExtensionKt.setScale(taskView, 1.0f);
        taskView.setScrollScale(1.0f);
        taskView.setLaunchScale(new mm.f(fValueOf, fValueOf));
        taskView.setTaskViewDelegate(new oc.a());
        this.f22504z.setColorFilter(0.0f);
    }

    public void I() {
        View view = this.C;
        ViewGroup.LayoutParams layoutParams = view != null ? view.getLayoutParams() : null;
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.gravity = PanelWindow.DEFAULT_GRAVITY;
            layoutParams2.setMarginEnd(this.f22528i.getDimensionPixelSize(R.dimen.task_lock_button_margin_side));
            View view2 = this.C;
            if (view2 == null) {
                return;
            }
            view2.setLayoutParams(layoutParams2);
        }
    }

    public void J() {
        this.f22495p.f7352y.observe(this.f22493n, E());
    }

    public void K(TextView textView) {
        this.f22495p.f7352y.observe(this.f22493n, F());
    }

    @Override // te.d
    public final void a(MutableLiveData mutableLiveData, String str, CharSequence charSequence) {
        gi.k.m(mutableLiveData, "descriptionData");
        gi.k.m(str, "format");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22497r.a(mutableLiveData, str, charSequence);
    }

    @Override // te.e
    public final void b(TaskSceneView taskSceneView, int i6) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22499t.b(taskSceneView, i6);
    }

    @Override // te.a
    public final void c(DigitalWellBeing digitalWellBeing, int i6) {
        this.f22500u.c(digitalWellBeing, i6);
    }

    @Override // te.c
    public final void d(TaskIconView taskIconView, int i6, int i10, int i11) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22498s.d(taskIconView, i6, i10, i11);
    }

    @Override // te.e
    public final void e(TaskSceneView taskSceneView, int i6) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22499t.e(taskSceneView, i6);
    }

    @Override // te.c
    public final void f(TaskIconView taskIconView) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22498s.f(taskIconView);
    }

    @Override // te.d
    public final void g(ViewStubProxy viewStubProxy, LifecycleOwner lifecycleOwner, um.c cVar) {
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(cVar, "inflatedSetter");
        this.f22497r.g(viewStubProxy, lifecycleOwner, cVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22501v;
    }

    @Override // te.d
    public final void h(int i6, View view) {
        gi.k.m(view, "taskLock");
        this.f22497r.h(i6, view);
    }

    @Override // te.e
    public final void j(List list, um.e eVar) {
        this.f22499t.j(list, eVar);
    }

    @Override // te.a
    public final void k(ee.b bVar) {
        gi.k.m(bVar, "taskData");
        this.f22500u.k(bVar);
    }

    @Override // te.c
    public final void l(TaskIconView taskIconView, CharSequence charSequence, a2.c cVar) {
        gi.k.m(taskIconView, "taskIcon");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f22498s.l(taskIconView, charSequence, cVar);
    }

    @Override // te.c
    public final void m(List list, SplitBounds splitBounds, um.f fVar) {
        gi.k.m(list, "taskList");
        gi.k.m(splitBounds, "splitBounds");
        this.f22498s.m(list, splitBounds, fVar);
    }

    @Override // te.c
    public final void o(TaskIconView taskIconView, int i6) {
        gi.k.m(taskIconView, "taskIcon");
        this.f22498s.o(taskIconView, i6);
    }

    @Override // te.e
    public final void p(TaskSceneView taskSceneView) {
        gi.k.m(taskSceneView, "taskScene");
        this.f22499t.p(taskSceneView);
    }

    @Override // se.r
    public void q(float f10) {
        C(f10);
        B(f10);
        A(f10);
    }

    @Override // se.r
    public final void r(ee.b bVar, int i6) {
        gi.k.m(bVar, "itemData");
        boolean zD = gi.k.d(this.f22495p.f7334o0.getValue(), Boolean.TRUE);
        de.i iVar = this.f22492m;
        if (zD) {
            if (this.B == null) {
                View viewInflate = LayoutInflater.from(iVar.getRoot().getContext()).inflate(R.layout.task_label_layout, (ViewGroup) null);
                gi.k.k(viewInflate, "null cannot be cast to non-null type android.widget.TextView");
                TextView textView = (TextView) viewInflate;
                this.B = textView;
                View root = iVar.getRoot();
                gi.k.l(root, "binding.root");
                ViewExtensionKt.addView(root, textView, new FrameLayout.LayoutParams(-2, -2));
                int iconSize = u().getRecent().getValue().getIconSize();
                int iconStarMargin = u().getRecent().getValue().getIconStarMargin();
                ViewGroup.LayoutParams layoutParams = textView.getLayoutParams();
                gi.k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                marginLayoutParams.height = iconSize;
                marginLayoutParams.setMarginStart(iconSize + iconStarMargin);
                textView.setLayoutParams(marginLayoutParams);
            }
            TextView textView2 = this.B;
            if (textView2 != null) {
                K(textView2);
            }
        } else {
            TextView textView3 = this.B;
            if (textView3 != null) {
                View root2 = iVar.getRoot();
                gi.k.l(root2, "binding.root");
                ViewExtensionKt.removeView(root2, textView3);
                this.B = null;
            }
        }
        J();
        this.w = bVar;
        iVar.c(bVar);
        this.f22502x.b(bVar.f9705a, bVar.f9706b, G(), this.f22494o, bVar.f9708d, bVar.f9709e);
        List listW0 = nm.m.W0(bVar.f9705a);
        SplitBounds splitBounds = new SplitBounds(bVar.f9706b);
        this.f22499t.j(listW0, new e(this, bVar, i6));
        m(listW0, splitBounds, new h(this, bVar, bVar, i6));
        k(bVar);
    }

    @Override // se.r
    public final boolean w() {
        return this.f22504z.isThumbnailLoaded();
    }

    @Override // se.r
    public final void x() {
        this.f22499t.j(nm.m.W0(D().f9705a), new i(this));
    }

    @Override // se.r
    public void y(int i6, int i10, int i11, int i12, int i13, RectF rectF) {
        gi.k.m(rectF, "taskViewCoordinate");
        d(this.f22503y, i6, i10, i11);
        e(this.f22504z, i12);
        I();
    }

    @Override // se.r
    public final void z() {
        f(this.f22503y);
        p(this.f22504z);
        H();
        TaskListViewModel taskListViewModel = this.f22495p;
        taskListViewModel.f7352y.removeObserver(F());
        taskListViewModel.f7352y.removeObserver(E());
    }
}
