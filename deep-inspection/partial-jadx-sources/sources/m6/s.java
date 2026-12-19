package m6;

import android.animation.Animator;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.chip.SeslExpandableContainer;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import eb.i1;
import eb.m2;
import ka.y1;
import of.y;
import xb.m0;
import xd.r0;

/* JADX INFO: loaded from: classes.dex */
public final class s implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17530e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f17531h;

    public /* synthetic */ s(int i6, Object obj) {
        this.f17530e = i6;
        this.f17531h = obj;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        int i6 = this.f17530e;
        Object obj = this.f17531h;
        switch (i6) {
            case 0:
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                ((kotlin.jvm.internal.v) obj).f16615e = true;
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            case 5:
                gi.k.m(animator, "animator");
                break;
            case 6:
                gi.k.m(animator, "animator");
                break;
            case 7:
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info((m0) obj, "cancel pageEditPanelAnimation");
                break;
            case 8:
                gi.k.m(animator, "animator");
                break;
            case 9:
                gi.k.m(animator, "animator");
                break;
            case 10:
                gi.k.m(animator, "animator");
                break;
            case 11:
                gi.k.m(animator, "animator");
                break;
            case 12:
                gi.k.m(animator, "animator");
                break;
            case 13:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f17530e;
        Object obj = this.f17531h;
        switch (i6) {
            case 0:
                SeslExpandableContainer seslExpandableContainer = (SeslExpandableContainer) obj;
                if (seslExpandableContainer.f5113k) {
                    seslExpandableContainer.getChildAt(1).setAlpha(1.0f);
                } else {
                    seslExpandableContainer.f5110h.setAlpha(1.0f);
                }
                seslExpandableContainer.f5113k = !seslExpandableContainer.f5113k;
                seslExpandableContainer.a();
                seslExpandableContainer.f5111i.setExpanded(seslExpandableContainer.f5113k);
                return;
            case 1:
                gi.k.m(animator, "animator");
                ((r8.n) obj).f21377n = null;
                return;
            case 2:
                gi.k.m(animator, "animator");
                return;
            case 3:
                gi.k.m(animator, "animator");
                AnimatableRecyclerView animatableRecyclerView = (AnimatableRecyclerView) obj;
                ViewGroup.LayoutParams layoutParams = animatableRecyclerView.getLayoutParams();
                layoutParams.height = -2;
                animatableRecyclerView.setLayoutParams(layoutParams);
                return;
            case 4:
                gi.k.m(animator, "animator");
                y1 y1Var = (y1) obj;
                ga.c cVar = y1Var.f16424v;
                if (cVar == null) {
                    gi.k.Z("applistContainerBinding");
                    throw null;
                }
                int childCount = cVar.f12092h.getChildCount();
                for (int i10 = 0; i10 < childCount; i10++) {
                    ga.c cVar2 = y1Var.f16424v;
                    if (cVar2 == null) {
                        gi.k.Z("applistContainerBinding");
                        throw null;
                    }
                    View childAt = cVar2.f12092h.getChildAt(i10);
                    if (childAt != null && (childAt instanceof ViewGroup)) {
                        for (View view : k9.a.B((ViewGroup) childAt)) {
                            view.setScaleX(1.0f);
                            view.setScaleY(1.0f);
                            view.setAlpha(1.0f);
                        }
                    }
                }
                return;
            case 5:
                gi.k.m(animator, "animator");
                return;
            case 6:
                gi.k.m(animator, "animator");
                return;
            case 7:
                gi.k.m(animator, "animator");
                return;
            case 8:
                gi.k.m(animator, "animator");
                ((um.a) obj).mo181invoke();
                return;
            case 9:
                gi.k.m(animator, "animator");
                ((CellLayout.LayoutParams) obj).setLockedToGrid(true);
                return;
            case 10:
                gi.k.m(animator, "animator");
                ic.o oVar = (ic.o) obj;
                LogTagBuildersKt.info(oVar, "dropAnimation doOnEnd()");
                HotseatCellLayout hotseatCellLayout = oVar.f14263h;
                int i11 = HotseatCellLayout.w;
                hotseatCellLayout.y(true);
                oVar.f14263h.setDropAnimationRunning(false);
                return;
            case 11:
                gi.k.m(animator, "animator");
                return;
            case 12:
                gi.k.m(animator, "animator");
                ((r0) obj).R = false;
                return;
            case 13:
                gi.k.m(animator, "animator");
                ((ie.f) obj).getTaskListViewModel().v(1.0f);
                return;
            default:
                gi.k.m(animator, "animator");
                y yVar = (y) obj;
                yVar.f19383i = 0.9f;
                yVar.f19384j = 0.0f;
                yVar.f19377c.mo181invoke();
                yVar.f19378d.invoke(yVar);
                return;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f17530e) {
            case 0:
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            case 5:
                gi.k.m(animator, "animator");
                break;
            case 6:
                gi.k.m(animator, "animator");
                break;
            case 7:
                gi.k.m(animator, "animator");
                break;
            case 8:
                gi.k.m(animator, "animator");
                break;
            case 9:
                gi.k.m(animator, "animator");
                break;
            case 10:
                gi.k.m(animator, "animator");
                break;
            case 11:
                gi.k.m(animator, "animator");
                break;
            case 12:
                gi.k.m(animator, "animator");
                break;
            case 13:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f17530e;
        Object obj = this.f17531h;
        switch (i6) {
            case 0:
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            case 5:
                gi.k.m(animator, "animator");
                m2 m2Var = (m2) obj;
                LogTagBuildersKt.info(m2Var, "icon remove anim started " + m2Var.f9458e.d0());
                break;
            case 6:
                gi.k.m(animator, "animator");
                ((i1) obj).g();
                break;
            case 7:
                gi.k.m(animator, "animator");
                break;
            case 8:
                gi.k.m(animator, "animator");
                break;
            case 9:
                gi.k.m(animator, "animator");
                break;
            case 10:
                gi.k.m(animator, "animator");
                break;
            case 11:
                gi.k.m(animator, "animator");
                ((View) obj).setVisibility(0);
                break;
            case 12:
                gi.k.m(animator, "animator");
                break;
            case 13:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
