package y0;

import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public final class z1 extends w6.e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WindowInsetsController f25908i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Window f25909j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z1(Window window) {
        super(14);
        WindowInsetsController insetsController = window.getInsetsController();
        this.f25908i = insetsController;
        this.f25909j = window;
    }

    @Override // w6.e
    public final boolean f() {
        return (this.f25908i.getSystemBarsAppearance() & 8) != 0;
    }

    @Override // w6.e
    public final void l(boolean z2) {
        WindowInsetsController windowInsetsController = this.f25908i;
        Window window = this.f25909j;
        if (z2) {
            if (window != null) {
                View decorView = window.getDecorView();
                decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 16);
            }
            windowInsetsController.setSystemBarsAppearance(16, 16);
            return;
        }
        if (window != null) {
            View decorView2 = window.getDecorView();
            decorView2.setSystemUiVisibility(decorView2.getSystemUiVisibility() & (-17));
        }
        windowInsetsController.setSystemBarsAppearance(0, 16);
    }

    @Override // w6.e
    public final void m(boolean z2) {
        WindowInsetsController windowInsetsController = this.f25908i;
        Window window = this.f25909j;
        if (z2) {
            if (window != null) {
                View decorView = window.getDecorView();
                decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | AppTransitionParams.TransitionParams.FLAG_CROP);
            }
            windowInsetsController.setSystemBarsAppearance(8, 8);
            return;
        }
        if (window != null) {
            View decorView2 = window.getDecorView();
            decorView2.setSystemUiVisibility(decorView2.getSystemUiVisibility() & (-8193));
        }
        windowInsetsController.setSystemBarsAppearance(0, 8);
    }
}
