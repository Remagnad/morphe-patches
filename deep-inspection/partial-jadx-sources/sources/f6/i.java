package f6;

import android.view.WindowInsets;
import android.view.WindowInsetsController;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class i implements WindowInsetsController.OnControllableInsetsChangedListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslImmersiveScrollBehavior f10360a;

    public i(SeslImmersiveScrollBehavior seslImmersiveScrollBehavior) {
        this.f10360a = seslImmersiveScrollBehavior;
    }

    @Override // android.view.WindowInsetsController.OnControllableInsetsChangedListener
    public final void onControllableInsetsChanged(WindowInsetsController windowInsetsController, int i6) {
        SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = this.f10360a;
        AppBarLayout appBarLayout = seslImmersiveScrollBehavior.D;
        boolean z2 = false;
        if (appBarLayout != null && appBarLayout.getCurrentOrientation() == 2) {
            z2 = true;
        }
        if (z2 && !seslImmersiveScrollBehavior.T() && !seslImmersiveScrollBehavior.f0) {
            windowInsetsController.hide(WindowInsets.Type.navigationBars());
            windowInsetsController.show(WindowInsets.Type.navigationBars());
            windowInsetsController.setSystemBarsBehavior(2);
            seslImmersiveScrollBehavior.f0 = true;
        }
        if (seslImmersiveScrollBehavior.f4992a0 && i6 == 8) {
            WindowInsets rootWindowInsets = seslImmersiveScrollBehavior.H.getRootWindowInsets();
            seslImmersiveScrollBehavior.W = rootWindowInsets;
            if (rootWindowInsets != null && rootWindowInsets.isVisible(WindowInsets.Type.statusBars()) && seslImmersiveScrollBehavior.R()) {
                seslImmersiveScrollBehavior.V(true);
            }
        }
    }
}
