package xd;

import android.animation.ValueAnimator;
import android.view.View;
import com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState;
import com.samsung.app.honeyspace.edge.ui.panelcontainer.CocktailBarPanelContainer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class z0 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25611e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25612h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f25613i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f25614j;

    public /* synthetic */ z0(int i6, View view, ValueAnimator valueAnimator) {
        this.f25613i = view;
        this.f25612h = i6;
        this.f25614j = valueAnimator;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f25611e;
        View view = this.f25613i;
        int i10 = this.f25612h;
        Object obj = this.f25614j;
        switch (i6) {
            case 0:
                view.setTranslationY((1.0f - ((ValueAnimator) obj).getAnimatedFraction()) * i10);
                break;
            default:
                ((AbstractTrayState) obj).lambda$animCollapseWindow$0(i10, view, valueAnimator);
                break;
        }
    }

    public /* synthetic */ z0(AbstractTrayState abstractTrayState, int i6, CocktailBarPanelContainer cocktailBarPanelContainer) {
        this.f25614j = abstractTrayState;
        this.f25612h = i6;
        this.f25613i = cocktailBarPanelContainer;
    }
}
