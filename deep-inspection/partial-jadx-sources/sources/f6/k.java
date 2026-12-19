package f6;

import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsAnimation;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class k extends WindowInsetsAnimation.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslImmersiveScrollBehavior f10362a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(SeslImmersiveScrollBehavior seslImmersiveScrollBehavior) {
        super(1);
        this.f10362a = seslImmersiveScrollBehavior;
    }

    @Override // android.view.WindowInsetsAnimation.Callback
    public final void onEnd(WindowInsetsAnimation windowInsetsAnimation) {
        super.onEnd(windowInsetsAnimation);
        SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = this.f10362a;
        View view = seslImmersiveScrollBehavior.I;
        if (view == null || seslImmersiveScrollBehavior.D.N) {
            return;
        }
        seslImmersiveScrollBehavior.W = view.getRootWindowInsets();
        WindowInsets windowInsets = seslImmersiveScrollBehavior.W;
        if (windowInsets != null) {
            seslImmersiveScrollBehavior.I.dispatchApplyWindowInsets(windowInsets);
        }
    }

    @Override // android.view.WindowInsetsAnimation.Callback
    public final WindowInsets onProgress(WindowInsets windowInsets, List list) {
        return windowInsets;
    }
}
