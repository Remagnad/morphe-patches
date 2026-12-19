package r8;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Stack;
import kotlin.jvm.internal.v;
import kotlin.jvm.internal.z;
import ra.g0;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21349e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21350h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21351i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f21352j;

    public /* synthetic */ h(Object obj, Object obj2, int i6, Object obj3) {
        this.f21349e = i6;
        this.f21350h = obj;
        this.f21351i = obj2;
        this.f21352j = obj3;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        HoneyState honeyState;
        int i6 = this.f21349e;
        Object obj = this.f21352j;
        Object obj2 = this.f21351i;
        Object obj3 = this.f21350h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                n nVar = (n) obj3;
                nVar.a((HoneyScreen.Name) obj2, true);
                nVar.b().updateLastBackgroundEffect(((HoneyScreen) obj).getContextHash());
                Stack stack = nVar.f21372i;
                if (!stack.isEmpty()) {
                    ((HoneyScreen) stack.peek()).onCancelScreenAnimation();
                }
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                g0 g0Var = (g0) obj3;
                ra.h hVar = g0Var.f21498v;
                if (!(hVar != null && hVar.f21505d) || hVar == null || (honeyState = hVar.f21503b) == null) {
                    honeyState = (HoneyState) ((z) obj2).f16619e;
                }
                LogTagBuildersKt.info(g0Var, "doOnCancel " + honeyState);
                if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
                    ra.h hVar2 = g0Var.f21498v;
                    g0Var.r(hVar2 != null && hVar2.f21505d ? 0.0f : 1.0f, honeyState, (um.f) obj);
                    break;
                }
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f21349e;
        Object obj = this.f21352j;
        Object obj2 = this.f21351i;
        Object obj3 = this.f21350h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info((AppscreenContainerView) obj3, "drag anim end");
                ((um.a) obj2).mo181invoke();
                ArrayList<View> arrayList = new ArrayList();
                Iterator it = ((ArrayList) obj).iterator();
                while (it.hasNext()) {
                    View view = ((DragItem) it.next()).getView();
                    if (view != null) {
                        arrayList.add(view);
                    }
                }
                for (View view2 : arrayList) {
                    IconView iconView = view2 instanceof IconView ? (IconView) view2 : null;
                    if (iconView != null) {
                        iconView.onEndDragAnimation();
                    }
                    ViewExtensionKt.removeFromParent(view2);
                    view2.setFocusable(1);
                    view2.setTranslationX(0.0f);
                    view2.setTranslationY(0.0f);
                    view2.setScaleX(1.0f);
                    view2.setScaleY(1.0f);
                    view2.setElevation(0.0f);
                }
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info((HomeView) obj3, "drag anim end");
                ((um.a) obj2).mo181invoke();
                ArrayList<View> arrayList2 = new ArrayList();
                Iterator it2 = ((ArrayList) obj).iterator();
                while (it2.hasNext()) {
                    View view3 = ((DragItem) it2.next()).getView();
                    if (view3 != null) {
                        arrayList2.add(view3);
                    }
                }
                for (View view4 : arrayList2) {
                    IconView iconView2 = view4 instanceof IconView ? (IconView) view4 : null;
                    if (iconView2 != null) {
                        iconView2.onEndDragAnimation();
                    }
                    ViewExtensionKt.removeFromParent(view4);
                    view4.setFocusable(1);
                    view4.setTranslationX(0.0f);
                    view4.setTranslationY(0.0f);
                    view4.setScaleX(1.0f);
                    view4.setScaleY(1.0f);
                    view4.setElevation(0.0f);
                }
                break;
            case 4:
                gi.k.m(animator, "animator");
                if (!((v) obj3).f16615e) {
                    ((um.a) obj2).mo181invoke();
                }
                ((HotseatCellLayout) obj).f6966p = null;
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f21349e) {
            case 0:
                gi.k.m(animator, "animator");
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
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f21349e) {
            case 0:
                gi.k.m(animator, "animator");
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
            default:
                gi.k.m(animator, "animator");
                boolean zD = gi.k.d((FolderType) this.f21350h, FolderType.PopupType.INSTANCE);
                Object obj = this.f21351i;
                Object obj2 = this.f21352j;
                if (!zD) {
                    Honey.DefaultImpls.doOnStateChangeStart$default((yi.i) obj, (HoneyState) obj2, 300L, false, 4, null);
                }
                if (gi.k.d((HoneyState) obj2, yi.i.E)) {
                    ((yi.i) obj).G().show();
                }
                break;
        }
    }
}
