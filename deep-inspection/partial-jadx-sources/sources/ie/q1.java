package ie;

import android.animation.AnimatorSet;
import android.content.Context;
import android.view.KeyEvent;
import android.view.View;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.entity.ViewModelRetainPolicy;
import com.honeyspace.ui.common.gesture.GestureTouchEventTracker;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.honeyspace.ui.honeypots.tasklist.presentation.layoutmanager.StackLayoutManager;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import ie.f;
import ie.q1;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 extends HoneyPot implements View.OnUnhandledKeyEventListener {
    public static final SettingsKey F = new SettingsKey(SettingsKey.Type.SECURE, "key_toggle_plugin", SettingsKey.Data.INT, 0);
    public TaskListContainerView A;
    public f B;
    public final mm.j C;
    public androidx.recyclerview.widget.x1 D;
    public ke.d E;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f14438e;

    @Inject
    public n gestureEventController;

    @Inject
    public u gestureRecentViewController;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final OverviewEventHandler f14439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final sf.d f14440i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final sf.b f14441j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final sf.e f14442k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final sf.f f14443l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f14444m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final PreferenceDataSource f14445n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final RecentStyler f14446o;

    @Inject
    public b0 overviewCommandController;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final sf.a f14447p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final GestureTouchEventTracker f14448q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f14449r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ViewModelLazy f14450s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ViewModelLazy f14451t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f14452u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f14453v;

    @Inject
    public re.g vibrator;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f14454x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f14455y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public mm.f f14456z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public q1(Context context, HoneySharedData honeySharedData, OverviewEventHandler overviewEventHandler, sf.d dVar, sf.b bVar, sf.e eVar, sf.f fVar, GlobalSettingsDataSource globalSettingsDataSource, PreferenceDataSource preferenceDataSource, RecentStyler recentStyler, sf.a aVar, GestureTouchEventTracker gestureTouchEventTracker) {
        super(context, ViewModelRetainPolicy.HONEY_SPACE);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(overviewEventHandler, "overviewEventHandler");
        gi.k.m(dVar, "needLoadTask");
        gi.k.m(bVar, "subViewsFullscreenProgress");
        gi.k.m(eVar, "suggestedAppsEnabledState");
        gi.k.m(fVar, "suggestedAppsTop");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(recentStyler, "styler");
        gi.k.m(aVar, "backKeyPressed");
        gi.k.m(gestureTouchEventTracker, "gestureTouchEventTracker");
        this.f14438e = honeySharedData;
        this.f14439h = overviewEventHandler;
        this.f14440i = dVar;
        this.f14441j = bVar;
        this.f14442k = eVar;
        this.f14443l = fVar;
        this.f14444m = globalSettingsDataSource;
        this.f14445n = preferenceDataSource;
        this.f14446o = recentStyler;
        this.f14447p = aVar;
        this.f14448q = gestureTouchEventTracker;
        this.f14449r = "TaskListPot";
        o1 o1Var = new o1(this);
        this.f14450s = new ViewModelLazy(kotlin.jvm.internal.a0.a(TaskListViewModel.class), new r9.l(this, 19), o1Var, null, 8, null);
        p1 p1Var = new p1(this);
        r9.l lVar = new r9.l(this, 20);
        this.f14451t = new ViewModelLazy(kotlin.jvm.internal.a0.a(TaskViewModel.class), lVar, p1Var, null, 8, null);
        this.w = true;
        Float fValueOf = Float.valueOf(0.0f);
        this.f14456z = new mm.f(fValueOf, fValueOf);
        this.C = gi.k.G(new i1(this, 1));
    }

    public static final boolean a(q1 q1Var) {
        if (q1Var.f14452u && q1Var.f14453v) {
            f fVar = q1Var.B;
            if (fVar == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            if (!(fVar instanceof y1)) {
                return true;
            }
        }
        return false;
    }

    public static final void b(q1 q1Var) {
        ArrayList arrayList;
        ee.b bVar;
        List list;
        LogTagBuildersKt.info(q1Var, "onTaskViewAddComplete() => homeIsOnTop: " + q1Var.g().W.getValue() + ", enterWith: " + q1Var.g().f7312a0 + ", initScrollAfterAddComplete: " + q1Var.g().f7315d0);
        f fVar = q1Var.B;
        if (fVar == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        fVar.v();
        q1Var.g().f7314c0 = true;
        if (q1Var.g().f7315d0) {
            q1Var.e().f();
            q1Var.g().f7315d0 = false;
        }
        TaskListViewModel taskListViewModelG = q1Var.g();
        if (gi.k.d(taskListViewModelG.W.getValue(), Boolean.FALSE)) {
            List list2 = (List) taskListViewModelG.f().getValue();
            if (list2 != null && (list2.isEmpty() ^ true)) {
                StringBuilder sb2 = new StringBuilder();
                List list3 = (List) taskListViewModelG.f().getValue();
                if (list3 == null || (bVar = (ee.b) nm.m.H0(list3)) == null || (list = bVar.f9705a) == null) {
                    arrayList = null;
                } else {
                    arrayList = new ArrayList(cn.n.u0(list, 10));
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((Task) it.next()).key.getPackageName());
                    }
                }
                int size = arrayList != null ? arrayList.size() : 0;
                int i6 = 0;
                while (i6 < size) {
                    sb2.append(i6 == 0 ? "" : "; ");
                    sb2.append(arrayList != null ? (String) arrayList.get(i6) : null);
                    i6++;
                }
                String string = sb2.toString();
                gi.k.l(string, "packageName.toString()");
                Object[] objArr = {string};
                Context context = taskListViewModelG.f7321i;
                gi.k.m(context, "context");
                tf.d dVar = new tf.d(context);
                tf.a aVar = new tf.a();
                aVar.f23049a = "Enter recents";
                aVar.f23050b = objArr;
                tf.d.a(dVar, aVar);
            }
        }
    }

    public static final void c(q1 q1Var) {
        q1Var.getClass();
        LogTagBuildersKt.info(q1Var, "onTaskViewEnterAnimReady");
        u uVarE = q1Var.e();
        boolean zD = gi.k.d(q1Var.g().W.getValue(), Boolean.TRUE);
        LogTagBuildersKt.info(uVarE, "startAppToRecents, enterWith: " + uVarE.b() + ", homeIsOnTop: " + zD + ", runningTaskId: " + uVarE.f14484o);
        uVarE.f14484o = zD ? -1 : uVarE.f14484o;
        boolean z2 = true;
        if (uVarE.b() != 3) {
            if (uVarE.f14484o == -1 || uVarE.b() == 0) {
                if (uVarE.b() == 1) {
                    TaskListViewModel taskListViewModel = uVarE.f14483n;
                    if (taskListViewModel == null) {
                        gi.k.Z("viewModel");
                        throw null;
                    }
                    taskListViewModel.x(-1);
                }
                z2 = false;
            } else {
                if (!zD) {
                    TaskListViewModel taskListViewModel2 = uVarE.f14483n;
                    if (taskListViewModel2 == null) {
                        gi.k.Z("viewModel");
                        throw null;
                    }
                    taskListViewModel2.p(true);
                }
                f fVar = uVarE.f14482m;
                if (fVar == null) {
                    gi.k.Z("rv");
                    throw null;
                }
                int i6 = uVarE.f14484o;
                androidx.recyclerview.widget.k1 adapter = fVar.getAdapter();
                gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
                if (((u0) adapter).e(i6)) {
                    fVar.getTaskListViewModel().x(i6);
                }
                if (uVarE.b() == 2) {
                    LogTagBuildersKt.info(uVarE, "onTaskViewAddComplete ENTER_WITH_GESTURE");
                } else if (uVarE.b() == 1) {
                    LogTagBuildersKt.info(uVarE, "onTaskViewAddComplete ENTER_WITH_TOGGLE");
                }
            }
        }
        if (z2) {
            return;
        }
        u uVarE2 = q1Var.e();
        int iB = uVarE2.b();
        if (iB == 0) {
            LogTagBuildersKt.info(q1Var, "onTaskViewAddComplete no enter animation, lastPosition: " + q1Var.g().Y);
            q1Var.d().c();
            f fVar2 = q1Var.B;
            if (fVar2 != null) {
                fVar2.post(new com.honeyspace.ui.common.widget.a(13, q1Var));
                return;
            } else {
                gi.k.Z("recentsView");
                throw null;
            }
        }
        if (iB == 2) {
            f fVar3 = q1Var.B;
            if (fVar3 == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            int i10 = f.f14344u;
            AnimatorSet animatorSetK = fVar3.k(false, f9.y1.C);
            if (animatorSetK != null) {
                animatorSetK.start();
                return;
            }
            return;
        }
        f fVar4 = q1Var.B;
        if (fVar4 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        i1.a aVar = new i1.a(25, uVarE2, q1Var);
        TaskListViewModel taskListViewModel3 = q1Var.e().f14483n;
        if (taskListViewModel3 == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        AnimatorSet animatorSetK2 = fVar4.k(taskListViewModel3.f7317e0, aVar);
        if (animatorSetK2 != null) {
            animatorSetK2.start();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        Context context = getContext();
        gi.k.m(context, "context");
        re.b.f21652f = new re.b(context);
        int i6 = 0;
        de.k kVar = (de.k) DataBindingUtil.inflate(getLayoutInflater(), R.layout.task_list_pot_view, null, false);
        kVar.c(g());
        kVar.setLifecycleOwner(this);
        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
        T value = g().f7330m0.getValue();
        gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = ((Integer) value).intValue();
        xVar.f16617e = iIntValue;
        LogTagBuildersKt.info(this, "createView type: " + iIntValue);
        TaskListContainerView taskListContainerView = kVar.f8797i;
        gi.k.l(taskListContainerView, "taskListContainer");
        this.A = taskListContainerView;
        de.a aVar = kVar.f8795e;
        gi.k.l(aVar, "clearAllContainer");
        de.e eVar = kVar.f8796h;
        gi.k.l(eVar, "emptyMessageContainer");
        h(aVar, eVar, xVar.f16617e);
        LogTagBuildersKt.info(this, "initViewModelObserver");
        g().O.observe(this, new com.honeyspace.ui.common.d(20, new g1(this, 1)));
        int i10 = 21;
        g().f().observe(this, new com.honeyspace.ui.common.d(i10, new g1(this, 2)));
        g().M.observe(this, new com.honeyspace.ui.common.d(22, new g1(this, 3)));
        g().p(false);
        g().w.observe(this, new com.honeyspace.ui.common.d(23, new g1(this, 4)));
        taskListContainerView.addOnUnhandledKeyEventListener(this);
        aVar.f8749e.setOnClickListener(new e2.a(i10, this));
        if (e().b() == 0 || g().f7314c0) {
            sf.d dVar = this.f14440i;
            LogTagBuildersKt.info(this, "onCreate loadTaskListData: " + dVar.getValue());
            if (((Boolean) dVar.getValue()).booleanValue()) {
                TaskListViewModel.l(g(), null, 0, 3);
            }
            dVar.setValue(Boolean.TRUE);
        }
        g().f7330m0.observe(this, new com.honeyspace.ui.common.d(18, new g1.l(xVar, this, 6, kVar)));
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskListContainerView), null, null, new b1(this, null), 3, null);
        g().w();
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskListContainerView), null, null, new d1(this, kVar, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskListContainerView), null, null, new e1(this, kVar, null), 3, null);
        FlowKt.launchIn(FlowKt.onEach(this.f14447p, new f1(this, null)), getHoneyPotScope());
        g().f7338q0.observe(this, new com.honeyspace.ui.common.d(19, new g1(this, i6)));
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskListContainerView), null, null, new h1(this, kVar, null), 3, null);
        View root = kVar.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    public final n d() {
        n nVar = this.gestureEventController;
        if (nVar != null) {
            return nVar;
        }
        gi.k.Z("gestureEventController");
        throw null;
    }

    public final u e() {
        u uVar = this.gestureRecentViewController;
        if (uVar != null) {
            return uVar;
        }
        gi.k.Z("gestureRecentViewController");
        throw null;
    }

    public final u0 f() {
        return (u0) this.C.getValue();
    }

    public final TaskListViewModel g() {
        return (TaskListViewModel) this.f14450s.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14449r;
    }

    public final void h(de.a aVar, de.e eVar, int i6) {
        f xVar;
        androidx.recyclerview.widget.x1 gridLayoutManager;
        ke.d aVar2;
        LogTagBuildersKt.info(this, "setupViews: " + i6);
        TaskListContainerView taskListContainerView = this.A;
        if (taskListContainerView == null) {
            gi.k.Z("containerView");
            throw null;
        }
        taskListContainerView.setClipChildren(false);
        if (i6 == 1) {
            xVar = new x(getContext(), null);
        } else if (i6 != 2) {
            xVar = (i6 == 3 || i6 == 4) ? new y1(getContext(), null) : new j0(getContext(), null);
        } else {
            xVar = new n0(getContext(), null);
        }
        this.B = xVar;
        xVar.setForegroundGravity(17);
        TaskListContainerView taskListContainerView2 = this.A;
        if (taskListContainerView2 == null) {
            gi.k.Z("containerView");
            throw null;
        }
        f fVar = this.B;
        if (fVar == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        taskListContainerView2.addView(fVar, 0);
        TaskListContainerView taskListContainerView3 = this.A;
        if (taskListContainerView3 == null) {
            gi.k.Z("containerView");
            throw null;
        }
        TaskListViewModel taskListViewModelG = g();
        f fVar2 = this.B;
        if (fVar2 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        View root = eVar.getRoot();
        gi.k.l(root, "emptyMessageContainer.root");
        gi.k.m(taskListViewModelG, "taskListViewModel");
        taskListContainerView3.f7284j = fVar2;
        taskListContainerView3.f7285k = root;
        f fVar3 = this.B;
        if (fVar3 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        TaskListViewModel taskListViewModelG2 = g();
        gi.k.m(taskListViewModelG2, "viewModel");
        fVar3.setTaskListViewModel(taskListViewModelG2);
        ne.a aVar3 = fVar3.f14345e;
        if (aVar3 != null) {
            TaskListViewModel taskListViewModel = fVar3.getTaskListViewModel();
            gi.k.m(taskListViewModel, "viewModel");
            aVar3.f18174h = taskListViewModel;
        }
        f().f14486e = i6;
        u0 u0VarF = f();
        f fVar4 = this.B;
        if (fVar4 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        j1 j1Var = new j1(0, fVar4);
        k1 k1Var = new k1(fVar4);
        f fVar5 = this.B;
        if (fVar5 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        j1 j1Var2 = new j1(1, fVar5);
        u0VarF.getClass();
        u0VarF.w = j1Var;
        u0VarF.f14502x = k1Var;
        u0VarF.f14503y = j1Var2;
        f fVar6 = this.B;
        if (fVar6 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        fVar6.setAdapter(f());
        LogTagBuildersKt.info(this, "updateLayout: " + i6);
        if (i6 == 1) {
            getContext();
            gridLayoutManager = new GridLayoutManager(2, 0, true);
        } else if (i6 == 2) {
            gridLayoutManager = new StackLayoutManager(getContext(), this.f14446o, getHoneyPotScope());
        } else if (i6 == 3 || i6 == 4) {
            getContext();
            gridLayoutManager = new LinearLayoutManager(1, true);
        } else {
            getContext();
            gridLayoutManager = new LinearLayoutManager(0, true);
        }
        this.D = gridLayoutManager;
        f fVar7 = this.B;
        if (fVar7 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        fVar7.setLayoutManager(gridLayoutManager);
        ke.d dVar = this.E;
        if (dVar != null) {
            f fVar8 = this.B;
            if (fVar8 == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            fVar8.removeItemDecoration(dVar);
        }
        Context context = getContext();
        gi.k.m(context, "context");
        if (i6 == 1) {
            aVar2 = new ke.a(context);
        } else if (i6 == 2) {
            aVar2 = new ke.c(context, 1);
        } else if (i6 != 3) {
            aVar2 = i6 != 4 ? new ke.b(context) : new ke.c(context, 0);
        } else {
            aVar2 = new ke.c(context, 2);
        }
        this.E = aVar2;
        f fVar9 = this.B;
        if (fVar9 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        fVar9.addItemDecoration(aVar2);
        b0 b0Var = this.overviewCommandController;
        if (b0Var == null) {
            gi.k.Z("overviewCommandController");
            throw null;
        }
        f fVar10 = this.B;
        if (fVar10 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        TaskListViewModel taskListViewModelG3 = g();
        OverviewEventHandler overviewEventHandler = this.f14439h;
        gi.k.m(overviewEventHandler, "overviewEventHandler");
        gi.k.m(taskListViewModelG3, "taskListViewModel");
        sf.b bVar = this.f14441j;
        gi.k.m(bVar, "subViewsFullscreenProgress");
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(fVar10), null, null, new a0(overviewEventHandler, b0Var, new WeakReference(fVar10), taskListViewModelG3, bVar, null), 3, null);
        u uVarE = e();
        f fVar11 = this.B;
        if (fVar11 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        TaskListViewModel taskListViewModelG4 = g();
        u0 u0VarF2 = f();
        gi.k.m(taskListViewModelG4, "vm");
        gi.k.m(u0VarF2, "helper");
        LogTagBuildersKt.info(uVarE, "init vm: " + taskListViewModelG4 + ", this: " + uVarE);
        uVarE.f14482m = fVar11;
        uVarE.f14483n = taskListViewModelG4;
        gi.k.l(fVar11.getEdgeEffectFactory(), "rv.edgeEffectFactory");
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new l1(this, e(), null), 3, null);
        n nVarD = d();
        u uVarE2 = e();
        TaskListViewModel taskListViewModelG5 = g();
        TaskViewModel taskViewModel = (TaskViewModel) this.f14451t.getValue();
        gi.k.m(taskListViewModelG5, "taskListViewModel");
        gi.k.m(taskViewModel, "taskViewModel");
        nVarD.f14415j = uVarE2;
        nVarD.f14416k = taskListViewModelG5;
        nVarD.f14417l = taskViewModel;
        CoroutineScope coroutineScope = nVarD.f14418m;
        if (coroutineScope != null) {
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
        }
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(nVarD.f14413h);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new j(nVarD, taskListViewModelG5, taskViewModel, uVarE2, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new k(uVarE2, nVarD, null), 3, null);
        nVarD.f14418m = CoroutineScope;
        if (taskListViewModelG5.f7315d0) {
            LogTagBuildersKt.info(nVarD, "sendTaskViewRects by init");
            nVarD.d();
        }
        Flow flowFlowCombine = FlowKt.flowCombine(g().K, this.f14442k, new m1(this, aVar, null));
        TaskListContainerView taskListContainerView4 = this.A;
        if (taskListContainerView4 == null) {
            gi.k.Z("containerView");
            throw null;
        }
        FlowKt.launchIn(flowFlowCombine, ViewExtensionKt.getViewScope(taskListContainerView4));
        f fVar12 = this.B;
        if (fVar12 == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        Flow flowFlowCombine2 = FlowKt.flowCombine(fVar12.getRecentsViewPaddingBottom(), this.f14443l, new n1(this, aVar, null));
        TaskListContainerView taskListContainerView5 = this.A;
        if (taskListContainerView5 != null) {
            FlowKt.launchIn(flowFlowCombine2, ViewExtensionKt.getViewScope(taskListContainerView5));
        } else {
            gi.k.Z("containerView");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        int currentAdapterPosition;
        LogTagBuildersKt.info(this, "onDestroy(), enterWidth: " + g().f7312a0);
        f fVar = this.B;
        if (fVar == null) {
            gi.k.Z("recentsView");
            throw null;
        }
        fVar.g();
        TaskListViewModel taskListViewModelG = g();
        if (g().f7312a0 == 0) {
            f fVar2 = this.B;
            if (fVar2 == null) {
                gi.k.Z("recentsView");
                throw null;
            }
            currentAdapterPosition = fVar2.getCurrentAdapterPosition();
        } else {
            currentAdapterPosition = 0;
        }
        taskListViewModelG.Y = currentAdapterPosition;
        super.onDestroy();
        n nVarD = d();
        CoroutineScope coroutineScope = nVarD.f14418m;
        if (coroutineScope != null) {
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
        }
        CoroutineScope coroutineScope2 = nVarD.f14419n;
        if (coroutineScope2 != null) {
            CoroutineScopeKt.cancel$default(coroutineScope2, null, 1, null);
        }
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent == null) {
            return false;
        }
        if ((keyEvent.getKeyCode() != 4 && keyEvent.getKeyCode() != 111) || keyEvent.getAction() != 1) {
            return false;
        }
        f fVar = this.B;
        if (fVar != null) {
            fVar.e();
            return true;
        }
        gi.k.Z("recentsView");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.tasklist.presentation.TaskListPot$onViewCreated$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                LogTagBuildersKt.info(this.f7291e, "onPause() called");
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                q1 q1Var = this.f7291e;
                LogTagBuildersKt.info(q1Var, "onResume() called");
                if (q1Var.e().b() == 0) {
                    q1Var.g().o();
                }
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onStop(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                q1 q1Var = this.f7291e;
                LogTagBuildersKt.info(q1Var, "onStop() called");
                TaskListContainerView taskListContainerView = q1Var.A;
                if (taskListContainerView == null) {
                    k.Z("containerView");
                    throw null;
                }
                if (taskListContainerView.f7286l != null) {
                    LogTagBuildersKt.info(taskListContainerView, "resetView");
                    View view = taskListContainerView.f7286l;
                    if (view == null) {
                        k.Z("animateView");
                        throw null;
                    }
                    view.setTranslationY(0.0f);
                    View view2 = taskListContainerView.f7286l;
                    if (view2 == null) {
                        k.Z("animateView");
                        throw null;
                    }
                    ViewExtensionKt.setScale(view2, 1.0f);
                }
                f fVar = q1Var.B;
                if (fVar == null) {
                    k.Z("recentsView");
                    throw null;
                }
                fVar.g();
                q1Var.g().y();
                q1Var.g().k();
            }
        });
        TaskListViewModel taskListViewModelG = g();
        Context context = getContext();
        taskListViewModelG.getClass();
        TaskListViewModel.h(context);
    }
}
