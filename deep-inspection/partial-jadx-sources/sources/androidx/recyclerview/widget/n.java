package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewPropertyAnimator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f3296n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3297e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3298h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f3299i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f3300j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f3301k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f3302l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Object f3303m;

    public /* synthetic */ n(y2 y2Var, t2 t2Var, int i6, View view, int i10, ViewPropertyAnimator viewPropertyAnimator, int i11) {
        this.f3297e = i11;
        this.f3303m = y2Var;
        this.f3298h = t2Var;
        this.f3299i = i6;
        this.f3300j = view;
        this.f3301k = i10;
        this.f3302l = viewPropertyAnimator;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        int i6 = this.f3297e;
        int i10 = this.f3301k;
        View view = this.f3300j;
        int i11 = this.f3299i;
        switch (i6) {
            case 0:
                if (i11 != 0) {
                    view.setTranslationX(0.0f);
                }
                if (i10 != 0) {
                    view.setTranslationY(0.0f);
                }
                break;
            case 1:
                gi.k.m(animator, "animator");
                if (i11 != 0) {
                    view.setTranslationX(0.0f);
                }
                if (i10 != 0) {
                    view.setTranslationY(0.0f);
                }
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f3297e;
        Object obj = this.f3298h;
        Object obj2 = this.f3303m;
        Object obj3 = this.f3302l;
        switch (i6) {
            case 0:
                ((ViewPropertyAnimator) obj3).setListener(null);
                r rVar = (r) obj2;
                t2 t2Var = (t2) obj;
                rVar.d(t2Var);
                rVar.f3415s.remove(t2Var);
                rVar.r();
                int i10 = rVar.f3418v;
                if ((i10 & 2) != 0) {
                    rVar.f3418v = i10 & (-3);
                }
                int i11 = rVar.f3418v;
                if ((i11 & 8) != 0) {
                    rVar.f3418v = i11 | 16;
                }
                break;
            case 1:
                gi.k.m(animator, "animator");
                ((ViewPropertyAnimator) obj3).setListener(null);
                hc.s2 s2Var = (hc.s2) obj2;
                t2 t2Var2 = (t2) obj;
                s2Var.d(t2Var2);
                s2Var.f13486s.remove(t2Var2);
                if (!s2Var.j()) {
                    s2Var.e();
                }
                int i12 = s2Var.f13489v;
                TimeInterpolator timeInterpolator = hc.s2.f13476y;
                if ((i12 & 2) != 0) {
                    s2Var.f13489v = i12 & (-3);
                }
                int i13 = s2Var.f13489v;
                if ((i13 & 8) != 0) {
                    s2Var.f13489v = i13 | 16;
                }
                break;
            default:
                super.onAnimationEnd(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f3297e;
        Object obj = this.f3303m;
        switch (i6) {
            case 0:
                ((r) obj).getClass();
                break;
            case 1:
                gi.k.m(animator, "animator");
                ((hc.s2) obj).getClass();
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }

    public n(WorkspaceCellLayout workspaceCellLayout, FolderIconView folderIconView, ArrayList arrayList, IconView iconView, int i6, int i10) {
        this.f3297e = 2;
        this.f3298h = workspaceCellLayout;
        this.f3300j = folderIconView;
        this.f3302l = arrayList;
        this.f3303m = iconView;
        this.f3299i = i6;
        this.f3301k = i10;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        switch (this.f3297e) {
            case 2:
                gi.k.m(animator, "animation");
                WorkspaceCellLayout workspaceCellLayout = (WorkspaceCellLayout) this.f3298h;
                FolderIconView folderIconView = (FolderIconView) this.f3300j;
                LogTagBuildersKt.info(workspaceCellLayout, "dropToCreateFolder onAnimationEnd " + folderIconView);
                folderIconView.setVisibility(0);
                Iterator it = ((List) this.f3302l).iterator();
                while (it.hasNext()) {
                    ViewExtensionKt.removeFromParent((View) it.next());
                }
                ViewExtensionKt.removeFromParent((IconView) this.f3303m);
                workspaceCellLayout.getOccupied().markCells(this.f3299i, this.f3301k, 1, 1, true);
                folderIconView.postDelayed(new ka.s(folderIconView, 4), 100L);
                break;
            default:
                super.onAnimationEnd(animator, z2);
                break;
        }
    }
}
