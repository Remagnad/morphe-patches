package qe;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.util.Property;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.animation.LinearInterpolator;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.a0;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import gl.t;
import ie.u0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import y0.g1;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements oe.b, LogTag {
    public float A;
    public boolean B;
    public boolean C;
    public int D;
    public final mm.j E;
    public re.a F;
    public boolean G;
    public final ne.e H;
    public final boolean I;
    public final re.g J;
    public boolean K;
    public final mm.j L;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RecyclerView f20890e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m f20891h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f20892i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f20893j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f20894k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f20895l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final VelocityTracker f20896m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public q f20897n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ObjectAnimator f20898o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ValueAnimator f20899p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ValueAnimator f20900q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f20901r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f20902s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f20903t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f20904u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f20905v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public View f20906x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final sf.b f20907y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final sf.g f20908z;

    public k(ie.f fVar, m mVar) {
        gi.k.m(mVar, "touchController");
        this.f20890e = fVar;
        this.f20891h = mVar;
        this.f20892i = "SwipeAnimator";
        VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
        gi.k.l(velocityTrackerObtain, "obtain()");
        this.f20896m = velocityTrackerObtain;
        this.f20901r = -1;
        this.f20902s = -1;
        this.f20903t = -1;
        this.f20904u = -1;
        this.f20905v = -1;
        this.w = -1;
        this.E = gi.k.G(new j(this, 1 == true ? 1 : 0));
        Context context = fVar.getContext();
        gi.k.l(context, "rv.context");
        this.F = new re.a(context);
        this.H = new ne.e();
        this.L = gi.k.G(new j(this, 0));
        Object obj = EntryPoints.get(fVar.getContext().getApplicationContext(), re.c.class);
        gi.k.l(obj, "get(\n            rv.cont…int::class.java\n        )");
        t tVar = (t) ((re.c) obj);
        this.f20907y = (sf.b) tVar.R0.get();
        this.J = tVar.n0();
        this.f20908z = (sf.g) tVar.S0.get();
        this.I = fVar.getResources().getConfiguration().getLayoutDirection() == 1;
    }

    public final boolean a() {
        x1 layoutManager = this.f20890e.getLayoutManager();
        if (layoutManager != null) {
            return layoutManager.h();
        }
        return false;
    }

    public final void b() {
        int i6 = 1;
        if (this.f20894k) {
            if (this.C) {
                f();
                return;
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.A, 0.0f);
            valueAnimatorOfFloat.setDuration(120L);
            valueAnimatorOfFloat.setInterpolator(je.b.f15503f);
            valueAnimatorOfFloat.addUpdateListener(new g1(8, valueAnimatorOfFloat, this));
            valueAnimatorOfFloat.addListener(new a0(this));
            valueAnimatorOfFloat.start();
            this.f20900q = valueAnimatorOfFloat;
            return;
        }
        if (this.G) {
            LogTagBuildersKt.info(this, "dismiss cancel by key");
            View view = this.f20906x;
            if (view == null) {
                gi.k.Z("targetView");
                throw null;
            }
            view.setAlpha(1.0f);
            View view2 = this.f20906x;
            if (view2 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            uh.a.b0(view2, a(), 0.0f);
            if (c().c()) {
                View view3 = this.f20906x;
                if (view3 == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                RecyclerView recyclerView = this.f20890e;
                e(recyclerView, view3, 0.0f);
                recyclerView.scrollToPosition(this.f20903t);
            }
            f();
            this.G = false;
            return;
        }
        View view4 = this.f20906x;
        if (view4 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        q qVar = new q(view4, this.H);
        this.f20897n = qVar;
        TypedValue typedValue = new TypedValue();
        TypedValue typedValue2 = new TypedValue();
        View view5 = this.f20906x;
        if (view5 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        Resources resources = view5.getContext().getResources();
        gi.k.l(resources, "targetView.context.resources");
        resources.getValue(R.dimen.dismiss_cancel_task_trans_y_stiffness, typedValue, true);
        resources.getValue(R.dimen.dismiss_cancel_task_trans_y_damping_ratio, typedValue2, true);
        r rVar = new r(0.0f);
        rVar.a(typedValue2.getFloat());
        rVar.b(typedValue.getFloat());
        qVar.f1943s = rVar;
        View view6 = this.f20906x;
        if (view6 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        float alpha = view6.getAlpha();
        View view7 = this.f20906x;
        if (view7 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        qVar.b(new com.honeyspace.ui.common.b(this, uh.a.I(view7, a()), alpha, i6));
        qVar.a(new ne.d(i6, this));
        qVar.i();
        LogTagBuildersKt.info(this, "dismiss cancel animation start");
    }

    public final oe.a c() {
        return (oe.a) this.E.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void d(View view, MotionEvent motionEvent) {
        int width;
        boolean zC;
        gi.k.m(motionEvent, "ev");
        boolean zA = a();
        m mVar = this.f20891h;
        int i6 = zA ? ((p) mVar).f20919m.y : ((p) mVar).f20919m.x;
        VelocityTracker velocityTracker = this.f20896m;
        velocityTracker.addMovement(motionEvent);
        int action = motionEvent.getAction();
        final RecyclerView recyclerView = this.f20890e;
        if (action != 1) {
            if (action == 2) {
                float f10 = i6 + this.f20893j;
                if (!this.f20894k ? !a() || ((p) mVar).f20919m.y <= 0 : !a() || ((p) mVar).f20919m.y > 0) {
                    LogTagBuildersKt.info(this, "resetWhenDirectionChanged");
                    View view2 = this.f20906x;
                    if (view2 == null) {
                        gi.k.Z("targetView");
                        throw null;
                    }
                    view2.setTranslationY(0.0f);
                    View view3 = this.f20906x;
                    if (view3 == null) {
                        gi.k.Z("targetView");
                        throw null;
                    }
                    view3.setAlpha(1.0f);
                    if (c().c()) {
                        LogTagBuildersKt.info(this, "reset: scroll to " + this.f20903t);
                        recyclerView.scrollToPosition(this.f20903t);
                    }
                    this.f20894k = !this.f20894k;
                    this.f20895l = true;
                    gi.k.k(recyclerView, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.RecentsViewOperation");
                    ((b) recyclerView).b(0.0f);
                    if (!this.f20894k) {
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new g(this, null), 3, null);
                    }
                }
                if (!a()) {
                    view.setTranslationX(f10);
                } else if (!this.f20894k) {
                    view.setTranslationY(f10);
                }
                if (!this.f20894k) {
                    c().e(view, f10);
                    g();
                    return;
                }
                if (this.C) {
                    return;
                }
                re.b bVar = re.b.f21652f;
                if (bVar == null) {
                    gi.k.Z("instance");
                    throw null;
                }
                int iHeight = bVar.f21654b.height();
                View view4 = this.f20906x;
                if (view4 == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                float bottom = f10 / (iHeight - view4.getBottom());
                float f11 = bottom <= 1.0f ? bottom : 1.0f;
                this.A = f11 >= 0.0f ? f11 : 0.0f;
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new d(this, null), 3, null);
                boolean z2 = this.A >= 0.5f;
                if (this.B != z2) {
                    this.B = z2;
                    View view5 = this.f20906x;
                    if (view5 != null) {
                        view5.performHapticFeedback(1, 1);
                        return;
                    } else {
                        gi.k.Z("targetView");
                        throw null;
                    }
                }
                return;
            }
            if (action != 3) {
                return;
            }
        }
        velocityTracker.computeCurrentVelocity(1000);
        if (this.f20894k && this.C) {
            f();
            return;
        }
        float yVelocity = a() ? velocityTracker.getYVelocity() : velocityTracker.getXVelocity();
        if (a()) {
            View view6 = this.f20906x;
            if (view6 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            width = view6.getHeight();
        } else {
            View view7 = this.f20906x;
            if (view7 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            width = view7.getWidth();
        }
        float f12 = width * 0.5f;
        float f13 = i6 + this.f20893j;
        if (this.f20902s == -1) {
            zC = false;
        } else {
            Object adapter = recyclerView.getAdapter();
            gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener");
            zC = ((u0) ((a) adapter)).c(this.f20902s);
        }
        boolean z3 = this.f20894k;
        boolean z9 = this.f20895l;
        float f14 = this.A;
        StringBuilder sb2 = new StringBuilder("onDragEnd() => isSwipeDown: ");
        sb2.append(z3);
        sb2.append(", dirChanged: ");
        sb2.append(z9);
        sb2.append(", velocity: ");
        android.support.v4.media.e.z(sb2, yVelocity, ", threshold: ", f12, ", delta: ");
        sb2.append(f13);
        sb2.append(", currentProgress: ");
        sb2.append(f14);
        LogTagBuildersKt.info(this, sb2.toString());
        if (this.f20894k) {
            float f15 = this.A;
            if (f15 < 0.5f && yVelocity < 2000.0f) {
                b();
            } else {
                KeyEvent.Callback callback = this.f20906x;
                if (callback == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                TaskView taskView = (TaskView) ((l) callback);
                ie.f recentsView = taskView.getRecentsView();
                if (recentsView != null) {
                    recentsView.a(taskView);
                }
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f15, 1.0f);
                valueAnimatorOfFloat.setDuration(120L);
                valueAnimatorOfFloat.setInterpolator(je.b.f15503f);
                valueAnimatorOfFloat.addUpdateListener(new g1(7, taskView, valueAnimatorOfFloat));
                valueAnimatorOfFloat.addListener(new androidx.appcompat.widget.e(11, taskView));
                valueAnimatorOfFloat.start();
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new e(this, null), 3, null);
            }
        } else {
            if (this.G || zC || yVelocity > 0.0f || (Math.abs(yVelocity) < 2000.0f && Math.abs(f12) > Math.abs(f13))) {
                b();
                this.K = false;
            } else {
                final View view8 = this.f20906x;
                if (view8 == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                final int i10 = -(a() ? view8.getHeight() : view8.getWidth());
                ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view8, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, view8.getAlpha(), 0.0f));
                gi.k.l(objectAnimatorOfPropertyValuesHolder, "ofPropertyValuesHolder(\n…ha, HIDE_ALPHA)\n        )");
                objectAnimatorOfPropertyValuesHolder.setDuration(300L);
                LinearInterpolator linearInterpolator = je.b.f15506i;
                objectAnimatorOfPropertyValuesHolder.setInterpolator(linearInterpolator);
                this.f20898o = objectAnimatorOfPropertyValuesHolder;
                objectAnimatorOfPropertyValuesHolder.addListener(new q6.b(recyclerView, view8, this));
                if (c().c()) {
                    objectAnimatorOfPropertyValuesHolder.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: qe.c
                        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                            View view9 = view8;
                            gi.k.m(view9, "$targetView");
                            k kVar = this;
                            gi.k.m(kVar, "this$0");
                            RecyclerView recyclerView2 = recyclerView;
                            gi.k.m(recyclerView2, "$rv");
                            gi.k.m(valueAnimator, "valueAnimator");
                            float animatedFraction = valueAnimator.getAnimatedFraction() * i10;
                            uh.a.b0(view9, kVar.a(), animatedFraction);
                            kVar.e(recyclerView2, view9, animatedFraction);
                            kVar.g();
                        }
                    });
                }
                Context context = recyclerView.getContext();
                gi.k.l(context, "rv.context");
                Object[] objArr = {Integer.valueOf(recyclerView.indexOfChild(view8))};
                tf.d dVar = new tf.d(context);
                tf.a aVar = new tf.a();
                aVar.f23049a = "Close an app";
                aVar.f23050b = objArr;
                tf.d.a(dVar, aVar);
                float f16 = i10;
                float fMapToRange = RangeMapperUtils.INSTANCE.mapToRange(Math.min(Math.abs(uh.a.I(view8, a()) - 10.0f), Math.abs(f16)), 0.0f, Math.abs(f16), 0.0f, 1.0f, linearInterpolator);
                ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(fMapToRange, 1.0f);
                this.f20899p = valueAnimatorOfFloat2;
                if (valueAnimatorOfFloat2 != null) {
                    valueAnimatorOfFloat2.setDuration((long) ((1 - fMapToRange) * 300));
                    int i11 = 12;
                    valueAnimatorOfFloat2.addUpdateListener(new a7.g(i11, this));
                    valueAnimatorOfFloat2.addListener(new androidx.appcompat.widget.e(i11, this));
                    valueAnimatorOfFloat2.setInterpolator(linearInterpolator);
                    valueAnimatorOfFloat2.start();
                }
            }
        }
        this.B = false;
    }

    public final void e(RecyclerView recyclerView, View view, float f10) {
        View view2;
        gi.k.m(recyclerView, "recyclerView");
        if (!c().c() || c().d(this.f20902s, this.f20903t)) {
            return;
        }
        float fMin = Math.min(Math.abs(f10 / view.getHeight()), 1.0f);
        if (this.f20905v == 0) {
            return;
        }
        boolean z2 = this.w == 0;
        k1 adapter = recyclerView.getAdapter();
        Integer numValueOf = adapter != null ? Integer.valueOf(adapter.getItemCount()) : null;
        gi.k.j(numValueOf);
        int iIntValue = numValueOf.intValue() - 1;
        int iMin = z2 ? Math.min(this.f20902s + 1, iIntValue) : 0;
        if (!z2) {
            iIntValue = Math.max(0, this.f20902s - 1);
        }
        if (iMin > iIntValue) {
            return;
        }
        int i6 = iMin;
        while (true) {
            t2 t2VarFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i6);
            if (t2VarFindViewHolderForAdapterPosition != null) {
                View view3 = t2VarFindViewHolderForAdapterPosition.itemView;
                gi.k.l(view3, "it.itemView");
                boolean z3 = this.w == 1;
                if (iMin == iIntValue) {
                    view2 = view;
                } else {
                    t2 t2VarFindViewHolderForAdapterPosition2 = recyclerView.findViewHolderForAdapterPosition(z3 ? i6 + 1 : i6 - 1);
                    if (t2VarFindViewHolderForAdapterPosition2 == null || (view2 = t2VarFindViewHolderForAdapterPosition2.itemView) == null) {
                        view2 = view3;
                    }
                }
                int iA = c().a(view3, view2);
                float fB = c().b(view3, view2);
                view3.setTranslationX(iA * fMin);
                view3.setTranslationZ(fB * fMin);
                if (this.f20905v != 1) {
                    float fA = this.F.a(view3, view3.getTranslationX());
                    se.r rVar = t2VarFindViewHolderForAdapterPosition instanceof se.r ? (se.r) t2VarFindViewHolderForAdapterPosition : null;
                    if (rVar != null) {
                        rVar.q(fA);
                    }
                }
            }
            if (i6 == iIntValue) {
                return;
            } else {
                i6++;
            }
        }
    }

    public final void f() {
        View view;
        LogTagBuildersKt.info(this, "resetViewAndValues");
        RecyclerView recyclerView = this.f20890e;
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new f(this, null), 3, null);
        View view2 = this.f20906x;
        if (view2 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        view2.setTranslationZ(0.0f);
        if (c().c()) {
            View view3 = this.f20906x;
            if (view3 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            view3.setAlpha(1.0f);
            View view4 = this.f20906x;
            if (view4 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            uh.a.b0(view4, a(), 0.0f);
            this.f20902s = -1;
            this.f20903t = -1;
            this.f20904u = -1;
            this.f20905v = -1;
            this.w = -1;
            this.f20901r = -1;
            k1 adapter = recyclerView.getAdapter();
            gi.k.j(adapter);
            int itemCount = adapter.getItemCount();
            for (int i6 = 0; i6 < itemCount; i6++) {
                t2 t2VarFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i6);
                if (t2VarFindViewHolderForAdapterPosition != null && (view = t2VarFindViewHolderForAdapterPosition.itemView) != null) {
                    view.setTranslationX(0.0f);
                    view.setTranslationZ(0.0f);
                }
            }
        }
    }

    public final void g() {
        int width;
        VelocityTracker velocityTracker = this.f20896m;
        velocityTracker.computeCurrentVelocity(1000);
        float yVelocity = a() ? velocityTracker.getYVelocity() : velocityTracker.getXVelocity();
        if (a()) {
            View view = this.f20906x;
            if (view == null) {
                gi.k.Z("targetView");
                throw null;
            }
            width = view.getHeight();
        } else {
            View view2 = this.f20906x;
            if (view2 == null) {
                gi.k.Z("targetView");
                throw null;
            }
            width = view2.getWidth();
        }
        int i6 = -width;
        RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
        View view3 = this.f20906x;
        if (view3 == null) {
            gi.k.Z("targetView");
            throw null;
        }
        float f10 = i6;
        float fMapToRange = rangeMapperUtils.mapToRange(Math.min(Math.abs(uh.a.I(view3, a())), Math.abs(f10)), 0.0f, Math.abs(f10), 0.0f, 1.0f, je.b.f15506i);
        if (yVelocity < 0.0f && fMapToRange > 0.5f && !this.K) {
            this.J.e(re.g.f21665k);
            this.K = true;
        }
        if (yVelocity <= 0.0f || fMapToRange >= 0.5f || !this.K) {
            return;
        }
        this.K = false;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20892i;
    }
}
