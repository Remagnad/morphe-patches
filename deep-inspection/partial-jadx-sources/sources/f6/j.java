package f6;

import android.graphics.Insets;
import android.provider.Settings;
import android.view.WindowInsets;
import android.view.WindowInsetsAnimationControlListener;
import android.view.WindowInsetsAnimationController;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class j implements WindowInsetsAnimationControlListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslImmersiveScrollBehavior f10361a;

    public j(SeslImmersiveScrollBehavior seslImmersiveScrollBehavior) {
        this.f10361a = seslImmersiveScrollBehavior;
    }

    @Override // android.view.WindowInsetsAnimationControlListener
    public final void onCancelled(WindowInsetsAnimationController windowInsetsAnimationController) {
        this.f10361a.N();
    }

    @Override // android.view.WindowInsetsAnimationControlListener
    public final void onFinished(WindowInsetsAnimationController windowInsetsAnimationController) {
        SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = this.f10361a;
        seslImmersiveScrollBehavior.T = null;
        seslImmersiveScrollBehavior.S = null;
        seslImmersiveScrollBehavior.X = false;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0042  */
    @Override // android.view.WindowInsetsAnimationControlListener
    public final void onReady(WindowInsetsAnimationController windowInsetsAnimationController, int i6) {
        int iP;
        SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = this.f10361a;
        if (seslImmersiveScrollBehavior.H != null) {
            seslImmersiveScrollBehavior.S = null;
            seslImmersiveScrollBehavior.T = windowInsetsAnimationController;
            int i10 = 0;
            if (k9.a.b0(seslImmersiveScrollBehavior.G)) {
                Insets insets = seslImmersiveScrollBehavior.W.getInsets(WindowInsets.Type.navigationBars());
                iP = k9.a.P(seslImmersiveScrollBehavior.G);
                int i11 = Settings.System.getInt(seslImmersiveScrollBehavior.G.getContentResolver(), "active_edge_area", 1);
                if (iP == insets.left && i11 == 0) {
                    iP = 0;
                    i10 = iP;
                } else if (iP != insets.right || i11 != 1) {
                    iP = 0;
                }
            } else {
                iP = 0;
            }
            seslImmersiveScrollBehavior.T.setInsetsAndAlpha(Insets.of(i10, seslImmersiveScrollBehavior.N, iP, seslImmersiveScrollBehavior.O), 1.0f, 1.0f);
        }
    }
}
