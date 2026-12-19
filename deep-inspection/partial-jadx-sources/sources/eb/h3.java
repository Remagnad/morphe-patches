package eb;

import android.animation.ValueAnimator;
import android.util.Size;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.iconview.IconView;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class h3 implements i1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f9391e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconView f9392h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final hb.i0 f9393i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final qh.a f9394j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f9395k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g3 f9396l;

    public h3(View view, IconView iconView, hb.i0 i0Var, qh.a aVar) {
        gi.k.m(view, "container");
        gi.k.m(i0Var, "viewModel");
        gi.k.m(aVar, SALoggingUtils.SA_POSITION);
        this.f9391e = view;
        this.f9392h = iconView;
        this.f9393i = i0Var;
        this.f9394j = aVar;
        this.f9395k = new ArrayList();
    }

    @Override // eb.i1
    public final void a(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
    }

    @Override // eb.i1
    public final void b() {
    }

    @Override // eb.i1
    public final void c(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "state");
        h(j10, z2);
    }

    @Override // eb.i1
    public final void d(long j10, boolean z2) {
        h(j10, z2);
    }

    @Override // eb.i1
    public final void destroy() {
        this.f9395k.clear();
    }

    @Override // eb.i1
    public final void e(float f10) {
        for (f3 f3Var : this.f9395k) {
            float f11 = 1.0f;
            float f12 = f10 > 1.0f ? 1.0f : f10;
            if (0.0f >= f12) {
                f12 = 0.0f;
            }
            g3 g3Var = f3Var.f9370b.f9396l;
            ValueAnimator valueAnimator = f3Var.f9369a;
            if (g3Var != null) {
                float duration = valueAnimator.getDuration() / g3Var.f9378a;
                if (duration > 1.0f) {
                    duration = 1.0f;
                }
                if (f12 <= duration) {
                    f12 /= duration;
                    f11 = f12;
                }
            } else {
                f11 = f12;
            }
            valueAnimator.setCurrentFraction(f11);
        }
    }

    @Override // eb.i1
    public final void f(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        this.f9393i.n(honeyState, 1.0f);
    }

    @Override // eb.i1
    public final void g() {
    }

    public final void h(long j10, boolean z2) {
        boolean z3;
        int i6;
        ArrayList arrayList = this.f9395k;
        arrayList.clear();
        hb.i0 i0Var = this.f9393i;
        cb.h hVar = i0Var.H;
        if (hVar != null) {
            int[] iArr = new int[2];
            IconView iconView = this.f9392h;
            iconView.getLocationOnScreen(iArr);
            boolean z9 = (i0Var.f0() && !i0Var.S0()) || i0Var.P == 7;
            cb.i iVar = hVar.f4426t;
            b4 b4VarT = this.f9394j.t(hVar.f4420n, new c4(iArr, new Size(iVar.f4428b, iVar.f4429c), new Size(iVar.d(), iVar.c()), hVar.a().getCutout(), this.f9392h, iVar.v(), iVar.w(), iconView.getResources().getDimensionPixelSize(R.dimen.popup_position_min_gap_tablet), hVar.f4421o, hVar.a().getInsets(), (int) hVar.f4413e.getResources().getFraction(R.fraction.multi_select_panel_total_layout_height_ratio_tablet, hVar.f4422p, 1)), z9, false);
            View view = this.f9391e;
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            if (hVar.f4421o) {
                layoutParams2.rightMargin = b4VarT.f9294b;
            } else {
                layoutParams2.leftMargin = b4VarT.f9294b;
            }
            layoutParams2.topMargin = b4VarT.f9293a;
            view.setPivotX(b4VarT.f9296d);
            view.setPivotY(b4VarT.f9295c);
            z3 = z2;
            this.f9396l = new g3(j10, z3);
            i6 = 2;
        } else {
            z3 = z2;
            i6 = 2;
        }
        float[] fArr = new float[i6];
        // fill-array-data instruction
        fArr[0] = 0.0f;
        fArr[1] = 1.0f;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fArr);
        valueAnimatorOfFloat.addUpdateListener(new e3(this, z3, valueAnimatorOfFloat));
        valueAnimatorOfFloat.setInterpolator(gb.a.f12113f);
        valueAnimatorOfFloat.setDuration(200L);
        arrayList.add(new f3(this, valueAnimatorOfFloat));
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat2.addUpdateListener(new e3(z3, valueAnimatorOfFloat2, this));
        valueAnimatorOfFloat2.setInterpolator(gb.a.f12108a);
        valueAnimatorOfFloat2.setDuration(350L);
        arrayList.add(new f3(this, valueAnimatorOfFloat2));
    }
}
