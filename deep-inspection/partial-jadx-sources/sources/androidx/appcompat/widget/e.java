package androidx.appcompat.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import android.view.WindowInsetsAnimationController;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;
import com.google.android.material.behavior.HideBottomViewOnScrollBehavior;
import com.google.android.material.transformation.ExpandableTransformationBehavior;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.samsung.app.honeyspace.edge.ui.view.CocktailSettingView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1017e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1018h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f1017e = i6;
        this.f1018h = obj;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        int i6 = this.f1017e;
        Object obj = this.f1018h;
        switch (i6) {
            case 0:
                ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) obj;
                actionBarOverlayLayout.C = null;
                actionBarOverlayLayout.f765q = false;
                break;
            case 12:
                gi.k.m(animator, "animation");
                ObjectAnimator objectAnimator = ((qe.k) obj).f20898o;
                if (objectAnimator != null && objectAnimator.isRunning()) {
                    objectAnimator.cancel();
                    break;
                }
                break;
            case 14:
                super.onAnimationCancel(animator);
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f1017e;
        Object obj = this.f1018h;
        switch (i6) {
            case 0:
                ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) obj;
                actionBarOverlayLayout.C = null;
                actionBarOverlayLayout.f765q = false;
                return;
            case 1:
                androidx.recyclerview.widget.x2 x2Var = (androidx.recyclerview.widget.x2) obj;
                x2Var.f3547y = !x2Var.f3547y;
                return;
            case 2:
                ((r3.r) obj).n();
                animator.removeListener(this);
                return;
            case 3:
                s3.b bVar = (s3.b) obj;
                ArrayList arrayList = new ArrayList(bVar.f21933k);
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    ColorStateList colorStateList = ((l6.a) arrayList.get(i10)).f16726b.f16738u;
                    if (colorStateList != null) {
                        s0.b.h(bVar, colorStateList);
                    }
                }
                return;
            case 4:
                super.onAnimationEnd(animator);
                SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = (SeslImmersiveScrollBehavior) obj;
                View view = seslImmersiveScrollBehavior.K;
                if (view != null) {
                    view.setTranslationY(0.0f);
                }
                WindowInsetsAnimationController windowInsetsAnimationController = seslImmersiveScrollBehavior.T;
                if (windowInsetsAnimationController != null) {
                    windowInsetsAnimationController.finish(true);
                    return;
                }
                return;
            case 5:
                ((HideBottomViewOnScrollBehavior) obj).f5020d = null;
                return;
            case 6:
            default:
                super.onAnimationEnd(animator);
                return;
            case 7:
                android.support.v4.media.e.w(obj);
                throw null;
            case 8:
                w8.h0 h0Var = (w8.h0) obj;
                if (((ValueAnimator) h0Var.f24862c) == animator) {
                    h0Var.f24862c = null;
                    return;
                }
                return;
            case 9:
                a7.i iVar = (a7.i) obj;
                iVar.q();
                iVar.f183o.start();
                return;
            case 10:
                ((ExpandableTransformationBehavior) obj).f5440b = null;
                return;
            case 11:
                gi.k.m(animator, "animation");
                TaskView taskView = (TaskView) obj;
                LogTagBuildersKt.info(taskView, "launch task by swipe down");
                TaskView.c(taskView, false, false, null, null, 14);
                return;
            case 12:
                gi.k.m(animator, "animation");
                ObjectAnimator objectAnimator = ((qe.k) obj).f20898o;
                if (objectAnimator != null) {
                    objectAnimator.end();
                    return;
                }
                return;
            case 13:
                gi.k.m(animator, "animation");
                WorkspaceCellLayout workspaceCellLayout = (WorkspaceCellLayout) obj;
                workspaceCellLayout.l();
                Drawable background = workspaceCellLayout.getBackground();
                LayerDrawable layerDrawable = background instanceof LayerDrawable ? (LayerDrawable) background : null;
                if (layerDrawable != null) {
                    layerDrawable.setBounds(new Rect(0, 0, workspaceCellLayout.getWidth(), workspaceCellLayout.getHeight()));
                    return;
                }
                return;
            case 14:
                super.onAnimationEnd(animator);
                ((CocktailSettingView) obj).a();
                return;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f1017e;
        Object obj = this.f1018h;
        switch (i6) {
            case 3:
                s3.b bVar = (s3.b) obj;
                ArrayList arrayList = new ArrayList(bVar.f21933k);
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    l6.c cVar = ((l6.a) arrayList.get(i10)).f16726b;
                    ColorStateList colorStateList = cVar.f16738u;
                    if (colorStateList != null) {
                        s0.b.g(bVar, colorStateList.getColorForState(cVar.f16741y, colorStateList.getDefaultColor()));
                    }
                }
                return;
            case 6:
                android.support.v4.media.e.w(obj);
                throw null;
            case 7:
                android.support.v4.media.e.w(obj);
                throw null;
            case 12:
                gi.k.m(animator, "animation");
                LogTagBuildersKt.info((qe.k) obj, "dismiss animation start");
                return;
            default:
                super.onAnimationStart(animator);
                return;
        }
    }
}
