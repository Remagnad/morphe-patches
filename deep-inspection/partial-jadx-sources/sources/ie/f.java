package ie;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Point;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import androidx.appcompat.widget.b3;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t2;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f extends RecyclerView implements LogTag, k0, qe.b, v0 {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f14344u = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ne.a f14345e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f14346h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f14347i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f14348j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f14349k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public qe.p f14350l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final VelocityTracker f14351m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f14352n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TaskListViewModel f14353o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final x0 f14354p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public AnimatorSet f14355q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f14356r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableStateFlow f14357s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f14358t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r0v3, types: [ie.e] */
    public f(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.f14346h = i4.e.n(context, 29);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        gi.k.l(viewConfiguration, "get(context)");
        this.f14349k = viewConfiguration.getScaledTouchSlop() * viewConfiguration.getScaledTouchSlop();
        this.f14350l = new qe.p(this, new kotlin.jvm.internal.q(this) { // from class: ie.e
            {
                super(this, f.class, "isScrolling", "isScrolling()Z", 0);
            }

            @Override // kotlin.jvm.internal.q, bn.k
            public final Object get() {
                return Boolean.valueOf(((f) this.receiver).f14352n);
            }
        });
        VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
        gi.k.l(velocityTrackerObtain, "obtain()");
        this.f14351m = velocityTrackerObtain;
        this.f14355q = new AnimatorSet();
        this.f14356r = "BaseRecentsView";
        this.f14357s = StateFlowKt.MutableStateFlow(0);
        this.f14358t = android.support.v4.media.e.i(context) == 1;
        setWillNotDraw(false);
        setClipToPadding(false);
        setClipChildren(false);
        setOverScrollMode(0);
        setLayoutDirection(3);
        t(context);
        this.f14354p = new x0(context, this);
        setFocusable(false);
    }

    private final float getCurrentVelocity() {
        VelocityTracker velocityTracker = this.f14351m;
        return (float) Math.hypot(velocityTracker.getXVelocity(), velocityTracker.getYVelocity());
    }

    private final int getRunningTaskIndex() {
        TaskView runningTaskView = getRunningTaskView();
        if (runningTaskView != null) {
            return indexOfChild(runningTaskView);
        }
        return -1;
    }

    public static ObjectAnimator h(View view) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.TRANSLATION_X, 0.0f);
        gi.k.l(objectAnimatorOfFloat, "ofFloat(view, View.TRANSLATION_X, 0f)");
        return objectAnimatorOfFloat;
    }

    public static void j(f fVar, int i6, int i10) {
        boolean z2 = (i10 & 1) != 0;
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        fVar.getTaskListViewModel().q(i6, z2);
    }

    public abstract void A(int i6, int i10);

    @Override // qe.b
    public abstract void a(View view);

    @Override // qe.b
    public abstract void b(float f10);

    @Override // android.view.View
    public final void computeScroll() {
        super.computeScroll();
        if (getTaskListViewModel().R) {
            return;
        }
        ne.a aVar = this.f14345e;
        if (aVar != null) {
            aVar.a();
        }
        for (se.r rVar : new cn.i(k9.a.B(this), new n8.b(7, this))) {
            rVar.q(rVar.t());
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0059  */
    /* JADX WARN: Code duplicated, block: B:145:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:163:0x030c  */
    /* JADX WARN: Code duplicated, block: B:194:0x03eb  */
    /* JADX WARN: Code duplicated, block: B:197:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:32:0x00ab  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        View view;
        boolean z3;
        int i6;
        boolean z9;
        re.a aVar;
        int i10;
        int i11;
        char c3;
        int i12;
        int i13;
        boolean z10;
        gi.k.m(motionEvent, "event");
        VelocityTracker velocityTracker = this.f14351m;
        velocityTracker.addMovement(motionEvent);
        int i14 = 0;
        if (motionEvent.getAction() == 0) {
            ne.a aVar2 = this.f14345e;
            if (aVar2 != null) {
                c6.a aVar3 = aVar2.f18175i;
                if (aVar3.c()) {
                    z10 = false;
                } else {
                    Object obj = aVar3.f4108c;
                    int i15 = ((ne.f) obj).f18189c - ((ne.f) obj).f18188b;
                    Object obj2 = aVar3.f4109d;
                    int i16 = ((ne.f) obj2).f18189c - ((ne.f) obj2).f18188b;
                    int i17 = (i16 * i16) + (i15 * i15);
                    ViewConfiguration viewConfiguration = ViewConfiguration.get(aVar2.f18173e.getContext());
                    gi.k.l(viewConfiguration, "get(view.context)");
                    if (i17 > viewConfiguration.getScaledTouchSlop() * viewConfiguration.getScaledTouchSlop()) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                }
            } else {
                z10 = false;
            }
            this.f14352n = z10;
            ne.a aVar4 = this.f14345e;
            if (aVar4 != null) {
                aVar4.e();
            }
            stopScroll();
            if (findChildViewUnder(motionEvent.getX(), motionEvent.getY()) == null) {
                this.f14347i = motionEvent.getX();
                this.f14348j = motionEvent.getY();
            }
        } else if (motionEvent.getAction() == 1) {
            velocityTracker.computeCurrentVelocity(1000);
            if (velocityTracker.getXVelocity() == 0.0f) {
                LogTagBuildersKt.info(this, "fling in dispatchTouchEvent");
                fling(0, 0);
            } else {
                if ((velocityTracker.getYVelocity() == 0.0f) || this.f14352n) {
                    LogTagBuildersKt.info(this, "fling in dispatchTouchEvent");
                    fling(0, 0);
                }
            }
            if (findChildViewUnder(motionEvent.getX(), motionEvent.getY()) == null) {
                float x2 = this.f14347i - motionEvent.getX();
                float y2 = this.f14348j - motionEvent.getY();
                if ((y2 * y2) + (x2 * x2) <= this.f14349k) {
                    e();
                }
            }
        }
        qe.p pVar = this.f14350l;
        if (pVar != null) {
            int actionMasked = motionEvent.getActionMasked();
            Point point = pVar.f20919m;
            Point point2 = pVar.f20918l;
            Point point3 = pVar.f20917k;
            Point point4 = pVar.f20916j;
            if (actionMasked == 0) {
                pVar.f20925s = motionEvent.getPointerId(0);
                point4.set((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
                point3.set(point4.x, point4.y);
                point2.set(0, 0);
                point.set(0, 0);
            } else if (actionMasked == 2) {
                int iFindPointerIndex = motionEvent.findPointerIndex(pVar.f20925s);
                if (iFindPointerIndex != -1) {
                    int rawX = (int) motionEvent.getRawX(iFindPointerIndex);
                    int rawY = (int) motionEvent.getRawY(iFindPointerIndex);
                    if (rawX >= 0 && rawY >= 0) {
                        point2.set(rawX - point3.x, rawY - point3.y);
                        point.set(rawX - point4.x, rawY - point4.y);
                        point3.set(rawX, rawY);
                    }
                }
            } else if (actionMasked == 6) {
                int actionIndex = motionEvent.getActionIndex();
                if (motionEvent.getPointerId(actionIndex) == pVar.f20925s) {
                    boolean z11 = actionIndex == 0;
                    if (z11) {
                        i13 = 1;
                    } else {
                        if (z11) {
                            throw new androidx.fragment.app.y();
                        }
                        i13 = 0;
                    }
                    point4.set(((int) motionEvent.getRawX(i13)) - (point3.x - point4.x), ((int) motionEvent.getRawY(i13)) - (point3.y - point4.y));
                    point3.set((int) motionEvent.getRawX(i13), (int) motionEvent.getRawY(i13));
                    pVar.f20925s = motionEvent.getPointerId(i13);
                }
            }
            int action = motionEvent.getAction();
            um.a aVar5 = pVar.f20914h;
            RecyclerView recyclerView = pVar.f20913e;
            qe.k kVar = pVar.f20923q;
            if (action != 0) {
                if (action == 1) {
                    if (b3.g(pVar.f20924r) == 1 && (view = pVar.f20921o) != null) {
                        kVar.d(view, motionEvent);
                    }
                } else if (action == 2) {
                    if (b3.g(pVar.f20924r) != 1) {
                        z3 = false;
                    } else {
                        View view2 = pVar.f20921o;
                        if (view2 != null) {
                            kVar.d(view2, motionEvent);
                        }
                        z3 = true;
                    }
                    if (!z3) {
                        float x10 = motionEvent.getX();
                        float y10 = motionEvent.getY();
                        int i18 = point.x;
                        int i19 = point.y;
                        androidx.recyclerview.widget.x1 layoutManager = recyclerView.getLayoutManager();
                        if (layoutManager != null) {
                            i6 = layoutManager.h() ? i18 : i19;
                            if (layoutManager.h()) {
                                i18 = i19;
                            }
                        } else {
                            i18 = 0;
                            i6 = 0;
                        }
                        if (((Boolean) aVar5.mo181invoke()).booleanValue() || pVar.f20920n || Math.abs(i18) <= pVar.f20922p) {
                            pVar.f20924r = 1;
                        } else {
                            if (Math.abs(i18) <= Math.abs(i6)) {
                                z9 = true;
                            } else {
                                if (kVar.D == 2) {
                                    pVar.f20921o = recyclerView.findChildViewUnder(x10, y10);
                                }
                                View view3 = pVar.f20921o;
                                if (view3 != null) {
                                    LogTagBuildersKt.info(pVar, "Swipe started: " + view3);
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new qe.n(pVar, null), 3, null);
                                    pVar.f20924r = 2;
                                    RecyclerView recyclerView2 = kVar.f20890e;
                                    if (recyclerView2.getChildCount() == 0) {
                                        z9 = true;
                                    } else {
                                        kVar.f20906x = view3;
                                        Object adapter = recyclerView2.getAdapter();
                                        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener");
                                        kVar.D = ((u0) ((qe.a) adapter)).f14486e;
                                        qe.b bVar = (qe.b) recyclerView2;
                                        bVar.a(view3);
                                        int childAdapterPosition = recyclerView2.getChildAdapterPosition(view3);
                                        kVar.f20902s = childAdapterPosition;
                                        if (childAdapterPosition == -1) {
                                            LogTagBuildersKt.info(kVar, "return: targetIdx is invalid");
                                        } else {
                                            if (kVar.f20903t == -1) {
                                                kVar.f20903t = ((f) bVar).getCurrentAdapterPosition();
                                            }
                                            if (kVar.f20904u == -1) {
                                                int i20 = kVar.f20902s;
                                                int i21 = kVar.f20903t;
                                                if (i20 == i21) {
                                                    i11 = 1;
                                                } else {
                                                    i11 = i20 < i21 ? 2 : 0;
                                                }
                                                kVar.f20904u = i11;
                                            }
                                            if (kVar.f20905v == -1) {
                                                int i22 = kVar.f20904u;
                                                int i23 = kVar.f20902s;
                                                androidx.recyclerview.widget.k1 adapter2 = recyclerView2.getAdapter();
                                                gi.k.j(adapter2);
                                                if (adapter2.getItemCount() == 1) {
                                                    i10 = 0;
                                                } else if (kVar.c().f() || i22 == 1) {
                                                    i10 = 2;
                                                } else if (kVar.f20902s == 0) {
                                                    i10 = 0;
                                                } else {
                                                    androidx.recyclerview.widget.k1 adapter3 = recyclerView2.getAdapter();
                                                    Integer numValueOf = adapter3 != null ? Integer.valueOf(adapter3.getItemCount()) : null;
                                                    gi.k.j(numValueOf);
                                                    if (i23 == numValueOf.intValue() - 1) {
                                                        i10 = 0;
                                                    } else {
                                                        i10 = 1;
                                                    }
                                                }
                                                kVar.f20905v = i10;
                                            }
                                            if (kVar.w == -1) {
                                                int i24 = kVar.f20904u;
                                                int i25 = kVar.f20902s;
                                                androidx.recyclerview.widget.k1 adapter4 = recyclerView2.getAdapter();
                                                Integer numValueOf2 = adapter4 != null ? Integer.valueOf(adapter4.getItemCount()) : null;
                                                gi.k.j(numValueOf2);
                                                int iIntValue = numValueOf2.intValue() - 1;
                                                if (i25 == iIntValue && i24 == 1) {
                                                    i14 = 1;
                                                } else {
                                                    if ((1 <= i25 && i25 < iIntValue) && i24 == 2) {
                                                        i14 = 1;
                                                    }
                                                }
                                                kVar.w = i14;
                                            }
                                            if (kVar.f20901r == -1) {
                                                kVar.f20901r = ((RecentStyler) kVar.L.getValue()).getRecent().getValue().getPageSpacing();
                                            }
                                            if (kVar.D == 2) {
                                                Context context = recyclerView2.getContext();
                                                gi.k.l(context, "rv.context");
                                                aVar = new re.d(context);
                                            } else {
                                                Context context2 = recyclerView2.getContext();
                                                gi.k.l(context2, "rv.context");
                                                aVar = new re.a(context2);
                                            }
                                            kVar.F = aVar;
                                            int i26 = kVar.f20902s;
                                            int i27 = kVar.f20903t;
                                            int i28 = kVar.f20904u;
                                            int i29 = kVar.f20905v;
                                            int i30 = kVar.w;
                                            int i31 = kVar.D;
                                            StringBuilder sbS = android.support.v4.media.e.s("targetIdx = ", i26, ", centerIdx = ", i27, ", posOnScreen = ");
                                            i4.e.u(sbS, i28, ", animType = ", i29, ", scrollDir = ");
                                            i4.e.u(sbS, i30, ", layoutType = ", i31, ", isRTL = ");
                                            sbS.append(kVar.I);
                                            LogTagBuildersKt.info(kVar, sbS.toString());
                                        }
                                        kVar.f20896m.clear();
                                        kVar.f20893j = uh.a.I(view3, kVar.a());
                                        kVar.f20894k = kVar.a() && ((qe.p) kVar.f20891h).f20919m.y > 0;
                                        int childAdapterPosition2 = recyclerView2.getChildAdapterPosition(view3);
                                        int currentAdapterPosition = ((f) bVar).getCurrentAdapterPosition();
                                        if (childAdapterPosition2 == currentAdapterPosition) {
                                            c3 = 1;
                                        } else {
                                            c3 = childAdapterPosition2 < currentAdapterPosition ? (char) 2 : (char) 0;
                                        }
                                        boolean z12 = c3 != 1 && ((i12 = kVar.D) == 0 || i12 == 2);
                                        kVar.C = z12;
                                        kVar.f20895l = false;
                                        LogTagBuildersKt.info(kVar, "init() => isSwipeDown: " + kVar.f20894k + ", isSwipeDownBlocked: " + z12 + ", targetView: " + view3);
                                        z9 = true;
                                    }
                                } else {
                                    z9 = true;
                                }
                            }
                            pVar.f20920n = z9;
                        }
                    }
                } else if (action == 3) {
                    if (b3.g(pVar.f20924r) == 1) {
                        kVar.d(view, motionEvent);
                    }
                }
                i14 = 0;
            } else {
                recyclerView.stopScroll();
                pVar.f20924r = 1;
                pVar.f20920n = false;
                if (!((Boolean) aVar5.mo181invoke()).booleanValue()) {
                    pVar.f20921o = recyclerView.findChildViewUnder(motionEvent.getX(), motionEvent.getY());
                }
                kVar.G = false;
                androidx.dynamicanimation.animation.q qVar = kVar.f20897n;
                if (qVar != null && qVar.f1930f) {
                    qVar.c();
                    kVar.f20897n = null;
                }
                ValueAnimator valueAnimator = kVar.f20899p;
                if (valueAnimator != null && valueAnimator.isRunning()) {
                    valueAnimator.cancel();
                    kVar.f20899p = null;
                }
                ValueAnimator valueAnimator2 = kVar.f20900q;
                if (valueAnimator2 != null && valueAnimator2.isRunning()) {
                    valueAnimator2.cancel();
                    kVar.f20900q = null;
                }
                i14 = 0;
            }
            z2 = true;
            if ((pVar.f20924r == 2 ? 1 : i14) == 1) {
                i14 = 1;
            }
        } else {
            z2 = true;
        }
        return i14 != 0 ? z2 : super.dispatchTouchEvent(motionEvent);
    }

    public final void e() {
        LogTagBuildersKt.info(this, "backKeyPressed, runningTaskId: " + getRunningTaskId());
        qe.p pVar = this.f14350l;
        if (pVar != null) {
            pVar.f20923q.G = true;
        }
        androidx.recyclerview.widget.k1 adapter = getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
        if (((u0) adapter).e(getRunningTaskId()) && getRunningTaskId() != -1) {
            List list = (List) getTaskListViewModel().f().getValue();
            if (!(list != null && list.isEmpty())) {
                if (gi.k.d(getTaskListViewModel().w.getValue(), Boolean.TRUE)) {
                    LogTagBuildersKt.info(this, "failed launchRunningTask by gesture active");
                    return;
                }
                int runningTaskId = getRunningTaskId();
                if (runningTaskId == -1) {
                    return;
                }
                androidx.recyclerview.widget.k1 adapter2 = getAdapter();
                gi.k.k(adapter2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
                q(((u0) adapter2).a(runningTaskId));
                return;
            }
        }
        TaskListViewModel.r(getTaskListViewModel(), 0, 2);
    }

    public boolean f(int i6, int i10) {
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final boolean fling(int i6, int i10) {
        if (i6 != 0) {
            JankWrapper.INSTANCE.begin(this, JankWrapper.CUJ.RECENTS_SCROLLING);
        }
        androidx.recyclerview.widget.k1 adapter = getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
        ((u0) adapter).f14488i.f7371v = getCurrentVelocity();
        ne.a aVar = this.f14345e;
        return aVar != null ? aVar.b(i6, i10) : super.fling(i6, i10);
    }

    public final void g() {
        for (View view : k9.a.B(this)) {
            gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView");
            ((TaskView) view).getIconView().a();
        }
    }

    public int getCurrentAdapterPosition() {
        int left = getLeft();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        int right = getRight() + (left - (layoutParams instanceof ViewGroup.MarginLayoutParams ? y0.j.c((ViewGroup.MarginLayoutParams) layoutParams) : 0));
        ViewGroup.LayoutParams layoutParams2 = getLayoutParams();
        int iB = (right - (layoutParams2 instanceof ViewGroup.MarginLayoutParams ? y0.j.b((ViewGroup.MarginLayoutParams) layoutParams2) : 0)) / 2;
        View childAt = getChildAt(0);
        int i6 = Integer.MAX_VALUE;
        for (View view : k9.a.B(this)) {
            int iAbs = Math.abs(iB - ((view.getRight() + view.getLeft()) / 2));
            if (i6 > iAbs) {
                childAt = view;
                i6 = iAbs;
            }
        }
        return getChildAdapterPosition(childAt);
    }

    public int getEnterAnimPrepareTaskCount() {
        return 2;
    }

    public final AnimatorSet getEnteringAnimatorSet() {
        return this.f14355q;
    }

    public int getFirstBindingCompleteTaskCount() {
        return 3;
    }

    public final TaskView getNextTaskView() {
        return l(getRunningTaskIndex() + 1);
    }

    public final MutableStateFlow<Integer> getRecentsViewPaddingBottom() {
        return this.f14357s;
    }

    public int getRunningTaskId() {
        return getTaskListViewModel().Z;
    }

    public final TaskView getRunningTaskView() {
        return m(getRunningTaskId());
    }

    public final ne.a getSnapScrollHelper() {
        return this.f14345e;
    }

    public final RecentStyler getStyler() {
        return (RecentStyler) this.f14346h.getValue();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f14356r;
    }

    public final TaskListViewModel getTaskListViewModel() {
        TaskListViewModel taskListViewModel = this.f14353o;
        if (taskListViewModel != null) {
            return taskListViewModel;
        }
        gi.k.Z("taskListViewModel");
        throw null;
    }

    public final qe.p getTouchController() {
        return this.f14350l;
    }

    public final void i(View view, int i6, boolean z2) {
        gi.k.m(view, "targetView");
        LogTagBuildersKt.info(this, "dismissRemovedTask " + i6);
        ObjectAnimator objectAnimatorR = k9.a.r(this, view);
        objectAnimatorR.addListener(new c(this, i6, view, z2));
        objectAnimatorR.start();
    }

    public abstract AnimatorSet k(boolean z2, um.a aVar);

    public final TaskView l(int i6) {
        View childAt = getChildAt(i6);
        if (childAt instanceof TaskView) {
            return (TaskView) childAt;
        }
        return null;
    }

    public final TaskView m(int i6) {
        for (View view : k9.a.B(this)) {
            gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView");
            TaskView taskView = (TaskView) view;
            List<Task> tasks = taskView.getTasks();
            boolean z2 = false;
            if (!(tasks instanceof Collection) || !tasks.isEmpty()) {
                Iterator<T> it = tasks.iterator();
                while (it.hasNext()) {
                    if (((Task) it.next()).key.f4893id == i6) {
                        z2 = true;
                        break;
                    }
                }
            }
            if (z2) {
                return taskView;
            }
        }
        return null;
    }

    public boolean n(TaskView taskView) {
        gi.k.m(taskView, "taskView");
        return false;
    }

    public void o() {
        Integer num;
        int currentAdapterPosition = getCurrentAdapterPosition();
        if (currentAdapterPosition == -1) {
            LogTagBuildersKt.info(this, "launchCurrentTask invalid position");
            TaskListViewModel taskListViewModel = getTaskListViewModel();
            if ((taskListViewModel.f7320h0 && gi.k.d(taskListViewModel.f7324j0.getValue(), Boolean.TRUE) && (num = (Integer) taskListViewModel.f7329m.get(TaskListViewModel.F0).getValue()) != null && num.intValue() == 1) && getChildCount() > 0) {
                currentAdapterPosition = 0;
            } else if (getChildCount() > 1) {
                currentAdapterPosition = 1;
            }
        }
        q(currentAdapterPosition);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        Iterator it = k9.a.B(this).iterator();
        while (it.hasNext()) {
            t2 childViewHolder = getChildViewHolder((View) it.next());
            gi.k.k(childViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.viewholder.TaskViewHolder");
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0045, code lost:
    
        if ((r2 == 0.0f) == false) goto L20;
     */
    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float f10;
        float axisValue;
        gi.k.m(motionEvent, "event");
        if ((motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8) {
            if ((motionEvent.getMetaState() & 1) != 0) {
                axisValue = motionEvent.getAxisValue(9);
                f10 = 0.0f;
            } else {
                f10 = -motionEvent.getAxisValue(9);
                axisValue = motionEvent.getAxisValue(10);
            }
            if (axisValue == 0.0f) {
            }
            if (axisValue > 0.0f || f10 > 0.0f) {
                y();
            } else {
                x();
            }
            return true;
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    public void p(TaskView taskView) {
        if (this.f14355q.isRunning()) {
            LogTagBuildersKt.info(this, "launchTask() enteringAnimator cancel");
            this.f14355q.cancel();
        }
        Context context = getContext();
        gi.k.l(context, "context");
        String packageName = taskView.getTasks().get(0).key.getPackageName();
        gi.k.l(packageName, "taskView.tasks[0].key.packageName");
        Object[] objArr = {Integer.valueOf(indexOfChild(taskView)), packageName, "Tap"};
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Open recent app";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
    }

    public final void q(int i6) {
        int i10 = -1;
        if (i6 == -1) {
            LogTagBuildersKt.warn(this, "launchTaskByPosition failed");
            return;
        }
        LogTagBuildersKt.info(this, "launchTaskByPosition: " + i6);
        androidx.recyclerview.widget.k1 adapter = getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
        ArrayList arrayList = ((u0) adapter).f14494o;
        if (!arrayList.isEmpty() && i6 != -1) {
            i10 = ((Task) ((ee.b) arrayList.get(i6)).f9705a.get(0)).key.f4893id;
        }
        TaskView taskViewM = m(i10);
        if (taskViewM != null && f(getCurrentAdapterPosition(), i6)) {
            p(taskViewM);
            return;
        }
        ne.a aVar = this.f14345e;
        if (aVar != null) {
            aVar.e();
        }
        addOnScrollListener(new b(i6));
        smoothScrollToPosition(i6);
    }

    public void r(View view, float f10) {
        view.setTranslationX(f10);
    }

    public abstract boolean s(int i6);

    public final void setEnteringAnimatorSet(AnimatorSet animatorSet) {
        gi.k.m(animatorSet, "<set-?>");
        this.f14355q = animatorSet;
    }

    public final void setSnapScrollHelper(ne.a aVar) {
        this.f14345e = aVar;
    }

    public final void setTaskListViewModel(TaskListViewModel taskListViewModel) {
        gi.k.m(taskListViewModel, "<set-?>");
        this.f14353o = taskListViewModel;
    }

    public final void setTouchController(qe.p pVar) {
        this.f14350l = pVar;
    }

    public abstract void t(Context context);

    public void u() {
        this.f14350l = null;
        setAdapter(null);
    }

    public void v() {
    }

    public final void w(int i6, um.a aVar) {
        gi.k.m(aVar, "showTaskMenu");
        if (i6 == -1 || !s(i6)) {
            aVar.mo181invoke();
        } else {
            addOnScrollListener(new d(this, aVar));
            super.smoothScrollToPosition(i6);
        }
    }

    public abstract void x();

    public abstract void y();

    public final boolean z(int i6) {
        return super.fling(i6, 0);
    }
}
