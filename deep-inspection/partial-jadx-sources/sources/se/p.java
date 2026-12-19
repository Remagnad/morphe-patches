package se;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.Observer;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.sec.android.app.launcher.R;
import ie.r0;
import ie.s0;
import java.time.Duration;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends j {
    public static final PathInterpolator J = new PathInterpolator(0.3f, 0.7f, 0.3f, 0.7f);
    public static final PathInterpolator K = new PathInterpolator(1.0f, 0.07f, 1.0f, 0.1f);
    public static final PathInterpolator L = new PathInterpolator(0.2f, 0.9f, 0.2f, 0.9f);
    public static final PathInterpolator M = new PathInterpolator(1.0f, 0.4f, 1.0f, 0.4f);
    public static final PathInterpolator N = new PathInterpolator(0.4f, 0.3f, 0.1f, 1.0f);
    public static final PathInterpolator O = new PathInterpolator(0.7f, 0.0f, 0.7f, 0.0f);
    public final re.d G;
    public final o H;
    public final o I;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r2v3, types: [se.o] */
    /* JADX WARN: Type inference failed for: r2v4, types: [se.o] */
    public p(de.i iVar, LifecycleOwner lifecycleOwner, TaskViewModel taskViewModel, TaskListViewModel taskListViewModel, int i6, qh.a aVar, r0 r0Var, r0 r0Var2, r0 r0Var3, s0 s0Var) {
        super(iVar, lifecycleOwner, taskViewModel, taskListViewModel, i6, aVar, r0Var, r0Var2, r0Var3, s0Var);
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(taskViewModel, "taskViewModel");
        gi.k.m(taskListViewModel, "taskListViewModel");
        gi.k.m(aVar, "taskLockDelegator");
        gi.k.m(r0Var, "taskIconDelegator");
        gi.k.m(r0Var2, "taskSceneDelegator");
        gi.k.m(r0Var3, "digitalWellBeingDelegator");
        Context context = iVar.getRoot().getContext();
        gi.k.l(context, "binding.root.context");
        this.G = new re.d(context);
        final int i10 = 0;
        this.H = new Observer(this) { // from class: se.o

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ p f22523b;

            {
                this.f22523b = this;
            }

            @Override // androidx.lifecycle.Observer
            public final void onChanged(Object obj) {
                int i11 = i10;
                p pVar = this.f22523b;
                switch (i11) {
                    case 0:
                        Float f10 = (Float) obj;
                        gi.k.m(pVar, "this$0");
                        float fT = pVar.itemView.getParent() != null ? pVar.t() : 1.0f;
                        TextView textView = pVar.B;
                        if (textView != null) {
                            textView.setAlpha(p.L(fT) * f10.floatValue());
                        }
                        TextView textView2 = pVar.B;
                        if (textView2 != null) {
                            gi.k.l(f10, "alphaOnTask");
                            ViewExtensionKt.setScale(textView2, f10.floatValue());
                            break;
                        }
                        break;
                    default:
                        Float f11 = (Float) obj;
                        gi.k.m(pVar, "this$0");
                        float fT2 = pVar.itemView.getParent() != null ? pVar.t() : 1.0f;
                        pVar.f22503y.setAlpha(k9.c.n(fT2 > 1.0f ? InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR().getInterpolation(fT2 - 1.0f) + 1.0f : p.N.getInterpolation(fT2), 0.0f, 1.0f) * f11.floatValue());
                        break;
                }
            }
        };
        final int i11 = 1;
        this.I = new Observer(this) { // from class: se.o

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ p f22523b;

            {
                this.f22523b = this;
            }

            @Override // androidx.lifecycle.Observer
            public final void onChanged(Object obj) {
                int i12 = i11;
                p pVar = this.f22523b;
                switch (i12) {
                    case 0:
                        Float f10 = (Float) obj;
                        gi.k.m(pVar, "this$0");
                        float fT = pVar.itemView.getParent() != null ? pVar.t() : 1.0f;
                        TextView textView = pVar.B;
                        if (textView != null) {
                            textView.setAlpha(p.L(fT) * f10.floatValue());
                        }
                        TextView textView2 = pVar.B;
                        if (textView2 != null) {
                            gi.k.l(f10, "alphaOnTask");
                            ViewExtensionKt.setScale(textView2, f10.floatValue());
                            break;
                        }
                        break;
                    default:
                        Float f11 = (Float) obj;
                        gi.k.m(pVar, "this$0");
                        float fT2 = pVar.itemView.getParent() != null ? pVar.t() : 1.0f;
                        pVar.f22503y.setAlpha(k9.c.n(fT2 > 1.0f ? InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR().getInterpolation(fT2 - 1.0f) + 1.0f : p.N.getInterpolation(fT2), 0.0f, 1.0f) * f11.floatValue());
                        break;
                }
            }
        };
    }

    public static float L(float f10) {
        float interpolation;
        if (f10 > 1.0f) {
            interpolation = 1.0f - O.getInterpolation(RangeMapperUtils.INSTANCE.mapRange(f10 - 1.0f, 0.0f, 0.5f, 0.0f, 3.0f, InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR()));
        } else {
            RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
            InterpolatorUtil.Companion companion = InterpolatorUtil.Companion;
            interpolation = companion.getLINEAR_INTERPOLATOR().getInterpolation(rangeMapperUtils.mapRange(f10, 0.5f, 0.9f, 0.0f, 1.0f, companion.getLINEAR_INTERPOLATOR()));
        }
        return k9.c.n(interpolation, 0.0f, 1.0f);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // se.j
    public final void A(float f10) {
        float fL = L(f10);
        DigitalWellBeing digitalWellBeing = this.A;
        digitalWellBeing.setAlpha(fL);
        Duration duration = (Duration) D().f9710f.getValue();
        if (duration != null) {
            hi.a.f1(digitalWellBeing, duration);
        }
    }

    @Override // se.j
    public final void B(float f10) {
        float interpolation;
        if (f10 > 1.0f) {
            interpolation = InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR().getInterpolation(f10 - 1.0f) + 1.0f;
        } else {
            interpolation = L.getInterpolation(RangeMapperUtils.INSTANCE.mapRange(f10, 0.0f, 0.5f, 0.0f, 1.0f, InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR()));
        }
        float fN = k9.c.n(interpolation, 0.0f, 1.0f);
        TaskSceneView taskSceneView = this.f22504z;
        taskSceneView.setAlpha(fN);
        float fN2 = k9.c.n(1.0f - f10, 0.0f, 0.4f);
        taskSceneView.setColorFilter(fN2 > 1.0f ? InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR().getInterpolation(fN2 - 1.0f) + 1.0f : M.getInterpolation(fN2));
    }

    @Override // se.j
    public final void C(float f10) {
        float fMapRange;
        if (f10 > 1.0f) {
            fMapRange = k9.c.n(K.getInterpolation(RangeMapperUtils.INSTANCE.mapRange(f10 - 1.0f, 0.0f, 0.5f, 0.0f, 1.0f, InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR())) + 1.0f, 1.0f, 1.03f);
        } else {
            fMapRange = RangeMapperUtils.INSTANCE.mapRange(f10, 0.0f, 1.0f, 0.96f, 1.0f, J);
        }
        this.f22502x.setScrollScale(fMapRange);
    }

    @Override // se.j
    public final Observer E() {
        return this.I;
    }

    @Override // se.j
    public final Observer F() {
        return this.H;
    }

    @Override // se.j
    public final void H() {
        super.H();
        this.f22504z.setAlpha(1.0f);
        this.f22503y.setAlpha(1.0f);
        TextView textView = this.B;
        if (textView == null) {
            return;
        }
        textView.setAlpha(1.0f);
    }

    @Override // se.j
    public final void I() {
        View view = this.C;
        ViewGroup.LayoutParams layoutParams = view != null ? view.getLayoutParams() : null;
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.gravity = 8388691;
            layoutParams2.setMarginStart(this.f22528i.getDimensionPixelSize(R.dimen.task_lock_button_margin_side));
            View view2 = this.C;
            if (view2 == null) {
                return;
            }
            view2.setLayoutParams(layoutParams2);
        }
    }

    @Override // se.j
    public final void J() {
        this.f22495p.f7352y.observe(this.f22493n, this.I);
    }

    @Override // se.j
    public final void K(TextView textView) {
        this.f22495p.f7352y.observe(this.f22493n, this.H);
    }

    @Override // se.j, se.r
    public final void q(float f10) {
        C(f10);
        B(f10);
        this.f22503y.setAlpha(k9.c.n(f10 > 1.0f ? InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR().getInterpolation(f10 - 1.0f) + 1.0f : N.getInterpolation(f10), 0.0f, 1.0f));
        TextView textView = this.B;
        if (textView != null) {
            textView.setAlpha(L(f10));
        }
        A(f10);
    }

    @Override // se.r
    public final re.a s() {
        return this.G;
    }
}
