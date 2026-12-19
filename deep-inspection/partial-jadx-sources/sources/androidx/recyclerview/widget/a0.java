package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3102e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3103h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f3104i;

    public /* synthetic */ a0(int i6, ViewGroup viewGroup, boolean z2) {
        this.f3102e = i6;
        this.f3104i = viewGroup;
        this.f3103h = z2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f3102e) {
            case 0:
                this.f3103h = true;
                break;
            case 4:
                gi.k.m(animator, "animation");
                this.f3103h = true;
                qe.k kVar = (qe.k) this.f3104i;
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(kVar.f20890e), null, null, new qe.i(kVar, null), 3, null);
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f3102e;
        Object obj = this.f3104i;
        switch (i6) {
            case 0:
                if (!this.f3103h) {
                    c0 c0Var = (c0) obj;
                    if (((Float) c0Var.f3156z.getAnimatedValue()).floatValue() != 0.0f) {
                        c0Var.A = 2;
                        c0Var.f3150s.invalidate();
                    } else {
                        c0Var.A = 0;
                        c0Var.l(0);
                    }
                } else {
                    this.f3103h = false;
                }
                break;
            case 1:
                gi.k.m(animator, "animation");
                eb.u1 u1Var = (eb.u1) obj;
                u1Var.setPaletteAnim(null);
                ImageView addAppsButton = u1Var.getAddAppsButton();
                if (addAppsButton != null) {
                    addAppsButton.setFocusable(!this.f3103h ? 1 : 0);
                }
                ImageView colorButton = u1Var.getColorButton();
                if (colorButton != null) {
                    colorButton.setFocusable(!this.f3103h ? 1 : 0);
                    break;
                }
                break;
            case 2:
                gi.k.m(animator, "animation");
                if (!this.f3103h) {
                    ((OpenFolderPalette) obj).setVisibility(8);
                }
                break;
            case 3:
                gi.k.m(animator, "animation");
                if (!this.f3103h) {
                    ((tb.b) obj).setAlpha(0.0f);
                }
                break;
            default:
                gi.k.m(animator, "animation");
                qe.k kVar = (qe.k) obj;
                kVar.f20890e.invalidateItemDecorations();
                if (!this.f3103h) {
                    kVar.f20890e.fling(0, 0);
                }
                kVar.f();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f3102e;
        Object obj = this.f3104i;
        switch (i6) {
            case 3:
                gi.k.m(animator, "animation");
                if (this.f3103h) {
                    ((tb.b) obj).setAlpha(1.0f);
                }
                break;
            case 4:
                gi.k.m(animator, "animation");
                LogTagBuildersKt.info((qe.k) obj, "launch cancel animation start");
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }

    public a0(qe.k kVar) {
        this.f3102e = 4;
        this.f3104i = kVar;
    }

    public a0(boolean z2, tb.b bVar) {
        this.f3102e = 3;
        this.f3103h = z2;
        this.f3104i = bVar;
    }

    public a0(c0 c0Var) {
        this.f3102e = 0;
        this.f3104i = c0Var;
        this.f3103h = false;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator, boolean z2) {
        switch (this.f3102e) {
            case 2:
                gi.k.m(animator, "animation");
                ((OpenFolderPalette) this.f3104i).setVisibility(0);
                break;
            default:
                super.onAnimationStart(animator, z2);
                break;
        }
    }
}
